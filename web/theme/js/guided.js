// Guided view: five steps over the same theme that Edit every token edits.
const STEPS=[
  {title:'Start from a base',intro:'Pick a built-in theme or one from the Theme Store. Your name and ID stay as they are.',next:'Colors'},
  {title:'Colors',intro:'Pick the main colors. Colors that matched one of them follow along. Edit every token has the rest.',next:'Look'},
  {title:'Look',intro:'Pick fonts and finishing touches. The preview updates as you go.',next:'Layout'},
  {title:'Layout',intro:'Suggest styles for people who pick this theme. The app asks them before it changes anything.',next:'Review'},
  {title:'Review and export',intro:'Name the theme, check it over, then export it.'},
];

// The base the theme started from and the open step. A null base theme means the start state.
const GUIDE={base:{name:'Moonfin',theme:null},step:0,done:[]};

const BUILT_IN_BASES=[
  {file:'moonfin',name:'Moonfin'},
  {file:'neon_pulse',name:'Neon Pulse'},
  {file:'glass',name:'Glass'},
  {file:'8bit_hero',name:'8-bit Hero'},
];
const builtIns={};
const CATALOG_URL='https://raw.githubusercontent.com/Moonfin-Client/Themes/main/';
const catalog={state:'idle',entries:[]};

const ACCENT_FOLLOWERS=['colors.buttonFocused','colors.buttonActive','colors.onButtonFocused','colors.onButtonNormal',
  'colors.inputBorder','colors.inputBorderFocused','colors.rangeProgress','colors.rangeThumb','colors.badgeBackground',
  'colors.badgeUnplayed','colors.badgeWatched','colors.recordingActive','colors.recordingScheduled',
  'borders.focusBorder.color','borders.cardBorder.color','borders.chipBorder.color','borders.chipBackground','borders.navBorder.color'];

// Each plain color sets one token. Tokens in follow move with it when they had the same color,
// keeping their own opacity, and tokens in shade keep their distance from it.
const GUIDED_COLORS=[
  {name:'Background',hint:'Behind every screen',path:'colors.background',
    follow:['colors.scrim','colors.onAccent','colors.onButtonFocused','colors.card']},
  {name:'Panels',hint:'Cards, rails, menus and fields',path:'colors.surface',
    follow:['colors.surfaceVariant','colors.card','colors.inputBackground','colors.inputFocused','colors.buttonDisabled','colors.rangeTrack','colors.seekbarBuffered'],
    shade:['colors.surfaceVariant']},
  {name:'Accent',hint:'Highlights, progress, focus and badges',path:'colors.accent',follow:ACCENT_FOLLOWERS,glows:true},
  {name:'Second accent',hint:'A second highlight next to the accent',path:'colors.accentSecondary',follow:ACCENT_FOLLOWERS,glows:true,optional:true},
  {name:'Text',hint:'Titles and body text',path:'colors.onBackground',
    follow:['colors.onSurface','colors.onButtonNormal','colors.onBadge','colors.onAccent'],shade:['colors.onButtonDisabled']},
  {name:'Buttons',hint:'Buttons that aren\'t focused',path:'colors.buttonNormal',
    follow:['colors.buttonDisabled','colors.inputBackground','colors.inputFocused','borders.chipBackground'],shade:['colors.buttonDisabled']},
];
// The plain colors each contrast warning sits next to.
const WARNING_HOME={'colors.onBackground':[0,4],'colors.onSurface':[1,4],'colors.onAccent':[2],'colors.onButtonNormal':[5],'colors.onButtonFocused':[2],'borders.focusBorder.color':[2]};
const PLAIN_PAIRS={'colors.onBackground':'Text on the background','colors.onSurface':'Text on panels','colors.onAccent':'Text on the accent',
  'colors.onButtonNormal':'Button text','colors.onButtonFocused':'Text on focused buttons','borders.focusBorder.color':'The focus outline on the background'};

const BODY_FONTS=[['Roboto','Roboto'],['ArchivoNarrow','Archivo Narrow'],['NeonPulseDisplay','Orbitron'],['NeonPulseBody','Rajdhani'],['EightBitHero','Press Start 2P']];
const TITLE_FONTS=[['','App default','Roboto'],...BODY_FONTS.slice(1)];
const TOUCHES=[
  ['accentTitles','Accent titles','Titles and row headings use the accent'],
  ['edgeGlow','Edge glow','A thin glowing edge on bars, panels and focus'],
  ['outlinePanels','Outline panels','Panels get an accent outline, not a fill'],
  ['textGlow','Text glow','A soft glow behind titles and headings'],
  ['isGlass','Glass','Frosted panels and bars where blur works'],
  ['isPixel','Pixel corners','Square corners and pixel bevels'],
];

// Labels for layout keys and their values, shared with the preview's Try with controls.
const KEY_LABELS={
  navbarPosition:['Navigation','nav'],topNavbarStyle:['Top bar','top bar'],sidebarStyle:['Sidebar','sidebar'],
  bottomNavbarStyle:['Bottom bar','bottom bar'],detailScreenStyle:['Details style','details'],homeRowsStyle:['Home rows','rows'],
  libraryStyle:['Library style','library'],musicLibraryStyle:['Music library','music library'],bookLibraryStyle:['Book library','book library'],
  calendarStyle:['Calendar','calendar'],mediaBarMode:['Media bar','media bar'],homeBackdropStyle:['Home backdrop','home backdrop'],
  detailsBackdropEnabled:['Details backdrop'],detailsScreenBlur:['Details blur'],browsingBlur:['Browsing blur'],
  detailExpandedTabs:['Expanded tabs'],posterSize:['Poster size','posters'],
  detailsBackdropSize:['Backdrop size'],homeRowInfoOverlay:['Info overlay'],keyboardStyle:['Keyboard'],
  trickplayMode:['Trickplay'],playerTransportPosition:['Play buttons'],epgMobileView:['Guide view'],
};
const VALUE_LABELS={v1:'Classic',v2:'Modern',quickLook:'Quick Look',quickAccess:'Quick access',readingRoom:'Reading room',
  makd:'MakD',fullScreen:'Full screen',extraLarge:'Extra large',aya:'Aya',onScreen:'On screen',
  'trickplayMode.disabled':'Off','trickplayMode.single':'Single thumbnail','trickplayMode.strip':'Filmstrip','trickplayMode.full':'Full screen'};
const SCOPE_LABELS={global:'All devices',tv:'TV',mobile:'Phone',desktop:'Desktop'};

function keyLabel(k){ return (KEY_LABELS[k]&&KEY_LABELS[k][0])||humanize(k); }
function valueLabel(v,k){
  if(v===true) return 'On';
  if(v===false) return 'Off';
  return VALUE_LABELS[k+'.'+v]||VALUE_LABELS[v]||humanize(v);
}

function baseTheme(){ return GUIDE.base.theme||START_STATE; }

function guideState(){
  return {base:{name:GUIDE.base.name,theme:GUIDE.base.theme},step:GUIDE.step,done:GUIDE.done.slice()};
}

function setGuideState(g){
  const ok=g&&typeof g==='object'&&g.base&&typeof g.base.name==='string';
  GUIDE.base=ok?{name:g.base.name,theme:g.base.theme&&typeof g.base.theme==='object'?g.base.theme:null}:{name:'Moonfin',theme:null};
  GUIDE.step=ok&&Number.isInteger(g.step)&&g.step>=0&&g.step<STEPS.length?g.step:0;
  GUIDE.done=ok&&Array.isArray(g.done)?g.done.filter(i=>Number.isInteger(i)&&i>=0&&i<STEPS.length):[];
  renderGuided();
}

function setBase(name,theme){
  GUIDE.base={name:String(name||'Imported theme'),theme:JSON.parse(JSON.stringify(theme))};
  renderBaseChips();
  syncGuided();
}

// Takes everything from the base except the theme's own name, ID, description and author.
function startFromBase(name,theme){
  const before={state:snapshot(),guide:guideState()};
  const next=JSON.parse(JSON.stringify(theme));
  next.id=ID_RE.test(ST.id)&&!RESERVED_IDS.includes(ST.id)?ST.id:'my-theme';
  next.displayName=ST.displayName;
  next.description=ST.description||'';
  if(ST.author) next.author=ST.author; else delete next.author;
  loadFromObj(next);
  setBase(name,ST);
  showNotice('Started from '+name,()=>{
    loadFromObj(before.state);
    setGuideState(before.guide);
  });
}

function loadBuiltIns(){
  BUILT_IN_BASES.forEach(b=>{
    if(builtIns[b.file]) return;
    builtIns[b.file]={state:'loading'};
    fetch('bases/'+b.file+'.theme.json')
      .then(r=>{ if(!r.ok) throw new Error(String(r.status)); return r.json(); })
      .then(theme=>{ builtIns[b.file]={state:'ready',theme}; })
      .catch(()=>{ builtIns[b.file]={state:'error'}; })
      .then(renderBaseChips);
  });
}

function pickBuiltIn(file){
  const b=BUILT_IN_BASES.find(x=>x.file===file), got=builtIns[file];
  if(!b||!got||got.state!=='ready'){
    setStatus('Base not loaded','err');
    setIssues([location.protocol==='file:'
      ?'Built-in bases load only when the editor is opened from a server, not from a file.'
      :`${b?b.name:'That base'} couldn't be loaded. Reload the editor and try again.`]);
    return;
  }
  setIssues([]);
  startFromBase(b.name,got.theme);
  setStatus('Base loaded','ok');
}

function loadCatalog(){
  if(catalog.state!=='idle') return;
  catalog.state='loading';
  fetch(CATALOG_URL+'index-v2.json')
    .then(r=>{ if(!r.ok) throw new Error(String(r.status)); return r.json(); })
    .then(j=>{
      const list=j&&Array.isArray(j.themes)?j.themes:[];
      catalog.entries=list.filter(e=>e&&typeof e.id==='string'&&ID_RE.test(e.id)&&typeof e.file==='string'&&/^themes\/[a-z0-9_-]+\.theme\.json$/.test(e.file));
      catalog.state='ready';
    })
    .catch(()=>{ catalog.state='error'; })
    .then(renderBaseChips);
}

function pickCatalog(id){
  const e=catalog.entries.find(x=>x.id===id);
  if(!e) return;
  const name=typeof e.displayName==='string'&&e.displayName?e.displayName:e.id;
  setStatus('Loading '+name,'warn');
  fetch(CATALOG_URL+e.file)
    .then(r=>{ if(!r.ok) throw new Error(String(r.status)); return r.text(); })
    .then(text=>{
      let j=null;
      try{ j=JSON.parse(text); }catch(err){}
      const issues=j?[...fileErrors(text),...validateTheme(j)]:['The file isn\'t valid JSON.'];
      if(issues.length){
        setStatus('Base rejected','err');
        setIssues([`${name} from the Theme Store didn't pass the checks:`,...issues]);
        return;
      }
      setIssues([]);
      startFromBase(name,j);
      setStatus('Base loaded','ok');
    })
    .catch(()=>{
      setStatus('Theme Store unreachable','err');
      setIssues(['The Theme Store couldn\'t be reached. Check the connection and try again.']);
    });
}

function swatchHtml(colors){
  return `<span class="mini-sw" aria-hidden="true">${colors.map(c=>`<span style="background:${HEX_RE.test(c||'')?hex2css(c):'transparent'}"></span>`).join('')}</span>`;
}

function baseChip(onclick,name,colors,pressed,disabled){
  return `<button type="button" class="chip" aria-pressed="${pressed}"${disabled?' disabled':''} onclick="${onclick}">${swatchHtml(colors)}${esc(name)}</button>`;
}

function renderBaseChips(){
  const host=document.getElementById('baseChips');
  if(!host) return;
  const cur=GUIDE.base.name;
  const builtin=BUILT_IN_BASES.map(b=>{
    const t=builtIns[b.file]&&builtIns[b.file].theme;
    const c=t&&t.colors?[t.colors.background,t.colors.surface,t.colors.accent]:[];
    return baseChip(`pickBuiltIn('${b.file}')`,b.name,c,cur===b.name,!t);
  }).join('');
  let store='';
  if(GUIDE.step===0){
    if(catalog.state==='loading') store='<p class="muted">Loading the Theme Store...</p>';
    else if(catalog.state==='error') store='<p class="muted">The Theme Store couldn\'t be reached.</p>';
    else if(catalog.state==='ready') store=catalog.entries.length?catalog.entries.map(e=>{
      const sw=e.swatch||{};
      const name=typeof e.displayName==='string'&&e.displayName?e.displayName:e.id;
      return baseChip(`pickCatalog('${e.id}')`,name,[sw.background,sw.surface,sw.accent],cur===name,false);
    }).join(''):'<p class="muted">The Theme Store has no themes yet.</p>';
    store=`<div class="sub-h" id="storeHead">From the Theme Store</div><div class="chips" role="group" aria-labelledby="storeHead">${store}</div>`;
  }
  host.innerHTML=`<div class="chips" role="group" aria-label="Built-in themes">${builtin}
    ${GUIDE.step===0?'<button type="button" class="chip" onclick="randomizeTheme()">Random colors</button>':''}</div>${store}`;
}

function colorValue(g){
  const v=rpath(g.path);
  return typeof v==='string'?v:(g.optional?ST.colors.accent:'#FF000000');
}

function colorFollowers(g){
  const old=rpath(g.path);
  if(typeof old!=='string') return [];
  const rgb=hex2rgb(old);
  let paths=g.follow.slice();
  if(g.glows){
    (ST.borders.focusGlow||[]).forEach((_,i)=>paths.push(`borders.focusGlow.${i}.color`));
    (ST.textGlow||[]).forEach((_,i)=>paths.push(`textGlow.${i}.color`));
    (ST.navColorCycle||[]).forEach((_,i)=>paths.push(`navColorCycle.${i}`));
  }
  return paths.filter(p=>p!==g.path&&typeof rpath(p)==='string'&&hex2rgb(rpath(p))===rgb);
}

let colorDrag=null;
function startColorEdit(i){
  const g=GUIDED_COLORS[i];
  const followers=colorFollowers(g);
  colorDrag={i,old:colorValue(g),
    follow:followers.map(p=>[p,rpath(p)]),
    shade:(g.shade||[]).filter(p=>!followers.includes(p)&&typeof rpath(p)==='string').map(p=>[p,rpath(p)])};
}

function applyColor(i,rgb,alpha){
  if(!colorDrag||colorDrag.i!==i) startColorEdit(i);
  const d=colorDrag, g=GUIDED_COLORS[i];
  const ch=(h,k)=>parseInt(argb(h).slice(2+k*2,4+k*2),16);
  const hex2=n=>Math.max(0,Math.min(255,n)).toString(16).padStart(2,'0').toUpperCase();
  const keepA=hex2a(d.old);
  spath(g.path,rgb_a_to_hex(rgb,alpha!=null?alpha:(keepA||255)));
  d.follow.forEach(([p,v])=>spath(p,rgb_a_to_hex(rgb,hex2a(v))));
  const delta=[0,1,2].map(k=>ch(rgb,k)-ch(d.old,k));
  d.shade.forEach(([p,v])=>spath(p,'#'+hex2(hex2a(v))+[0,1,2].map(k=>hex2(ch(v,k)+delta[k])).join('')));
  refresh();
  queuePersist();
}

function onColorPick(i,el){ applyColor(i,el.value.toUpperCase()); }
function endColorEdit(){ colorDrag=null; }
function onColorHex(i,el){
  const p=parseHex(el.value.trim());
  if(!p) return;
  colorDrag=null;
  applyColor(i,hex2rgb(p),hex2a(p));
  colorDrag=null;
}
function sameAsAccent(){
  dpath('colors.accentSecondary');
  refresh();
  queuePersist();
}

function plainWarning(w){
  return w.fill?`${PLAIN_PAIRS[w.path]} has a contrast of ${w.ratio.toFixed(2)}:1. It needs ${w.min}:1.`:w.msg;
}

function colorWarnings(ws,i){
  return ws.filter(w=>w.light?i===0:(WARNING_HOME[w.path]||[]).includes(i)).map(plainWarning);
}

function colorChanges(){
  const leaves=t=>{
    const out={};
    const walk=(o,p)=>{
      if(typeof o==='string'){ if(HEX_RE.test(o)) out[p]='#'+argb(o).toUpperCase(); return; }
      if(o&&typeof o==='object') Object.keys(o).forEach(k=>walk(o[k],p+'.'+k));
    };
    ['colors','semantic','book','borders','textGlow','navColorCycle'].forEach(k=>walk(t[k],k));
    return out;
  };
  const a=leaves(baseTheme()), b=leaves(ST);
  return [...new Set([...Object.keys(a),...Object.keys(b)])].filter(k=>a[k]!==b[k]).length;
}

function fontLabel(name){
  const f=BODY_FONTS.find(x=>x[0]===name);
  return f?f[1]:name;
}

function onTitleFont(v){
  if(v) ST.fontFamily=v; else delete ST.fontFamily;
  refresh(); queuePersist();
}
function onTouch(key,on){
  if(key==='textGlow'){
    const c=ST.colors.accentSecondary||ST.colors.accent||'#FF00A4DC';
    ST.textGlow=on?[{color:rgb_a_to_hex(hex2rgb(c),0x66),blurRadius:8,offsetX:0,offsetY:0}]:[];
  } else if(on) ST[key]=true;
  else delete ST[key];
  refresh(); queuePersist();
}
function onNavSurface(v){
  ST.navSurface=v;
  refresh(); queuePersist();
}
function onFocusEffect(v){
  spath('card.focusEffect',v);
  // Glow draws borders.focusGlow, so a theme without one gets a soft accent glow to show.
  if(v==='glow'&&!(ST.borders.focusGlow||[]).length){
    ST.borders.focusGlow=[{color:rgb_a_to_hex(hex2rgb(ST.colors.accent),0x99),blurRadius:12,spreadRadius:0,offsetX:0,offsetY:0}];
  }
  refresh(); queuePersist();
}
function onFocusScale(el){
  spath('card.focusScale',Number(Number(el.value).toFixed(2)));
  refresh(); queuePersist();
}
function resetFocusScale(){
  dpath('card.focusScale');
  refresh(); queuePersist();
}

let guidedScope='global';
function onGuidedScope(scope){
  guidedScope=scope;
  renderGuided();
}

function layoutSummary(){
  const parts=[];
  LAYOUT_SCOPES.forEach(scope=>{
    const add=text=>parts.push(scope==='global'?text:`${text} on ${SCOPE_LABELS[scope]}`);
    Object.entries(layoutPicks(scope)).forEach(([k,v])=>{
      if(!LAYOUT_KEYS[k]) return;
      const noun=KEY_LABELS[k]&&KEY_LABELS[k][1];
      add(noun&&typeof v==='string'&&!/^\d+$/.test(v)?`${valueLabel(v,k)} ${noun}`:`${keyLabel(k)} ${String(valueLabel(v,k)).toLowerCase()}`);
    });
    const tree=detailsTree(scope);
    if(tree!==undefined){
      const p=detailsPreset(tree);
      add(`${p==='custom'?'Custom':DETAILS_PRESETS[p].label} details page`);
    }
  });
  return parts.length?shortList(parts):'Leave it all to the viewer';
}

function shortList(parts,max=3){
  return parts.length>max?`${parts.slice(0,max).join(', ')} and ${parts.length-max} more`:parts.join(', ');
}

// Checks shared by the Review step and the preview pane.

const CHECK_ICONS={
  ok:'<path d="M5 12l5 5 9-10"/>',
  warn:'<path d="M12 4l9 16H3z"/><path d="M12 10v4M12 17v.5"/>',
  err:'<circle cx="12" cy="12" r="9"/><path d="M9 9l6 6M15 9l-6 6"/>',
};
function checkIcon(kind){
  return `<svg aria-hidden="true" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">${CHECK_ICONS[kind]}</svg>`;
}

function checksHtml(ws,errs){
  const low=ws.filter(w=>w.fill).length;
  const light=ws.some(w=>w.light);
  const fonts=ws.some(w=>w.path==='fontFamily'||w.path==='bodyFontFamily');
  const n=errs.length;
  return [
    low?['warn',`${low} of ${CONTRAST_PAIRS.length} contrast pairs are too low`]:['ok',`Contrast passes, ${CONTRAST_PAIRS.length} pairs`],
    light?['warn','Background is too light']:['ok','Background is dark enough'],
    fonts?['warn','A font isn\'t one Moonfin ships']:['ok','Fonts are ones Moonfin ships'],
    n?['err',`${n} problem${n===1?'':'s'} to fix before export`]:['ok','Ready to export'],
  ].map(([kind,text])=>`<li class="check ${kind}">${checkIcon(kind)}${esc(text)}</li>`).join('');
}

function idProblem(){
  if(!ID_RE.test(ST.id)) return 'Use 2 to 40 lowercase letters, numbers, dashes or underscores.';
  if(RESERVED_IDS.includes(ST.id)) return 'That ID belongs to a built-in theme. Pick another one.';
  return '';
}

function reviewDetails(ws,errs){
  return (errs.length?`<p class="sub-h">Fix these before export</p><ul class="detail-list err">${errs.map(e=>`<li>${esc(e)}</li>`).join('')}</ul>`:'')
    +(ws.length?`<p class="sub-h">Warnings</p><ul class="detail-list warn">${ws.map(w=>`<li>${esc(plainWarning(w))}</li>`).join('')}</ul>
      <p class="muted">Export still works with warnings, but catalog submissions with warnings fail CI.</p>`:'');
}

function stepSummary(i){
  if(i===0) return GUIDE.base.name;
  if(i===1){ const n=colorChanges(); return n?`${n} changed from ${GUIDE.base.name}`:`Same as ${GUIDE.base.name}`; }
  if(i===2){
    const parts=[ST.fontFamily?fontLabel(ST.fontFamily):'App default font'];
    TOUCHES.forEach(([k,name])=>{ if(k==='textGlow'?(ST.textGlow||[]).length:ST[k]===true) parts.push(name.toLowerCase()); });
    if(ST.navSurface&&ST.navSurface!=='solid') parts.push(ST.navSurface+' nav');
    if(ST.card&&ST.card.focusEffect==='glow') parts.push('glow focus');
    return shortList(parts,4);
  }
  if(i===3) return layoutSummary();
  return 'Name, ID, checks, then export';
}

function seg(group,label,items,cur,handler){
  return `<div class="seg" role="group" aria-label="${esc(label)}" data-seg="${group}">${items.map(([v,l])=>
    `<button type="button" data-v="${esc(v)}" aria-pressed="${v===cur}" onclick="${handler}('${v}')">${esc(l)}</button>`).join('')}</div>`;
}

function colorsBody(){
  return `<div class="color-grid">${GUIDED_COLORS.map((g,i)=>{
    const v=colorValue(g);
    return `<div class="color-row" data-color="${i}">
      <input type="color" class="color-well" id="gc_${i}" value="${hex2rgb(v).toLowerCase()}" aria-label="${esc(g.name)}"
        oninput="onColorPick(${i},this)" onchange="endColorEdit()">
      <span class="color-text"><label for="gc_${i}" class="color-name">${esc(g.name)}</label>
        <span class="muted" data-color-hint="${i}">${esc(g.optional&&rpath(g.path)===undefined?'Follows the accent until you pick one':g.hint)}</span></span>
      <input class="hex" id="gh_${i}" value="${esc(v)}" maxlength="9" spellcheck="false" aria-label="${esc(g.name)} hex value" oninput="onColorHex(${i},this)">
      ${g.optional?`<button type="button" class="linkbtn" data-same-accent onclick="sameAsAccent()"${rpath(g.path)===undefined?' hidden':''}>Same as accent</button>`:''}
      <ul class="color-warn" data-color-warn="${i}"></ul>
    </div>`;
  }).join('')}</div>`;
}

function lookBody(){
  const body=ST.bodyFontFamily;
  const bodyOpts=BODY_FONTS.map(([v,l])=>`<option value="${esc(JSON.stringify(v))}">${esc(l)}</option>`).join('');
  return `
    <fieldset class="fs">
      <legend>Title font</legend>
      <div class="font-grid">${TITLE_FONTS.map(([v,l,face])=>`
        <label class="card-opt" data-font="${v}">
          <span class="card-top"><input type="radio" name="gd-title-font" value="${v}" onchange="onTitleFont(this.value)">
            <span class="aa" aria-hidden="true" style="font-family:'${face||v}'">Aa</span></span>
          <span class="card-name">${esc(l)}</span>
        </label>`).join('')}</div>
      <ul class="color-warn" data-font-warn="fontFamily"></ul>
      <div class="inline">
        <label for="gd-body" class="lbl">Body font</label>
        <select id="gd-body" data-spath="bodyFontFamily" onchange="onSel(this)"><option value="">Same as titles</option>${bodyOpts}</select>
        <span class="muted">Press Start 2P is drawn at 0.6 scale.</span>
      </div>
      <ul class="color-warn" data-font-warn="bodyFontFamily"></ul>
    </fieldset>
    <fieldset class="fs">
      <legend>Finishing touches</legend>
      <div class="touch-grid">${TOUCHES.map(([k,name,desc])=>`
        <label class="card-opt touch"><input type="checkbox" data-touch="${k}" onchange="onTouch('${k}',this.checked)">
          <span><span class="card-name strong">${esc(name)}</span><span class="muted">${esc(desc)}</span></span></label>`).join('')}</div>
    </fieldset>
    <div class="two auto">
      <div class="field"><span class="lbl">Nav surface</span>
        ${seg('navSurface','Nav surface',NAV_SURFACES.map(v=>[v,humanize(v)]),ST.navSurface||'solid','onNavSurface')}</div>
      <div class="field"><span class="lbl">Card focus</span>
        <div class="inline">${seg('focusEffect','Card focus',FOCUS_EFFECTS.map(v=>[v,humanize(v)]),(ST.card&&ST.card.focusEffect)||'ring','onFocusEffect')}
          <label for="gd-scale" class="sr">Focus size</label>
          <input id="gd-scale" type="range" min="1" max="1.15" step="0.01" oninput="onFocusScale(this)">
          <output for="gd-scale" id="gd-scale-out"></output>
          <button type="button" class="linkbtn" id="gd-scale-reset" onclick="resetFocusScale()">Reset</button>
        </div></div>
    </div>
    <p class="muted">Cards only grow when the viewer has card focus expansion turned on.</p>`;
}

function layoutBody(){
  const scopes=LAYOUT_SCOPES.map(s=>[s,SCOPE_LABELS[s]]);
  return `
    <div class="inline"><span class="lbl" id="gd-scope">Applies to</span>${seg('scope','Applies to',scopes,guidedScope,'onGuidedScope')}</div>
    <p class="muted">A device applies All devices first, then its own picks. Picks change looks only.</p>
    <div class="layout-grid">${Object.entries(LAYOUT_KEYS).map(([k,vals])=>`
      <label class="field"><span class="lbl">${esc(keyLabel(k))}</span>
        <select data-key="${k}" data-spath="layout.${guidedScope}.${k}" onchange="onSel(this)">
          <option value="">Leave it to the viewer</option>
          ${vals.map(v=>`<option value="${esc(JSON.stringify(v))}">${esc(valueLabel(v,k))}</option>`).join('')}
        </select>${LAYOUT_NOTES[k]?`<span class="muted">${esc(LAYOUT_NOTES[k])}</span>`:''}</label>`).join('')}</div>
    ${layoutExtras(guidedScope).map(t=>`<p class="muted">${t}</p>`).join('')}
    ${screenPicker(guidedScope)}`;
}

function reviewBody(){
  return `
    <div class="two">
      <label class="field"><span class="lbl">Name</span><input data-meta="displayName" maxlength="60" oninput="onMeta(this)"></label>
      <label class="field"><span class="lbl">ID</span><input data-meta="id" maxlength="40" spellcheck="false" oninput="onMeta(this)" aria-describedby="gd-id-msg">
        <span class="field-msg" id="gd-id-msg"></span></label>
      <label class="field"><span class="lbl">Description</span><input data-meta="description" placeholder="Optional" oninput="onMeta(this)"></label>
      <label class="field"><span class="lbl">Author</span><input data-meta="author" placeholder="Optional" maxlength="80" oninput="onMeta(this)"></label>
    </div>
    <div class="sub-h">Checks</div>
    <ul class="checks" id="reviewChecks"></ul>
    <div id="reviewDetails"></div>`;
}

function stepBody(i){
  if(i===0) return '<div id="baseChips"></div>';
  if(i===1) return colorsBody();
  if(i===2) return lookBody();
  if(i===3) return layoutBody();
  return reviewBody();
}

function compactRow(i){
  if(i===0) return '<div id="baseChips" class="compact"></div>';
  if(i===1) return `<div class="chips compact" role="group" aria-label="Main colors">${GUIDED_COLORS.map((g,c)=>
    `<button type="button" class="color-chip" data-chip="${c}" onclick="openStep(1,${c})"><span class="mini-well" aria-hidden="true"></span>${esc(g.name)}</button>`).join('')}</div>`;
  return '';
}

function renderGuided(){
  const host=document.getElementById('steps');
  if(!host||view!=='guided') return;
  host.innerHTML=STEPS.map((s,i)=>{
    const done=GUIDE.done.includes(i);
    if(i===GUIDE.step){
      const last=i===STEPS.length-1;
      return `<li class="step open" aria-current="step">
        <div class="step-row"><span class="step-num on" aria-hidden="true">${i+1}</span>
          <div class="grow"><h2 class="step-title big">${esc(s.title)}</h2><p class="step-intro">${esc(s.intro)}</p></div>
          <span class="muted">Step ${i+1} of ${STEPS.length}</span></div>
        <div class="step-body">${stepBody(i)}</div>
        <div class="step-nav">
          ${i?`<button type="button" class="btn btn-s" onclick="openStep(${i-1})">Back to ${esc(STEPS[i-1].title==='Start from a base'?'Base':STEPS[i-1].title)}</button>`:'<span></span>'}
          ${last?'<button type="button" class="btn btn-p" onclick="doExport()">Export JSON</button>'
            :`<button type="button" class="btn btn-p" onclick="openStep(${i+1})">Next: ${esc(s.next)}</button>`}
        </div></li>`;
    }
    return `<li class="step${done?' done':''}">
      <h2 class="step-h"><button type="button" class="step-head" onclick="openStep(${i})">
        <span class="step-num${done?' ok':''}" aria-hidden="true">${done?checkIcon('ok'):i+1}</span>
        <span class="step-title">${esc(s.title)}${done?'<span class="sr">, done</span>':''}</span>
        <span class="step-sum" data-sum="${i}"></span></button></h2>
      ${done?compactRow(i):''}</li>`;
  }).join('');
  if(GUIDE.step===0){ loadCatalog(); }
  loadBuiltIns();
  renderBaseChips();
  syncGuided();
}

function openStep(i,focusColor){
  if(i===GUIDE.step&&focusColor==null) return;
  if(!GUIDE.done.includes(GUIDE.step)) GUIDE.done.push(GUIDE.step);
  GUIDE.step=Math.max(0,Math.min(STEPS.length-1,i));
  renderGuided();
  const open=document.querySelector('.step.open');
  if(open&&open.scrollIntoView) open.scrollIntoView({block:'nearest'});
  const target=focusColor!=null?document.getElementById('gc_'+focusColor):open&&open.querySelector('h2');
  if(target){
    if(target.tagName==='H2') target.tabIndex=-1;
    target.focus({preventScroll:true});
  }
}

// Updates the values shown in place, so an input that's in use keeps its focus and picker.
function syncGuided(){
  syncScreenPickers();
  const ws=themeWarnings(ST), errs=exportIssues();
  const checks=checksHtml(ws,errs);
  const pv=document.getElementById('previewChecks');
  if(pv) pv.innerHTML=checks;
  if(view!=='guided') return;
  document.querySelectorAll('[data-sum]').forEach(el=>{ el.textContent=stepSummary(Number(el.dataset.sum)); });
  document.querySelectorAll('[data-chip]').forEach(el=>{
    const v=colorValue(GUIDED_COLORS[el.dataset.chip]);
    el.querySelector('.mini-well').style.background=hex2css(v);
    el.setAttribute('aria-label',`Edit ${GUIDED_COLORS[el.dataset.chip].name}, ${hex2rgb(v)}`);
  });
  document.querySelectorAll('[data-color]').forEach(row=>{
    const i=Number(row.dataset.color), g=GUIDED_COLORS[i], v=colorValue(g);
    const well=row.querySelector('.color-well'), hex=row.querySelector('.hex');
    if(document.activeElement!==well) well.value=hex2rgb(v).toLowerCase();
    if(document.activeElement!==hex) hex.value=v;
    if(g.optional){
      const unset=rpath(g.path)===undefined;
      row.querySelector('[data-same-accent]').hidden=unset;
      row.querySelector('[data-color-hint]').textContent=unset?'Follows the accent until you pick one':g.hint;
    }
    row.querySelector('[data-color-warn]').innerHTML=colorWarnings(ws,i).map(m=>`<li>${esc(m)}</li>`).join('');
  });
  document.querySelectorAll('input[name="gd-title-font"]').forEach(r=>{
    r.checked=r.value===(ST.fontFamily==='Roboto'?'':ST.fontFamily||'');
    r.closest('.card-opt').classList.toggle('on',r.checked);
  });
  document.querySelectorAll('[data-font-warn]').forEach(el=>{
    const k=el.dataset.fontWarn;
    el.innerHTML=ws.some(w=>w.path===k)?`<li>${esc(`"${ST[k]}" isn't one of the fonts Moonfin ships. Apps use their default font instead.`)}</li>`:'';
  });
  document.querySelectorAll('[data-touch]').forEach(el=>{
    const k=el.dataset.touch;
    el.checked=k==='textGlow'?Array.isArray(ST.textGlow)&&ST.textGlow.length>0:ST[k]===true;
    el.closest('.card-opt').classList.toggle('on',el.checked);
  });
  document.querySelectorAll('[data-seg="scope"] button').forEach(b=>{
    const n=Object.keys(layoutPicks(b.dataset.v)).length;
    b.textContent=SCOPE_LABELS[b.dataset.v]+(n?` (${n})`:'');
  });
  const cur={navSurface:ST.navSurface||'solid',focusEffect:(ST.card&&ST.card.focusEffect)||'ring',scope:guidedScope};
  document.querySelectorAll('[data-seg]').forEach(g=>{
    if(!(g.dataset.seg in cur)) return;
    g.querySelectorAll('button').forEach(b=>b.setAttribute('aria-pressed',String(b.dataset.v===cur[g.dataset.seg])));
  });
  const sc=document.getElementById('gd-scale');
  if(sc){
    const set=ST.card&&typeof ST.card.focusScale==='number';
    if(document.activeElement!==sc) sc.value=set?ST.card.focusScale:1.05;
    document.getElementById('gd-scale-out').textContent=set?ST.card.focusScale.toFixed(2)+'x':'Default';
    document.getElementById('gd-scale-reset').hidden=!set;
  }
  document.querySelectorAll('#steps select[data-spath]').forEach(el=>{ if(document.activeElement!==el) setSelect(el,rpath(el.dataset.spath)); });
  syncMeta(document.activeElement);
  const idMsg=document.getElementById('gd-id-msg');
  if(idMsg) idMsg.textContent=idProblem();
  const rc=document.getElementById('reviewChecks');
  if(rc) rc.innerHTML=checks;
  const rd=document.getElementById('reviewDetails');
  if(rd) rd.innerHTML=reviewDetails(ws,errs);
}
