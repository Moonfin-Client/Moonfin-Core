(function () {
  'use strict';

  // jellyfin-web 12 builds its location index with generate(1024). Using the
  // same size is what makes a saved percentage point at the same place in
  // both clients.
  var CHARS_PER_LOCATION = 1024;

  var book = null;
  var rendition = null;
  var opts = null;
  var lastCfi = null;
  var anchorCfi = null;
  var locationsReady = null;
  var sectionEnds = null;
  var restyleTimer = null;
  var marks = [];
  var fontFaces = '';
  var hitCfi = null;
  var spreadShown = false;
  var webkit = /AppleWebKit/.test(navigator.userAgent) &&
    !/Chrome|Chromium|Edg\//.test(navigator.userAgent);

  function send(msg) {
    window.flutter_inappwebview.callHandler('moonfinEpub', msg);
  }

  function fail() {
    send({ type: 'error' });
  }

  function quiet(promise) {
    if (promise && promise.catch) promise.catch(function () {});
  }

  function readBook(size) {
    var bytes = new Uint8Array(size);
    function read(offset) {
      if (offset >= size) return Promise.resolve(bytes.buffer);
      return window.flutter_inappwebview.callHandler('moonfinEpubChunk', offset).then(function (b64) {
        var bin = atob(b64 || '');
        if (!bin.length) throw new Error('Book data ended early');
        for (var i = 0; i < bin.length; i++) bytes[offset + i] = bin.charCodeAt(i);
        return read(offset + bin.length);
      });
    }
    return read(0);
  }

  function rtl() {
    return book.package.metadata.direction === 'rtl';
  }

  function indexSections() {
    sectionEnds = {};
    var all = JSON.parse(book.locations.save());
    for (var i = 0; i < all.length; i++) {
      sectionEnds[new ePub.CFI(all[i]).spinePos] = i;
    }
  }

  function generateLocations() {
    if (!locationsReady) {
      var cached = null;
      try {
        if (opts.locations) cached = book.locations.load(opts.locations);
      } catch (e) {}
      locationsReady = (cached && cached.length
        ? Promise.resolve()
        : book.locations.generate(CHARS_PER_LOCATION).then(function () {
          // Building the index reads the whole book, so the app keeps it for
          // the next time this book opens.
          send({ type: 'locations', data: book.locations.save() });
        })).then(indexSections);
    }
    return locationsReady;
  }

  function loadFonts(list) {
    return Promise.all((list || []).map(function (f) {
      return Promise.resolve().then(function () {
        return window.flutter_inappwebview.callHandler('moonfinFont', f.name);
      }).then(function (b64) {
        var bin = atob(b64 || '');
        if (!bin.length) return '';
        var bytes = new Uint8Array(bin.length);
        for (var i = 0; i < bin.length; i++) bytes[i] = bin.charCodeAt(i);
        var url = URL.createObjectURL(new Blob([bytes], { type: 'font/ttf' }));
        return "@font-face{font-family:'" + f.family + "';font-weight:" + f.weight +
          ';src:url(' + url + ')}';
      }).catch(function () {
        return '';
      });
    })).then(function (faces) {
      fontFaces = faces.join('');
    });
  }

  function minutesLeft(cfi, index) {
    var end = sectionEnds && sectionEnds[index];
    var here = book.locations.locationFromCfi(cfi);
    if (end == null || here == null || here < 0) return null;
    // A 1024 character location is about 170 words, read at 200 a minute.
    return Math.max(1, Math.ceil((end - here + 1) * 170 / 200));
  }

  // The last table of contents anchor in this chapter that the page has
  // reached, so a book in one file still knows which part is being read.
  function tocAnchor(loc) {
    var found = null;
    try {
      var contents = rendition.getContents().filter(function (c) {
        return c.sectionIndex === loc.start.index;
      })[0];
      if (!contents || !loc.end || !loc.end.cfi) return null;
      var walk = function (items) {
        (items || []).forEach(function (item) {
          var hash = item.href ? item.href.indexOf('#') : -1;
          var section = hash > 0 ? book.spine.get(item.href) : null;
          if (section && section.index === loc.start.index) {
            var el = contents.document.getElementById(item.href.slice(hash + 1));
            if (el && new ePub.CFI().compare(contents.cfiFromNode(el), loc.end.cfi) <= 0) {
              found = item.href.slice(hash + 1);
            }
          }
          walk(item.subitems);
        });
      };
      walk(book.navigation && book.navigation.toc);
    } catch (e) {}
    return found;
  }

  function relocated(loc) {
    if (!loc || !loc.start || !loc.start.cfi) return;
    lastCfi = loc.start.cfi;
    var indexed = book.locations.length() > 0;
    send({
      type: 'relocated',
      cfi: lastCfi,
      index: loc.start.index,
      anchor: tocAnchor(loc),
      atEnd: !!loc.atEnd,
      percentage: indexed ? book.locations.percentageFromCfi(lastCfi) : null,
      minutesLeft: indexed ? minutesLeft(lastCfi, loc.start.index) : null
    });
  }

  function turn(forward) {
    anchorCfi = null;
    if (opts.scrolled) {
      var box = rendition.manager.container;
      var atEdge = forward
        ? box.scrollTop + box.clientHeight >= box.scrollHeight - 8
        : box.scrollTop <= 8;
      if (!atEdge) {
        box.scrollTop += (forward ? 0.9 : -0.9) * box.clientHeight;
        return;
      }
    }
    if (forward) {
      quiet(rendition.next());
      return;
    }
    var from = rendition.currentLocation();
    var back = rendition.prev();
    if (!back || !back.then) return;
    quiet(back.then(function () {
      var now = rendition.currentLocation();
      if (!from || !now || from.start.index === now.start.index) return;
      // Going back into the previous chapter should land on its end. epub.js
      // jumps there before right to left chapters have laid out their last
      // page, so it stops a page short.
      var box = rendition.manager.container;
      if (opts.scrolled) {
        box.scrollTop = box.scrollHeight;
        return;
      }
      requestAnimationFrame(function () {
        requestAnimationFrame(function () {
          var end = box.scrollWidth - box.offsetWidth;
          if (!rtl()) box.scrollLeft = end;
          else box.scrollLeft = rendition.manager.settings.rtlScrollType === 'default' ? 0 : -end;
        });
      });
    }));
  }

  // dir is on screen, -1 for left and 1 for right. Right to left books read
  // leftwards, so their next page is on the left.
  function turnToward(dir) {
    turn(rtl() ? dir < 0 : dir > 0);
  }

  // What Enter presses or types into, so it can't also toggle the bars.
  var ENTER_TARGETS = 'a, button, input, select, textarea, summary, [contenteditable]';

  function onKey(e) {
    var k = e.key;
    if (k === 'ArrowRight' || k === 'Right') turnToward(1);
    else if (k === 'ArrowLeft' || k === 'Left') turnToward(-1);
    else if (k === 'PageDown' || (k === ' ' && !e.shiftKey)) turn(true);
    else if (k === 'PageUp' || (k === ' ' && e.shiftKey)) turn(false);
    else if (k === 'Enter' && !(e.target && e.target.closest && e.target.closest(ENTER_TARGETS))) send({ type: 'toggle' });
    else return;
    e.preventDefault();
  }

  var lastWheel = 0;
  function onWheel(e) {
    var now = Date.now();
    var burstStart = now - lastWheel > 250;
    lastWheel = now;
    // A wheel flick or trackpad swipe sends a burst of events, so it turns
    // one page per burst.
    if (opts.scrolled || !burstStart) return;
    if (Math.abs(e.deltaX) > Math.abs(e.deltaY)) turnToward(e.deltaX > 0 ? 1 : -1);
    else if (e.deltaY) turn(e.deltaY > 0);
  }

  function hasSelection(win) {
    var sel = win && win.getSelection && win.getSelection();
    return !!(sel && String(sel).length);
  }

  function onClick(e) {
    if (e.target && e.target.closest && e.target.closest('a')) return;
    if (hasSelection(e.view)) return;
    // The click is in the chapter iframe, which in paged mode is far wider
    // than the screen, so move it into screen coordinates first.
    var frame = e.view && e.view.frameElement;
    var x = e.clientX + (frame ? frame.getBoundingClientRect().left : 0);
    var w = window.innerWidth;
    if (x < w * 0.3) turnToward(-1);
    else if (x > w * 0.7) turnToward(1);
    else send({ type: 'toggle' });
  }

  function boxWidth() {
    var range = this.document.createRange();
    range.selectNodeContents(this.content || this.document.body);
    var rects = range.getClientRects();
    var min = Infinity;
    var max = -Infinity;
    for (var i = 0; i < rects.length; i++) {
      if (rects[i].width < 1 || rects[i].height < 1) continue;
      min = Math.min(min, rects[i].left);
      max = Math.max(max, rects[i].right);
    }
    return max > min ? Math.round(max - min) : 0;
  }

  function resolveHref(base, path) {
    try {
      return decodeURI(new URL(path, 'https://book.invalid/' + base).pathname.slice(1));
    } catch (e) {
      return path;
    }
  }

  function looksLikeNoteRef(a) {
    var type = (a.getAttributeNS('http://www.idpf.org/2007/ops', 'type') ||
      a.getAttribute('epub:type') || '') + ' ' + (a.getAttribute('role') || '');
    if (/noteref/.test(type)) return true;
    // Older books mark a note only with a small number or symbol, often raised.
    var text = (a.textContent || '').trim();
    return text.length > 0 && text.length <= 4 &&
      (!!a.closest('sup') || /^[\[(]?(\d{1,3}|[*\u2020\u2021\u00a7])[\])]?$/.test(text));
  }

  // The note's text, or the text of the block around an empty anchor that
  // marks where the note starts. A heading or a long block is a chapter, not
  // a note, so that link is followed instead.
  function blockText(el) {
    if (!el) return '';
    var block = el;
    if ((el.textContent || '').trim().length < 3) {
      block = el.closest('aside, li, p, dd, div') || el.parentNode;
    }
    if (!block || !block.localName || /^(h[1-6]|body|html)$/i.test(block.localName)) return '';
    var text = (block.textContent || '').replace(/\s+/g, ' ').trim();
    return text.length > 2500 ? '' : text;
  }

  function noteText(contents, href, id) {
    var find = function (doc) {
      return blockText(doc && doc.getElementById(id));
    };
    var section = book.spine.get(href);
    if (!section) return Promise.resolve('');
    if (section.index === contents.sectionIndex) {
      return Promise.resolve(find(contents.document));
    }
    var loaded = !!section.document;
    return section.load(book.load.bind(book)).then(function () {
      var text = find(section.document);
      if (!loaded) section.unload();
      return text;
    }).catch(function () {
      return '';
    });
  }

  // Runs before epub.js handles the link. A web address opens outside the
  // reader, and a footnote shows its text instead of jumping to it.
  function onLinkClick(contents, e) {
    var a = e.target && e.target.closest && e.target.closest('a[href]');
    if (!a) return;
    var href = a.getAttribute('href') || '';
    if (/^(https?|mailto):/i.test(href)) {
      e.preventDefault();
      e.stopPropagation();
      send({ type: 'link', href: href });
      return;
    }
    var hash = href.indexOf('#');
    if (hash < 0 || !looksLikeNoteRef(a)) return;
    e.preventDefault();
    e.stopPropagation();
    var here = book.spine.get(contents.sectionIndex);
    var path = href.slice(0, hash);
    var target = path && here ? resolveHref(here.href, path) : (here ? here.href : path);
    var id = decodeURIComponent(href.slice(hash + 1));
    noteText(contents, target, id).then(function (text) {
      if (text) send({ type: 'note', text: text });
      else quiet(rendition.display(target + '#' + id));
    });
  }

  function hookContent(contents) {
    var doc = contents.document;
    var start = null;
    // WebKit measures a right to left chapter as wide as its frame, so
    // epub.js keeps widening the frame to fit and never reaches the last
    // page. Its laid out boxes give the real width.
    if (webkit && rtl()) contents.textWidth = boxWidth;
    if (fontFaces) {
      var face = doc.createElement('style');
      face.textContent = fontFaces;
      (doc.head || doc.documentElement).appendChild(face);
    }
    alignText(contents);
    doc.addEventListener('click', function (e) {
      onLinkClick(contents, e);
    }, true);
    doc.addEventListener('click', onClick);
    doc.addEventListener('keydown', onKey);
    doc.addEventListener('wheel', onWheel, { passive: true });
    doc.addEventListener('touchstart', function (e) {
      var t = e.changedTouches[0];
      start = { x: t.clientX, y: t.clientY };
    }, { passive: true });
    doc.addEventListener('touchend', function (e) {
      if (!start || opts.scrolled || hasSelection(contents.window)) return;
      var t = e.changedTouches[0];
      var dx = t.clientX - start.x;
      var dy = t.clientY - start.y;
      start = null;
      if (Math.abs(dx) > 50 && Math.abs(dx) > 1.5 * Math.abs(dy)) {
        turnToward(dx < 0 ? 1 : -1);
      }
    }, { passive: true });
  }

  // Books often set alignment on their paragraph classes, which beats the
  // body. Justify turns ragged text justified and the reverse, and leaves
  // centered and right aligned text the way the book has it.
  function alignText(contents) {
    if (opts.style.publisher) return;
    var justify = opts.style.justify;
    var els = contents.document.querySelectorAll('p, li, dd, blockquote, div');
    for (var i = 0; i < els.length; i++) {
      var align = contents.window.getComputedStyle(els[i]).textAlign;
      if (justify ? align === 'left' || align === 'start' : align === 'justify') {
        els[i].style.setProperty('text-align', justify ? 'justify' : 'start', 'important');
      }
    }
  }

  function themeRules(s) {
    var imp = ' !important';
    var body = {
      'font-size': s.size + 'px' + imp,
      'overflow-wrap': 'anywhere',
      '-webkit-hyphens': 'auto',
      'hyphens': 'auto'
    };
    var rules = {
      'html, body': { 'background': 'transparent' + imp },
      'body': body,
      'body, body *:not(a)': {
        'color': s.fg + imp,
        '-webkit-text-fill-color': s.fg + imp,
        'background-color': 'transparent' + imp,
        'border-color': s.fg + imp
      },
      'a, a *': {
        'color': s.link + imp,
        '-webkit-text-fill-color': s.link + imp
      }
    };
    // The Book font keeps the book's own fonts, spacing and alignment.
    if (s.publisher) return rules;
    body['font-family'] = s.font + imp;
    body['line-height'] = s.lineHeight + imp;
    body['font-weight'] = s.bold ? '600' : 'normal';
    body['text-align'] = s.justify ? 'justify' : 'initial';
    // Spacing and the font have to reach the paragraphs themselves, since
    // book styles set them there too.
    rules['p, li, dd, dt, blockquote, div'] = { 'line-height': s.lineHeight + imp };
    rules['body *:not(code):not(pre):not(kbd):not(samp):not(tt)'] = {
      'font-family': s.font + imp
    };
    if (s.bold) rules['p, li, dd, dt, blockquote, div']['font-weight'] = '600' + imp;
    return rules;
  }

  // A wide landscape screen shows two pages side by side, like an open book.
  function wantsSpread() {
    return !opts.scrolled && window.innerWidth >= 1000 &&
      window.innerWidth > window.innerHeight * 1.2;
  }

  // Each search finds up to this many places, so a common word can't stall
  // the reader.
  var MAX_HITS = 300;

  function search(query) {
    var hits = [];
    query = String(query || '').trim();
    if (!book || !query) return Promise.resolve(hits);
    return book.spine.spineItems.reduce(function (done, item) {
      return done.then(function () {
        if (hits.length >= MAX_HITS) return;
        var loaded = !!item.document;
        return item.load(book.load.bind(book)).then(function () {
          (item.find(query) || []).forEach(function (hit) {
            if (hits.length < MAX_HITS) hits.push(hit.cfi);
          });
          if (!loaded) item.unload();
        }).catch(function () {});
      });
    }, Promise.resolve()).then(function () {
      return hits;
    });
  }

  function clearHit() {
    if (rendition && hitCfi) rendition.annotations.remove(hitCfi, 'highlight');
    hitCfi = null;
  }

  function drawMarks() {
    marks.forEach(function (cfi) {
      try {
        rendition.annotations.highlight(cfi, {}, null, 'moonfin-mark', {
          'fill': '#ffd54f',
          'fill-opacity': '0.35',
          'mix-blend-mode': 'normal'
        });
      } catch (e) {}
    });
  }

  function applyFrame(s) {
    document.body.style.background = s.bg;
    var frame = document.getElementById('frame');
    frame.style.maxWidth = (wantsSpread() ? s.maxWidth * 2 : s.maxWidth) + 'px';
    frame.style.padding = '16px ' + s.margin + 'px';
  }

  function render(target) {
    if (rendition) rendition.destroy();
    hitCfi = null;
    spreadShown = wantsSpread();
    rendition = book.renderTo('reader', {
      width: '100%',
      height: '100%',
      flow: opts.scrolled ? 'scrolled-doc' : 'paginated',
      spread: spreadShown ? 'always' : 'none',
      // epub.js reads 0 as its default of 800.
      minSpreadWidth: 1,
      // WebKit runs none of this page's listeners in a chapter frame that
      // can't run scripts. The page's CSP nonce still keeps the book's own
      // scripts from running there.
      allowScriptedContent: webkit
    });
    rendition.themes.default(themeRules(opts.style));
    rendition.hooks.content.register(hookContent);
    rendition.on('relocated', relocated);
    if (opts.select) {
      rendition.on('selected', function () {
        send({ type: 'selected' });
      });
    }
    drawMarks();
    return rendition.display(target).then(function () {
      // The first display measures the chapter before the theme, its fonts
      // and its images have reflowed it, which lands pages early.
      if (typeof target !== 'string') return;
      return settled().then(function () {
        return rendition.display(target);
      }).then(function () {
        // A saved page starts a line, and the start of a line can measure as
        // the end of the line before it, a page back.
        var shown = rendition.currentLocation();
        if (!opts.scrolled && shown && shown.end && shown.end.cfi &&
            new ePub.CFI().compare(target, shown.end.cfi) > 0) {
          return rendition.next();
        }
      });
    });
  }

  function settled() {
    var waits = [];
    rendition.getContents().forEach(function (contents) {
      var doc = contents.document;
      if (doc.fonts && doc.fonts.ready) waits.push(doc.fonts.ready);
      Array.prototype.forEach.call(doc.images, function (img) {
        if (img.complete) return;
        waits.push(new Promise(function (done) {
          img.addEventListener('load', done);
          img.addEventListener('error', done);
        }));
      });
    });
    var cap = new Promise(function (done) {
      setTimeout(done, 3000);
    });
    return Promise.race([Promise.all(waits), cap]);
  }

  // Restyling or switching between pages and scrolling reflows the chapter,
  // so the reader is rebuilt where the change started. That place holds until
  // the next page turn, so a run of changes can't creep backwards.
  function rerender() {
    anchorCfi = anchorCfi || lastCfi;
    clearTimeout(restyleTimer);
    restyleTimer = setTimeout(function () {
      render(anchorCfi || undefined).catch(fail);
    }, 250);
  }

  window.__moonfin = {
    open: function (o) {
      // Android can report the same page load twice.
      if (opts) return;
      opts = o;
      applyFrame(o.style);
      Promise.all([readBook(o.size), loadFonts(o.fonts)]).then(function (loaded) {
        book = ePub(loaded[0]);
        return book.ready;
      }).then(function () {
        // A server position is a percentage, which needs the location index
        // before it can be turned back into a place.
        if (o.fraction > 0) {
          return generateLocations().then(function () {
            // Locations are ranges, and Chromium places a right to left range
            // by its far end, a page late, so start from its first character.
            var cfi = new ePub.CFI(book.locations.cfiFromPercentage(o.fraction));
            cfi.collapse(true);
            return cfi.toString();
          });
        }
        return o.cfi || (o.section > 0 ? o.section : undefined);
      }).then(function (target) {
        return render(target).catch(function () {
          return render(o.section > 0 ? o.section : undefined);
        });
      }).then(function () {
        send({ type: 'ready', sections: book.spine.length, rtl: rtl() });
        return generateLocations();
      }).then(function () {
        relocated(rendition.location);
      }).catch(fail);
    },
    next: function () {
      if (rendition) turn(true);
    },
    prev: function () {
      if (rendition) turn(false);
    },
    display: function (target) {
      if (!rendition) return;
      anchorCfi = null;
      quiet(rendition.display(target));
    },
    displayAnchor: function (index, anchor) {
      var section = book && book.spine.get(index);
      if (!rendition || !section) return;
      anchorCfi = null;
      quiet(rendition.display(anchor ? section.href + '#' + anchor : index));
    },
    displayFraction: function (fraction) {
      if (!rendition || !book.locations.length()) return;
      var cfi = new ePub.CFI(book.locations.cfiFromPercentage(fraction));
      cfi.collapse(true);
      anchorCfi = null;
      quiet(rendition.display(cfi.toString()));
    },
    search: function (id, query) {
      search(query).then(function (hits) {
        send({ type: 'search', id: id, hits: hits });
      });
    },
    showHit: function (cfi) {
      if (!rendition) return;
      clearHit();
      hitCfi = cfi;
      anchorCfi = null;
      quiet(rendition.display(cfi).then(function () {
        if (hitCfi !== cfi) return;
        rendition.annotations.highlight(cfi, {}, null, 'moonfin-hit', {
          'fill': '#4fc3f7',
          'fill-opacity': '0.45',
          'mix-blend-mode': 'normal'
        });
      }));
    },
    clearHit: clearHit,
    marks: function (list) {
      if (rendition) {
        marks.forEach(function (cfi) {
          rendition.annotations.remove(cfi, 'highlight');
        });
      }
      marks = list || [];
      if (rendition) drawMarks();
    },
    style: function (s) {
      if (!opts) return;
      opts.style = s;
      applyFrame(s);
      if (rendition) rerender();
    },
    flow: function (scrolled) {
      if (!opts || opts.scrolled === scrolled) return;
      opts.scrolled = scrolled;
      applyFrame(opts.style);
      if (rendition) rerender();
    },
    selection: function () {
      var all = rendition ? rendition.getContents() : [];
      for (var i = 0; i < all.length; i++) {
        var sel = all[i].window.getSelection();
        var text = String(sel || '');
        if (text && sel.rangeCount) {
          return { text: text, cfi: all[i].cfiFromRange(sel.getRangeAt(0)) };
        }
      }
      return { text: '', cfi: null };
    }
  };

  document.addEventListener('keydown', function (e) {
    if (rendition) onKey(e);
  });
  // Taps on the margins around the chapter land on this page instead.
  document.addEventListener('click', function (e) {
    if (rendition) onClick(e);
  });
  document.addEventListener('wheel', function (e) {
    if (rendition) onWheel(e);
  }, { passive: true });
  // Turning the device or resizing the window can start or end two page
  // spreads, which takes a new layout.
  window.addEventListener('resize', function () {
    if (!rendition || wantsSpread() === spreadShown) return;
    applyFrame(opts.style);
    rerender();
  });
})();
