const BOOK_DEFAULTS = {
  background: '#FF0F182A',
  accent: '#FF32B9E8',
  mutedText: '#FF9EDBFF',
  primaryText: '#FFDCEFFF',
  sectionTitle: '#FFFFE6C3',
  divider: '#223E5F82',
  placeholder: '#FF2C77B7',
  shadow: '#24000000',
  gradientTop: '#FF18263D',
  gradientBottom: '#FF0B1424',
  inactiveChip: '#556388A8',
  placeholderPalette: [
    '#FF1A5C9A',
    '#FF2E7D32',
    '#FF6A1B9A',
    '#FF00695C',
    '#FFC62828',
    '#FF4527A0',
    '#FF558B2F',
    '#FF283593',
    '#FF4E342E',
    '#FF00838F',
  ],
};

function cloneBookDefaults() {
  return {
    ...BOOK_DEFAULTS,
    placeholderPalette: [...BOOK_DEFAULTS.placeholderPalette],
  };
}

// The editor starts from a copy of the built-in Moonfin theme, bases/moonfin.theme.json.
const ST = {
  id: 'my-theme',
  displayName: 'My Theme',
  description: '',
  colors: {
    background:        '#FF101010',
    onBackground:      '#FFFFFFFF',
    surface:           '#FF1A1A1A',
    onSurface:         '#FFFFFFFF',
    surfaceVariant:    '#FF252525',
    scrim:             '#CC000000',
    accent:            '#FF00A4DC',
    onAccent:          '#FFFFFFFF',
    buttonNormal:      '#FF2A2A2A',
    buttonFocused:     '#FFFFFFFF',
    buttonDisabled:    '#FF1E1E1E',
    buttonActive:      '#FF00A4DC',
    onButtonNormal:    '#FFFFFFFF',
    onButtonFocused:   '#FF00A4DC',
    onButtonDisabled:  '#FF666666',
    inputBackground:   '#FF2A2A2A',
    inputFocused:      '#FF2A2A2A',
    inputBorder:       '#FF404040',
    inputBorderFocused:'#FF00A4DC',
    rangeTrack:        '#FF404040',
    rangeProgress:     '#FF00A4DC',
    rangeThumb:        '#FF00A4DC',
    seekbarBuffered:   '#CC404040',
    badgeBackground:   '#FF00A4DC',
    onBadge:           '#FFFFFFFF',
    badgeUnplayed:     '#FF00A4DC',
    badgeWatched:      '#FF4CAF50',
    recordingActive:   '#FFF44336',
    recordingScheduled:'#FFFF9800',
    accentSecondary:   '#FF00F0FF',
  },
  borders: {
    cardBorder:    { color: '#00000000', width: 1 },
    chipBorder:    { color: '#558EC8F0', width: 1 },
    focusBorder:   { color: '#FF00A4DC', width: 2 },
    cardRadius: 8,
    chipRadius: 999,
    chipBackground: '#1F8EC8F0',
    focusGlow: [],
  },
  semantic: {
    statusAvailable:    '#FF22C55E',
    statusRequested:    '#FF9333EA',
    statusPending:      '#FFEAB308',
    statusDownloading:  '#FF6366F1',
    statusError:        '#FFEF4444',
    mediaTypeBadgeMovie:'#FF3B82F6',
    mediaTypeBadgeShow: '#FF8B5CF6',
  },
  book: cloneBookDefaults(),
  textGlow: [],
  navColorCycle: [],
};

const HEX_RE=/^#(?:[0-9A-Fa-f]{6}|[0-9A-Fa-f]{8})$/;
const ID_RE=/^[a-z0-9_-]{2,40}$/;
const RESERVED_IDS=['moonfin','neon_pulse','glass','8bit_hero'];
const MAX_THEME_BYTES=256*1024;
const REQUIRED_COLOR_KEYS=['background','onBackground','surface','onSurface','surfaceVariant','scrim','accent','onAccent',
  'buttonNormal','buttonFocused','buttonDisabled','buttonActive','onButtonNormal','onButtonFocused','onButtonDisabled',
  'inputBackground','inputFocused','inputBorder','inputBorderFocused','rangeTrack','rangeProgress','rangeThumb',
  'seekbarBuffered','badgeBackground','onBadge','badgeUnplayed','badgeWatched','recordingActive','recordingScheduled'];
const REQUIRED_SEMANTIC_KEYS=['statusAvailable','statusRequested','statusPending','statusDownloading','mediaTypeBadgeMovie','mediaTypeBadgeShow'];
const BOOK_COLOR_KEYS=Object.keys(BOOK_DEFAULTS).filter(k=>k!=='placeholderPalette');
const OPTIONAL_COLOR_KEYS=['error','card','accentSecondary'];
const FLAG_KEYS=['transparentNavbarSurface','isGlass','isPixel','accentTitles','edgeGlow','outlinePanels'];
const NAV_SURFACES=['solid','translucent','transparent','glass'];
const FOCUS_EFFECTS=['ring','glow'];
const FONTS=[
  ['Roboto','Roboto'],
  ['ArchivoNarrow','Archivo Narrow'],
  ['NeonPulseDisplay','Orbitron (NeonPulseDisplay)'],
  ['NeonPulseBody','Rajdhani (NeonPulseBody)'],
  ['EightBitHero','Press Start 2P (EightBitHero)'],
];
const FONT_NAMES=FONTS.map(f=>f[0]);
const LAYOUT_SCOPES=['global','tv','mobile','desktop'];
const BLUR_VALUES=Array.from({length:26},(_,i)=>String(i));
const LAYOUT_KEYS={
  navbarPosition:['top','left','bottom'],
  topNavbarStyle:['classic','tabline','atlas'],
  sidebarStyle:['classic','reel','mosaic'],
  bottomNavbarStyle:['dock','split','strip'],
  detailScreenStyle:['classic','modern','spotlight','nouveau','minimalist','stage','premiere','quickLook','frost','marquee'],
  homeRowsStyle:['v1','v2','carousel'],
  libraryStyle:['classic','modern','docked'],
  musicLibraryStyle:['classic','quickAccess','immersive'],
  bookLibraryStyle:['classic','readingRoom','bookstore'],
  calendarStyle:['agenda','countdown'],
  mediaBarMode:['moonfin','makd','bookshelf','gallery','banner','aya','off'],
  homeBackdropStyle:['off','fullScreen','corner','top'],
  detailsBackdropEnabled:[true,false],
  detailsScreenBlur:BLUR_VALUES,
  browsingBlur:BLUR_VALUES,
  detailExpandedTabs:[true,false],
  posterSize:['small','medium','large','extraLarge'],
};
const LAYOUT_NOTES={
  bottomNavbarStyle:'Only Moonfin on phones draws this. TV apps skip it.',
  bookLibraryStyle:'Roku has one book layout and skips this.',
};
// The blocks each screen offers a layout tree, the same as the catalogs in
// detail_layout.dart and media_bar_layout.dart.
const DETAILS_FOCUSABLE=['overview','actions','tracks','facts','episodes','collection','cast','extras','chapters','collections','similar','reviews','seerrFacts','seerrTags','streaming','seerrCollection','seerrRows'];
const PERSON_FOCUSABLE=['overview','actions','filmography','appearances','crew'];
const TREE_SCRIMS=['flat','bottom','start','none'];
const SCREEN_BLOCKS={
  details:{
    ids:['backdrop','poster','title','info',...DETAILS_FOCUSABLE],
    focusable:DETAILS_FOCUSABLE,
    required:['actions'],
    root:'column',
    options:{backdrop:{scrim:TREE_SCRIMS}},
  },
  person:{
    ids:['backdrop','poster','title','info',...PERSON_FOCUSABLE],
    focusable:PERSON_FOCUSABLE,
    required:[],
    root:'column',
    options:{backdrop:{scrim:TREE_SCRIMS}},
  },
  mediaBar:{
    ids:['backdrop','logo','release','info','ratings','overview','buttons','dots','arrows'],
    focusable:[],
    required:['logo'],
    root:'overlay',
    options:{backdrop:{scrim:TREE_SCRIMS},dots:{style:['dots','bars']},arrows:{style:['edges','pair']}},
  },
};
// The limits on a tree, the same as screen_layout.dart's.
const TREE_LIMITS={depth:6,children:24,nodes:64};
const TREE_CONTAINERS=['column','row','grid','rail','overlay'];
const TREE_GAPS=['none','small','medium','large'];
const TREE_ALIGNS=['topStart','top','topEnd','start','center','end','bottomStart','bottom','bottomEnd'];
const TREE_ONLY=[['columns','grid'],['itemWidth','rail'],['height','overlay']];
const TREE_SURFACES=['none','card'];
const DETAILS_PRESETS={
  stacked:{label:'Stacked',tree:{type:'column',children:[{block:'poster',align:'center'},'title','info','actions','overview']}},
  beside:{label:'Poster beside',tree:{type:'column',gap:'large',children:[
    {type:'row',gap:'large',children:[
      {type:'column',flex:1,children:['poster','actions']},
      {type:'column',flex:3,gap:'small',children:['title','info','overview','tracks','facts','episodes']}]}]}},
  hero:{label:'Hero banner',tree:{type:'column',gap:'large',children:[
    {type:'overlay',height:0.55,gap:'large',children:['backdrop',{type:'column',align:'bottomStart',gap:'small',children:['title','info','actions']}]},
    'overview','tracks']}},
  right:{label:'Poster on the right',tree:{type:'column',gap:'large',children:[
    {type:'row',gap:'large',children:[
      {type:'column',flex:3,gap:'small',children:['title','info','actions','overview','tracks']},
      {block:'poster',align:'end'}]}]}},
  grid:{label:'Rows in a grid',tree:{type:'column',gap:'large',children:[
    {type:'row',gap:'large',children:['poster',{type:'column',flex:3,gap:'small',children:['title','info','actions','overview']}]},
    {type:'grid',columns:2,children:['cast','similar','extras','collections']}]}},
  rail:{label:'Rows side by side',tree:{type:'column',gap:'large',children:[
    'title','info','actions','overview',{type:'rail',itemWidth:0.6,children:['cast','similar','extras']}]}},
};
const CONTRAST_PAIRS=[
  ['colors.onBackground','colors.background',4.5],
  ['colors.onSurface','colors.surface',4.5],
  ['colors.onAccent','colors.accent',3],
  ['colors.onButtonNormal','colors.buttonNormal',3],
  ['colors.onButtonFocused','colors.buttonFocused',3],
  ['borders.focusBorder.color','colors.background',3],
];
const OPT_INIT={
  'colors.accentSecondary':()=>ST.colors.accent,
  'colors.card':()=>ST.colors.surface,
  'colors.error':()=>'#FFEF4444',
  'semantic.statusError':()=>'#FFEF4444',
  'card.focusScale':()=>1.05,
};
// Older drafts carry the old mock preview's settings, which never export.
const EDITOR_KEYS=['previewNavMode','previewProfile'];
let layoutScope='global';

const DRAFT_KEY='moonfin-theme-editor-draft-v1';
const EDITOR_LAYOUT_KEY='moonfin-theme-editor-layout-v1';
const EDITOR_EXPORT_VERSION='2026.11.30';
let dirty=false;
let persistTimer=null;
let editorWidth=540;
let view='guided';

function maxEditorWidthForViewport(){
  return Math.max(380,Math.min(820,window.innerWidth-460));
}

function clampEditorWidth(w){
  return Math.min(maxEditorWidthForViewport(),Math.max(380,Math.round(w)));
}

function saveEditorLayout(){
  try{ localStorage.setItem(EDITOR_LAYOUT_KEY,JSON.stringify({editorWidth,view})); }catch(e){}
}

function applyEditorWidth(width,persist=true){
  editorWidth=clampEditorWidth(width);
  const scale=Math.max(1,Math.min(1.28,1+((editorWidth-360)/(760-360))*0.28));
  document.documentElement.style.setProperty('--editor-width',editorWidth+'px');
  document.documentElement.style.setProperty('--editor-scale',scale.toFixed(3));
  if(persist) saveEditorLayout();
}

function loadEditorLayout(){
  let saved=null;
  try{ saved=JSON.parse(localStorage.getItem(EDITOR_LAYOUT_KEY)||'null'); }catch(e){}
  applyEditorWidth(saved&&saved.editorWidth?saved.editorWidth:Math.min(540,Math.round(window.innerWidth*0.38)),false);
  setView(saved&&saved.view==='expert'?'expert':'guided',false);
}

// Both views edit the same theme, so switching only redraws the panel that shows.
function setView(next,persist=true){
  view=next==='expert'?'expert':'guided';
  document.body.dataset.view=view;
  const sw=document.getElementById('expertToggle');
  if(sw) sw.checked=view==='expert';
  if(view==='expert'){
    // Guided steps can add glow, text glow and layout entries, so the lists are rebuilt.
    rebuildSections();
    populateAll();
  } else renderGuided();
  renderWarnings();
  if(persist) saveEditorLayout();
}

function initEditorResizer(){
  const layout=document.querySelector('.layout');
  const resizer=document.getElementById('editorResizer');
  if(!layout||!resizer) return;

  let dragging=false;
  const onMove=(ev)=>{
    if(!dragging) return;
    const x=('touches' in ev&&ev.touches.length)?ev.touches[0].clientX:ev.clientX;
    const left=layout.getBoundingClientRect().left;
    applyEditorWidth(x-left,false);
  };
  const onUp=()=>{
    if(!dragging) return;
    dragging=false;
    document.body.classList.remove('resizing');
    applyEditorWidth(editorWidth,true);
    window.removeEventListener('mousemove',onMove);
    window.removeEventListener('mouseup',onUp);
    window.removeEventListener('touchmove',onMove);
    window.removeEventListener('touchend',onUp);
  };

  resizer.addEventListener('mousedown',(ev)=>{
    ev.preventDefault();
    dragging=true;
    document.body.classList.add('resizing');
    window.addEventListener('mousemove',onMove);
    window.addEventListener('mouseup',onUp);
  });
  resizer.addEventListener('touchstart',(ev)=>{
    dragging=true;
    document.body.classList.add('resizing');
    window.addEventListener('touchmove',onMove,{passive:false});
    window.addEventListener('touchend',onUp);
  },{passive:true});

  window.addEventListener('resize',()=>applyEditorWidth(editorWidth,false));
}

// Colors are #RRGGBB or #AARRGGBB with alpha first, so a 6 digit value is opaque.
function argb(h){ const s=String(h||'').replace('#',''); return s.length===6?'FF'+s:s; }
function hex2css(h){
  if(!h||typeof h!=='string') return 'rgba(0,0,0,0)';
  const s=argb(h);
  if(s.length!==8) return 'rgba(0,0,0,1)';
  const a=parseInt(s.slice(0,2),16)/255,r=parseInt(s.slice(2,4),16),
        g=parseInt(s.slice(4,6),16),b=parseInt(s.slice(6,8),16);
  return `rgba(${r},${g},${b},${a.toFixed(3)})`;
}
function hex2rgb(h){ const s=argb(h); return s.length>=8?'#'+s.slice(2,8).toUpperCase():'#000000'; }
function hex2a(h){ const s=argb(h); return s.length===8?parseInt(s.slice(0,2),16):255; }
function rgb_a_to_hex(rgb,a){ return '#'+Math.round(a).toString(16).padStart(2,'0').toUpperCase()+(rgb||'#000000').replace('#','').toUpperCase(); }
function parseHex(v){
  return typeof v==='string'&&HEX_RE.test(v)?'#'+argb(v).toUpperCase():null;
}
function esc(s){
  return String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
}
function humanize(k){ return String(k).replace(/([A-Z])/g,' $1').replace(/^./,c=>c.toUpperCase()); }

function setStatus(text,type='ok'){
  const p=document.getElementById('statusPill');
  if(!p) return;
  p.textContent=text;
  p.className='status-pill '+type;
}

function setIssues(items){
  const box=document.getElementById('issueList');
  if(!box) return;
  box.innerHTML=(items||[]).map(msg=>`<li>${esc(msg)}</li>`).join('');
}

function renderWarnings(){
  const ws=themeWarnings(ST);
  document.querySelectorAll('.fwarn').forEach(n=>n.remove());
  document.querySelectorAll('.sec.has-warn').forEach(n=>n.classList.remove('has-warn'));
  ws.forEach(w=>{
    const row=document.querySelector(`[data-cpath="${w.path}"],[data-wpath="${w.path}"]`);
    if(!row) return;
    row.insertAdjacentHTML('afterend',`<div class="fwarn">${esc(w.msg)}</div>`);
    const sec=row.closest('.sec');
    if(sec) sec.classList.add('has-warn');
  });
  const box=document.getElementById('warnList');
  if(box) box.innerHTML=ws.length
    ?ws.map(w=>`<li>${esc(w.msg)}</li>`).join('')+'<li class="warn-note">Export still works with warnings, but catalog submissions with warnings fail CI.</li>'
    :'';
}

// Runs after every edit: warnings, the guided steps and the live preview follow the theme.
function refresh(){
  renderWarnings();
  syncGuided();
  previewThemeChanged();
}

function stampDirty(v){
  dirty=!!v;
  const d=document.getElementById('dirtyFlag');
  if(d) d.textContent=dirty?'Unsaved changes':'Clean';
}

function queuePersist(){
  stampDirty(true);
  setStatus('Editing','warn');
  hideNotice();
  if(persistTimer) clearTimeout(persistTimer);
  persistTimer=setTimeout(()=>saveDraft(true),700);
}

function snapshot(){
  return JSON.parse(JSON.stringify(ST));
}

function saveDraft(silent=false){
  persistTimer=null;
  try{
    const payload={savedAt:new Date().toISOString(),state:snapshot(),guide:guideState()};
    localStorage.setItem(DRAFT_KEY,JSON.stringify(payload));
    const stamp=document.getElementById('draftStamp');
    if(stamp) stamp.textContent='Draft: '+new Date(payload.savedAt).toLocaleString();
    stampDirty(false);
    setIssues([]);
    if(!silent) setStatus('Draft saved','ok');
  }catch(e){
    setStatus('Draft save failed','err');
    setIssues(['Could not write draft to local storage.']);
  }
}

function formatWhen(iso){
  const d=new Date(iso);
  if(isNaN(d)) return 'an earlier visit';
  return d.toLocaleDateString(undefined,{month:'short',day:'numeric'})+' at '+d.toLocaleTimeString(undefined,{hour:'numeric',minute:'2-digit'});
}

let noticeUndo=null;
function showNotice(text,undo){
  noticeUndo=undo||null;
  document.getElementById('noticeText').textContent=text;
  document.getElementById('noticeUndo').hidden=!undo;
  document.getElementById('notice').hidden=false;
}
function hideNotice(){
  const n=document.getElementById('notice');
  if(n) n.hidden=true;
  noticeUndo=null;
}
function undoNotice(){
  const fn=noticeUndo;
  hideNotice();
  if(fn) fn();
}

// The draft from an earlier visit comes back on load, and Undo sets it aside without deleting it.
function restoreDraftOnLoad(){
  let d=null;
  try{ d=JSON.parse(localStorage.getItem(DRAFT_KEY)||'null'); }catch(e){}
  if(!d||!d.state||typeof d.state!=='object'||Array.isArray(d.state)) return;
  loadFromObj(d.state,false);
  setGuideState(d.guide);
  const stamp=document.getElementById('draftStamp');
  if(stamp&&d.savedAt) stamp.textContent='Draft: '+new Date(d.savedAt).toLocaleString();
  stampDirty(false);
  setStatus('Draft restored','ok');
  showNotice('Restored your draft from '+formatWhen(d.savedAt),()=>{
    resetToStart();
    setStatus('Draft set aside','ok');
  });
}

function resetToStart(){
  if(persistTimer) clearTimeout(persistTimer);
  persistTimer=null;
  loadFromObj(START_STATE,false);
  setGuideState(null);
  stampDirty(false);
}

function clearDraft(){
  resetToStart();
  try{ localStorage.removeItem(DRAFT_KEY); }catch(e){}
  hideNotice();
  setIssues([]);
  const stamp=document.getElementById('draftStamp');
  if(stamp) stamp.textContent='No draft saved';
  setStatus('Draft cleared','ok');
}

function clampNumber(value,min,max,fallback){
  const parsed=typeof value==='number'?value:parseFloat(value);
  if(!Number.isFinite(parsed)) return fallback;
  return Math.min(max,Math.max(min,parsed));
}

function normalizeStateForConstraints(){
  if(!ST.borders||typeof ST.borders!=='object') ST.borders={};

  ['cardBorder','chipBorder','focusBorder'].forEach((key)=>{
    if(!ST.borders[key]||typeof ST.borders[key]!=='object') ST.borders[key]={};
    ST.borders[key].width=clampNumber(ST.borders[key].width,0,16,key==='focusBorder'?2:1);
  });

  if(ST.borders.navBorder&&typeof ST.borders.navBorder==='object'){
    ST.borders.navBorder.width=clampNumber(ST.borders.navBorder.width,0,16,1);
  }

  const normalizeRadius=(value,fallback)=>{
    if(typeof value==='number'){
      return clampNumber(value,0,9999,fallback);
    }
    if(value&&typeof value==='object'&&!Array.isArray(value)){
      return {
        topLeft:clampNumber(value.topLeft,0,9999,fallback),
        topRight:clampNumber(value.topRight,0,9999,fallback),
        bottomLeft:clampNumber(value.bottomLeft,0,9999,fallback),
        bottomRight:clampNumber(value.bottomRight,0,9999,fallback),
      };
    }
    return fallback;
  };

  ST.borders.cardRadius=normalizeRadius(ST.borders.cardRadius,8);
  ST.borders.chipRadius=normalizeRadius(ST.borders.chipRadius,999);

  if(!Array.isArray(ST.borders.focusGlow)) ST.borders.focusGlow=[];
  ST.borders.focusGlow=ST.borders.focusGlow.slice(0,8).map((sh)=>({
    ...sh,
    color:sh&&sh.color?sh.color:'#99FF2E92',
    blurRadius:clampNumber(sh&&sh.blurRadius,0,64,8),
    spreadRadius:clampNumber(sh&&sh.spreadRadius,-32,32,0),
    offsetX:clampNumber(sh&&sh.offsetX,-500,500,0),
    offsetY:clampNumber(sh&&sh.offsetY,-500,500,0),
  }));

  if(!Array.isArray(ST.textGlow)) ST.textGlow=[];
  ST.textGlow=ST.textGlow.slice(0,8).map((glow)=>{
    const g={
      ...glow,
      color:glow&&glow.color?glow.color:'#6600E5FF',
      blurRadius:clampNumber(glow&&glow.blurRadius,0,64,8),
      offsetX:clampNumber(glow&&glow.offsetX,-500,500,0),
      offsetY:clampNumber(glow&&glow.offsetY,-500,500,0),
    };
    if('spreadRadius' in g) g.spreadRadius=0;
    return g;
  });

  if(!Array.isArray(ST.navColorCycle)) ST.navColorCycle=[];
  ST.navColorCycle=ST.navColorCycle.slice(0,16);

  if(!ST.book||typeof ST.book!=='object') ST.book=cloneBookDefaults();
  if(!Array.isArray(ST.book.placeholderPalette)) ST.book.placeholderPalette=[];
  if(ST.book.placeholderPalette.length<1){
    ST.book.placeholderPalette=['#FF1A5C9A'];
  }
  if(ST.book.placeholderPalette.length>16){
    ST.book.placeholderPalette=ST.book.placeholderPalette.slice(0,16);
  }
}

// Mirrors validate() in the Themes repo's scripts/validate-themes.mjs, so an export
// that passes here passes catalog CI and the servers.
function validateTheme(t){
  const e=[];
  const isObj=v=>v!==null&&typeof v==='object'&&!Array.isArray(v);
  const colorVal=(v,p)=>{ if(typeof v!=='string'||!HEX_RE.test(v)) e.push(`${p} must be a color (#RRGGBB or #AARRGGBB)`); };
  const color=(o,k,p)=>{ if(!isObj(o)||!(k in o)) e.push(`${p} is required`); else colorVal(o[k],p); };
  const numVal=(v,p,min,max)=>{
    if(!isNum(v)) e.push(`${p} must be a number`);
    else if(v<min||v>max) e.push(`${p} must be between ${min} and ${max}`);
  };
  const num=(o,k,p,min,max)=>{ if(!isObj(o)||!(k in o)) e.push(`${p} is required`); else numVal(o[k],p,min,max); };
  const optColor=(o,k,p)=>{ if(k in o) colorVal(o[k],p); };
  const optBool=(o,k,p)=>{ if(k in o&&typeof o[k]!=='boolean') e.push(`${p} must be true or false`); };
  const optStr=(o,k,p)=>{ if(k in o&&typeof o[k]!=='string') e.push(`${p} must be a string`); };
  const optEnum=(o,k,p,values)=>{ if(k in o&&!values.includes(o[k])) e.push(`${p} must be one of ${values.join(', ')}`); };
  const reqObj=(o,k,p)=>{
    if(!isObj(o)||!(k in o)){ e.push(`${p} is required`); return null; }
    if(!isObj(o[k])){ e.push(`${p} must be an object`); return null; }
    return o[k];
  };
  const optObj=(o,k,p)=>{
    if(!(k in o)) return null;
    if(!isObj(o[k])){ e.push(`${p} must be an object`); return null; }
    return o[k];
  };
  const reqStr=(o,k,p)=>{
    if(!(k in o)){ e.push(`${p} is required`); return ''; }
    const v=o[k];
    if(typeof v!=='string'){ e.push(`${p} must be a string`); return ''; }
    if(!v.trim()){ e.push(`${p} cannot be empty`); return ''; }
    return v;
  };
  const borderObj=(b,p)=>{ color(b,'color',`${p}.color`); num(b,'width',`${p}.width`,0,16); };
  const reqBorder=(o,k,p)=>{ const b=reqObj(o,k,p); if(b) borderObj(b,p); };
  const radius=(o,k,p)=>{
    if(!isObj(o)||!(k in o)){ e.push(`${p} is required`); return; }
    const r=o[k];
    if(isNum(r)){ numVal(r,p,0,9999); return; }
    if(!isObj(r)){ e.push(`${p} must be a number or corner object`); return; }
    RADIUS_KEYS.forEach(c=>num(r,c,`${p}.${c}`,0,9999));
  };
  const shadowArray=(arr,p,allowSpread)=>{
    if(!Array.isArray(arr)){ e.push(`${p} must be an array`); return; }
    if(arr.length>8) e.push(`${p} must contain at most 8 entries`);
    arr.forEach((entry,i)=>{
      const q=`${p}[${i}]`;
      if(!isObj(entry)){ e.push(`${q} must be an object`); return; }
      color(entry,'color',`${q}.color`);
      num(entry,'blurRadius',`${q}.blurRadius`,0,64);
      num(entry,'offsetX',`${q}.offsetX`,-500,500);
      num(entry,'offsetY',`${q}.offsetY`,-500,500);
      if('spreadRadius' in entry){
        if(!allowSpread){
          if(!isNum(entry.spreadRadius)||Math.abs(entry.spreadRadius)>0) e.push(`${q}.spreadRadius must be 0 for textGlow`);
        } else {
          numVal(entry.spreadRadius,`${q}.spreadRadius`,-32,32);
        }
      } else if(allowSpread){
        e.push(`${q}.spreadRadius is required`);
      }
    });
  };
  const hasScript=s=>/<\/?script/i.test(s);

  if(!isObj(t)) return ['theme must be a JSON object'];

  if('schemaVersion' in t&&t.schemaVersion!==1&&t.schemaVersion!==2) e.push('schemaVersion must be 1 or 2');

  const id=reqStr(t,'id','id');
  if(id&&!ID_RE.test(id)) e.push('id must be 2 to 40 lowercase letters, numbers, dashes or underscores');
  else if(RESERVED_IDS.includes(id)) e.push(`id "${id}" is reserved for a built-in theme`);

  const displayName=reqStr(t,'displayName','displayName');
  if(hasScript(displayName)) e.push('displayName cannot contain script tags');
  optStr(t,'description','description');
  if(typeof t.description==='string'&&hasScript(t.description)) e.push('description cannot contain script tags');
  optStr(t,'author','author');
  if(typeof t.author==='string'){
    if(t.author.length>80) e.push('author must be at most 80 characters');
    if(hasScript(t.author)) e.push('author cannot contain script tags');
  }
  optStr(t,'fontFamily','fontFamily');
  optStr(t,'bodyFontFamily','bodyFontFamily');
  FLAG_KEYS.forEach(k=>optBool(t,k,k));
  optEnum(t,'navSurface','navSurface',NAV_SURFACES);

  const card=optObj(t,'card','card');
  if(card){
    if('focusScale' in card) numVal(card.focusScale,'card.focusScale',1,1.15);
    optEnum(card,'focusEffect','card.focusEffect',FOCUS_EFFECTS);
  }
  const layout=optObj(t,'layout','layout');
  if(layout){
    // Unknown scopes and keys pass, so a newer app can add them.
    LAYOUT_SCOPES.forEach(scope=>{
      const s=optObj(layout,scope,`layout.${scope}`);
      if(!s) return;
      Object.entries(LAYOUT_KEYS).forEach(([k,allowed])=>{
        if(!(k in s)) return;
        const p=`layout.${scope}.${k}`;
        if(allowed===BLUR_VALUES){
          const v=s[k];
          const n=typeof v==='string'&&/^[0-9]{1,2}$/.test(v)?Number(v):v;
          if(!Number.isInteger(n)||n<0||n>25) e.push(`${p} must be a whole number from 0 to 25`);
        } else {
          optEnum(s,k,p,allowed);
        }
      });
    });
  }

  const screens=optObj(t,'screens','screens');
  if(screens){
    // Screens and scopes it doesn't know pass, as they do under layout.
    Object.entries(SCREEN_BLOCKS).forEach(([screen,blocks])=>{
      const trees=optObj(screens,screen,`screens.${screen}`);
      if(trees) LAYOUT_SCOPES.forEach(scope=>{ if(scope in trees) e.push(...treeErrors(trees[scope],blocks,`screens.${screen}.${scope}`)); });
    });
  }

  const colors=reqObj(t,'colors','colors');
  if(colors){
    REQUIRED_COLOR_KEYS.forEach(k=>color(colors,k,`colors.${k}`));
    OPTIONAL_COLOR_KEYS.forEach(k=>optColor(colors,k,`colors.${k}`));
  }

  const semantic=reqObj(t,'semantic','semantic');
  if(semantic){
    REQUIRED_SEMANTIC_KEYS.forEach(k=>color(semantic,k,`semantic.${k}`));
    optColor(semantic,'statusError','semantic.statusError');
  }

  const book=reqObj(t,'book','book');
  if(book){
    BOOK_COLOR_KEYS.forEach(k=>color(book,k,`book.${k}`));
    if(!('placeholderPalette' in book)) e.push('book.placeholderPalette is required');
    else if(!Array.isArray(book.placeholderPalette)) e.push('book.placeholderPalette must be an array');
    else {
      if(book.placeholderPalette.length<1||book.placeholderPalette.length>16) e.push('book.placeholderPalette must contain 1 to 16 colors');
      book.placeholderPalette.forEach((c,i)=>colorVal(c,`book.placeholderPalette[${i}]`));
    }
  }

  const borders=reqObj(t,'borders','borders');
  if(borders){
    reqBorder(borders,'cardBorder','borders.cardBorder');
    reqBorder(borders,'chipBorder','borders.chipBorder');
    reqBorder(borders,'focusBorder','borders.focusBorder');
    radius(borders,'cardRadius','borders.cardRadius');
    radius(borders,'chipRadius','borders.chipRadius');
    color(borders,'chipBackground','borders.chipBackground');
    if('navBorder' in borders&&borders.navBorder!==null){
      if(!isObj(borders.navBorder)) e.push('borders.navBorder must be an object when provided');
      else borderObj(borders.navBorder,'borders.navBorder');
    }
    if(!('focusGlow' in borders)) e.push('borders.focusGlow is required');
    else shadowArray(borders.focusGlow,'borders.focusGlow',true);
  }

  if('textGlow' in t) shadowArray(t.textGlow,'textGlow',false);
  if('navColorCycle' in t){
    if(!Array.isArray(t.navColorCycle)) e.push('navColorCycle must be an array when provided');
    else {
      if(t.navColorCycle.length>16) e.push('navColorCycle must contain at most 16 colors');
      t.navColorCycle.forEach((c,i)=>colorVal(c,`navColorCycle[${i}]`));
    }
  }
  return e;
}

// Gives the same errors as parseScreenLayout() in screen_layout.dart.
function treeErrors(tree,blocks,where){
  const e=[], seen=new Set();
  let nodes=0;
  const isObj=v=>v!==null&&typeof v==='object'&&!Array.isArray(v);
  const whole=(n,k,min,max,at)=>{ if(k in n&&!(Number.isInteger(n[k])&&n[k]>=min&&n[k]<=max)) e.push(`${at}.${k} must be a whole number from ${min} to ${max}`); };
  const share=(n,k,min,max,at)=>{ if(k in n&&!(isNum(n[k])&&n[k]>=min&&n[k]<=max)) e.push(`${at}.${k} must be a number from ${min} to ${max}`); };
  // True, with the error noted, when v isn't in list.
  const notOneOf=(v,list,what)=>!list.includes(v)&&e.push(`${what} must be one of ${list.join(', ')}`)>0;
  const hasFocusable=n=>n.block?blocks.focusable.includes(n.block):n.children.some(hasFocusable);
  const options=blocks.options||{};
  const optionKeys=[...new Set(Object.values(options).flatMap(Object.keys))];
  const read=(raw,at,depth,inRail)=>{
    if(++nodes>TREE_LIMITS.nodes){ if(nodes===TREE_LIMITS.nodes+1) e.push(`${where} has more than ${TREE_LIMITS.nodes} nodes`); return null; }
    if(depth>TREE_LIMITS.depth){ e.push(`${at} is nested deeper than ${TREE_LIMITS.depth} levels`); return null; }
    const n=typeof raw==='string'?{block:raw}:raw;
    if(!isObj(n)){ e.push(`${at} must be a block id or an object`); return null; }
    whole(n,'flex',1,12,at);
    if('align' in n) notOneOf(n.align,TREE_ALIGNS,`${at}.align`);
    if('block' in n){
      if('type' in n){ e.push(`${at} has both a block and a type`); return null; }
      if(typeof n.block!=='string'||!blocks.ids.includes(n.block)){ e.push(`${at}.block "${n.block}" is not a block this screen has`); return null; }
      if(seen.has(n.block)){ e.push(`${at}.block "${n.block}" is placed more than once`); return null; }
      seen.add(n.block);
      const own=options[n.block]||{};
      optionKeys.forEach(k=>{
        if(!(k in n)) return;
        if(!own[k]) e.push(`${at}.${k} only applies to ${Object.keys(options).filter(id=>k in options[id]).join(', ')}`);
        else notOneOf(n[k],own[k],`${at}.${k}`);
      });
      return {block:n.block};
    }
    if(notOneOf(n.type,TREE_CONTAINERS,`${at}.type`)) return null;
    if(n.type==='rail'&&inRail){ e.push(`${at} is a rail inside a rail`); return null; }
    TREE_ONLY.forEach(([k,owner])=>{ if(k in n&&n.type!==owner) e.push(`${at}.${k} only applies to a ${owner}`); });
    if('gap' in n) notOneOf(n.gap,TREE_GAPS,`${at}.gap`);
    if(n.type==='grid') whole(n,'columns',2,6,at);
    if(n.type==='rail') share(n,'itemWidth',0.15,1,at);
    if(n.type==='overlay') share(n,'height',0.2,1,at);
    if('surface' in n) notOneOf(n.surface,TREE_SURFACES,`${at}.surface`);
    if(!Array.isArray(n.children)||!n.children.length){ e.push(`${at}.children must be a list with at least one node`); return null; }
    if(n.children.length>TREE_LIMITS.children){ e.push(`${at}.children has more than ${TREE_LIMITS.children} nodes`); return null; }
    const children=n.children.map((c,i)=>read(c,`${at}.children[${i}]`,depth+1,inRail||n.type==='rail')).filter(Boolean);
    if(n.type==='overlay'&&children.filter(hasFocusable).length>1) e.push(`${at} holds more than one part that takes focus`);
    return {type:n.type,children};
  };
  const root=read(tree,where,1,false);
  const top=blocks.root||'column';
  if(root&&root.block) e.push(`${where} must be a ${top}`);
  else if(root&&root.type!==top) e.push(`${where}.type must be ${top} at the top of a tree`);
  blocks.required.forEach(id=>{ if(!seen.has(id)) e.push(`${where} has no "${id}" block`); });
  return e;
}

function fileErrors(json){
  const bytes=new TextEncoder().encode(json).length;
  return bytes>MAX_THEME_BYTES?[`The file is ${bytes} bytes, over the 256 KiB limit.`]:[];
}

// Mirrors checkWarnings() in validate-themes.mjs. Each warning names the field it sits next to,
// and contrast warnings also carry the fill, the ratio and the minimum for the guided steps.
function themeWarnings(t){
  const w=[];
  const c=(t&&t.colors)||{};
  const rgba=h=>{ const s=argb(h); const n=i=>parseInt(s.slice(i,i+2),16)/255; return [n(2),n(4),n(6),n(0)]; };
  const composite=(fg,bg)=>[0,1,2].map(i=>fg[i]*fg[3]+bg[i]*(1-fg[3])).concat(1);
  const lum=([r,g,b])=>{ const lin=v=>v<=0.04045?v/12.92:Math.pow((v+0.055)/1.055,2.4); return 0.2126*lin(r)+0.7152*lin(g)+0.0722*lin(b); };
  const ratio=(a,b)=>{ const [hi,lo]=[lum(a),lum(b)].sort((x,y)=>y-x); return (hi+0.05)/(lo+0.05); };
  if(HEX_RE.test(c.background||'')){
    const bg=composite(rgba(c.background),[0,0,0,1]);
    CONTRAST_PAIRS.forEach(([fgPath,fillPath,min])=>{
      const fg=rpath(fgPath,t), fill=rpath(fillPath,t);
      if(!HEX_RE.test(fg||'')||!HEX_RE.test(fill||'')) return;
      const under=composite(rgba(fill),bg);
      const r=ratio(composite(rgba(fg),under),under);
      if(r<min) w.push({path:fgPath,fill:fillPath,ratio:r,min,msg:`${fgPath} on ${fillPath} has a contrast of ${r.toFixed(2)}:1, below ${min}:1.`});
    });
    if(lum(bg)>0.5) w.push({path:'colors.background',light:true,msg:"Light backgrounds aren't supported yet. Parts of the apps would draw white text on them."});
  }
  ['fontFamily','bodyFontFamily'].forEach(k=>{
    if(t&&k in t&&!FONT_NAMES.includes(t[k])) w.push({path:k,msg:`${k} should be one of ${FONT_NAMES.join(', ')}. Apps use their default font for any other name.`});
  });
  return w;
}

function exportIssues(json=JSON.stringify(buildExport(),null,2)){
  return [...validateTheme(JSON.parse(json)),...fileErrors(json)];
}

function runValidation(){
  const json=JSON.stringify(buildExport(),null,2);
  const issues=exportIssues(json);
  setIssues(issues);
  renderWarnings();
  if(issues.length){
    setStatus('Validation failed','err');
    return null;
  }
  setStatus('Validation passed','ok');
  return json;
}

function rpath(path,root=ST){
  try{ return path.split('.').reduce((o,k)=>o==null?undefined:o[k], root); }
  catch(e){ return undefined; }
}
// Removes a key, then any parent object it leaves empty, so "not set" never exports as {}.
function dpath(path){
  const parts=path.split('.'), chain=[ST];
  for(let i=0;i<parts.length-1;i++){
    const o=chain[i][parts[i]];
    if(!o||typeof o!=='object') return;
    chain.push(o);
  }
  delete chain[chain.length-1][parts[parts.length-1]];
  for(let i=chain.length-1;i>0&&!Object.keys(chain[i]).length;i--) delete chain[i-1][parts[i-1]];
}
function spath(path,val){
  const parts=path.split('.');
  let o=ST;
  for(let i=0;i<parts.length-1;i++){
    const k=parts[i], nk=parts[i+1];
    if(o[k]==null||typeof o[k]!=='object') o[k]=/^\d+$/.test(nk)?[]:{};
    o=o[k];
  }
  o[parts[parts.length-1]]=val;
}

const TOKEN_META = {
  'colors.background': {label:'App Background', hint:'Main app canvas/background'},
  'colors.onBackground': {label:'Text on App Background', hint:'Primary text/icons over background'},
  'colors.surface': {label:'Card/Panel Surface', hint:'Cards, rails, and panel fills'},
  'colors.onSurface': {label:'Text on Surface', hint:'Text/icons shown on cards and panels'},
  'colors.surfaceVariant': {label:'Alternate Surface', hint:'Secondary panel/surface shade'},
  'colors.scrim': {label:'Overlay Scrim', hint:'Dim overlay for backdrops/modals'},
  'colors.accent': {label:'Accent Color', hint:'Primary highlight/action color'},
  'colors.onAccent': {label:'Text on Accent', hint:'Text/icons rendered on accent fills'},
  'colors.buttonNormal': {label:'Button Fill (Normal)', hint:'Default button background'},
  'colors.buttonFocused': {label:'Button Fill (Focused)', hint:'Focused state fill color'},
  'colors.buttonDisabled': {label:'Button Fill (Disabled)', hint:'Disabled state fill color'},
  'colors.buttonActive': {label:'Button Fill (Pressed)', hint:'Pressed/active state fill color'},
  'colors.onButtonNormal': {label:'Button Text (Normal)', hint:'Text/icons on normal buttons'},
  'colors.onButtonFocused': {label:'Button Text (Focused)', hint:'Text/icons on focused buttons'},
  'colors.onButtonDisabled': {label:'Button Text (Disabled)', hint:'Text/icons on disabled buttons'},
  'colors.inputBackground': {label:'Input Fill (Normal)', hint:'Default text field/input fill'},
  'colors.inputFocused': {label:'Input Fill (Focused)', hint:'Focused input fill color'},
  'colors.inputBorder': {label:'Input Border (Normal)', hint:'Default input border color'},
  'colors.inputBorderFocused': {label:'Input Border (Focused)', hint:'Focused input border color'},
  'colors.rangeTrack': {label:'Slider Background Track', hint:'The unfilled part of sliders and range controls'},
  'colors.rangeProgress': {label:'Slider Filled Progress', hint:'The filled/played part of sliders and range controls'},
  'colors.rangeThumb': {label:'Slider Handle (Knob)', hint:'The draggable knob users move on sliders'},
  'colors.seekbarBuffered': {label:'Seekbar Buffered Segment', hint:'Preloaded media portion shown ahead of playback position'},
  'colors.badgeBackground': {label:'Badge Fill', hint:'Generic badge background'},
  'colors.onBadge': {label:'Badge Text', hint:'Text/icons shown on badges'},
  'colors.badgeUnplayed': {label:'Unplayed Indicator', hint:'Unplayed dot/marker color'},
  'colors.badgeWatched': {label:'Watched Indicator', hint:'Watched/check badge color'},
  'colors.recordingActive': {label:'Recording (Live)', hint:'Live recording indicator color'},
  'colors.recordingScheduled': {label:'Recording (Scheduled)', hint:'Scheduled recording indicator color'},
  'semantic.statusAvailable': {label:'Status: Available', hint:'Available state semantic color'},
  'semantic.statusRequested': {label:'Status: Requested', hint:'Requested state semantic color'},
  'semantic.statusPending': {label:'Status: Pending', hint:'Pending state semantic color'},
  'semantic.statusDownloading': {label:'Status: Downloading', hint:'Downloading state semantic color'},
  'semantic.mediaTypeBadgeMovie': {label:'Media Badge: Movie', hint:'Movie media-type badge color'},
  'semantic.mediaTypeBadgeShow': {label:'Media Badge: Show', hint:'Series/show media-type badge color'},
  'book.background': {label:'Book View Background', hint:'Bookshelf/background tone'},
  'book.accent': {label:'Book Accent', hint:'Accent color in book surfaces'},
  'book.mutedText': {label:'Book Secondary Text', hint:'Lower-emphasis text in book UI'},
  'book.primaryText': {label:'Book Primary Text', hint:'Primary text in book UI'},
  'book.sectionTitle': {label:'Book Section Title', hint:'Section heading text color'},
  'book.divider': {label:'Book Divider', hint:'Section divider line color'},
  'book.placeholder': {label:'Placeholder Cover Fill', hint:'Fallback cover background color'},
  'book.shadow': {label:'Book Shadow Tint', hint:'Tint used for book card shadow'},
  'book.gradientTop': {label:'Book Gradient (Top)', hint:'Top gradient stop color'},
  'book.gradientBottom': {label:'Book Gradient (Bottom)', hint:'Bottom gradient stop color'},
  'book.inactiveChip': {label:'Inactive Chip', hint:'Unselected chip background in book UI'},
  'borders.cardBorder.color': {label:'Card Border Color', hint:'Border color around cards'},
  'borders.cardBorder.width': {label:'Card Border Thickness', hint:'How thick card outlines appear (px)'},
  'borders.chipBorder.color': {label:'Chip Border Color', hint:'Border color around chips'},
  'borders.chipBorder.width': {label:'Chip Border Thickness', hint:'How thick chip outlines appear (px)'},
  'borders.focusBorder.color': {label:'Focus Outline Color', hint:'Primary focus ring/outline color'},
  'borders.focusBorder.width': {label:'Focus Outline Thickness', hint:'How thick focused outlines appear (px)'},
  'borders.cardRadius': {label:'Card Corner Roundness', hint:'Overall roundness for card corners (px)'},
  'borders.cardRadius.topLeft': {label:'Card Corner: Top Left', hint:'Top-left corner roundness (px)'},
  'borders.cardRadius.topRight': {label:'Card Corner: Top Right', hint:'Top-right corner roundness (px)'},
  'borders.cardRadius.bottomLeft': {label:'Card Corner: Bottom Left', hint:'Bottom-left corner roundness (px)'},
  'borders.cardRadius.bottomRight': {label:'Card Corner: Bottom Right', hint:'Bottom-right corner roundness (px)'},
  'borders.chipRadius': {label:'Chip Corner Roundness', hint:'Overall roundness for chip corners (px)'},
  'borders.chipRadius.topLeft': {label:'Chip Corner: Top Left', hint:'Top-left corner roundness (px)'},
  'borders.chipRadius.topRight': {label:'Chip Corner: Top Right', hint:'Top-right corner roundness (px)'},
  'borders.chipRadius.bottomLeft': {label:'Chip Corner: Bottom Left', hint:'Bottom-left corner roundness (px)'},
  'borders.chipRadius.bottomRight': {label:'Chip Corner: Bottom Right', hint:'Bottom-right corner roundness (px)'},
  'borders.chipBackground': {label:'Chip Background', hint:'Default chip fill color'},
  'borders.navBorder.color': {label:'Navbar Border Color', hint:'Optional nav edge/border color'},
  'borders.navBorder.width': {label:'Navbar Border Thickness', hint:'How thick the optional nav edge appears (px)'},
  'borders.focusGlow.color': {label:'Focus Glow Color', hint:'Glow tint for focused elements'},
  'borders.focusGlow.blurRadius': {label:'Focus Glow Softness (Blur)', hint:'How soft or diffused the focus glow looks (px)'},
  'borders.focusGlow.spreadRadius': {label:'Focus Glow Size (Spread)', hint:'How far the focus glow expands outward (px)'},
  'borders.focusGlow.offsetX': {label:'Focus Glow Horizontal Shift', hint:'Move focus glow left/right relative to the element (px)'},
  'borders.focusGlow.offsetY': {label:'Focus Glow Vertical Shift', hint:'Move focus glow up/down relative to the element (px)'},
  'textGlow.color': {label:'Text Glow Color', hint:'Glow tint around text'},
  'textGlow.blurRadius': {label:'Text Glow Softness (Blur)', hint:'How soft the glow around text appears (px)'},
  'textGlow.offsetX': {label:'Text Glow Horizontal Shift', hint:'Move text glow left/right relative to text (px)'},
  'textGlow.offsetY': {label:'Text Glow Vertical Shift', hint:'Move text glow up/down relative to text (px)'},
  'navColorCycle': {label:'Navbar Gradient Color Slot', hint:'One color stop used in the navbar gradient cycle'},
  'book.placeholderPalette': {label:'Placeholder Palette Color Slot', hint:'Fallback cover color used when book art is missing'},
  'colors.accentSecondary': {label:'Secondary Accent', hint:'Second highlight color. Unset means it follows the accent color'},
  'colors.card': {label:'Card Fill', hint:'Card background fill. Unset means the apps use their own'},
  'colors.error': {label:'Error Color', hint:'Error text and icons. Unset means the apps use their own'},
  'semantic.statusError': {label:'Status: Error', hint:'Failed state semantic color. Unset means the apps use their own'},
  'fontFamily': {label:'Font', hint:'Titles, and all text while Body Font isn\'t set'},
  'bodyFontFamily': {label:'Body Font', hint:'Body text. Not set means it follows Font'},
  'accentTitles': {label:'Accent Titles', hint:'Screen titles and row headings use the accent color, and metadata lines under titles use the secondary accent'},
  'edgeGlow': {label:'Edge Glow', hint:'Nav bars, rails, panels and the focused card get a 1 px accent edge with a soft glow'},
  'outlinePanels': {label:'Outline Panels', hint:'Info panels use a 1 px accent outline instead of a light tint fill'},
  'isGlass': {label:'Glass Look', hint:'Keeps the glass look'},
  'isPixel': {label:'Pixel Look', hint:'Square corners and pixel bevels'},
  'navSurface': {label:'Nav Surface', hint:'How the top bar, sidebar and bottom bar are filled. Not set means solid, or transparent for a version 1 theme with transparentNavbarSurface'},
  'card.focusScale': {label:'Card Focus Scale', hint:'How much a focused card grows, from 1.00 to 1.15'},
  'card.focusEffect': {label:'Card Focus Effect', hint:'Ring draws the focus border. Glow also draws the focus glow around the card'},
};

function tokenMeta(path, fallbackLabel){
  const key = String(path || '');
  const base = key.replace(/\.\d+(?=\.|$)/g, '');
  const mapped = TOKEN_META[key] || TOKEN_META[base] || null;
  const label = mapped && mapped.label ? mapped.label : fallbackLabel;
  const hint = mapped && mapped.hint ? mapped.hint : '';
  const keyLabel = key;
  return {label, hint, keyLabel};
}

function clabel(meta){
  const title=[meta.hint,'JSON key: '+meta.keyLabel].filter(Boolean).join('\n');
  return `<span class="clabel" title="${esc(title)}"><span class="clabel-main">${meta.label}</span><span class="clabel-sub">${meta.keyLabel}</span></span>`;
}
function optChk(path,label){
  return `<input type="checkbox" class="optchk" data-opath="${path}" onchange="onOptToggle(this)" title="Set ${esc(label)}" aria-label="Set ${esc(label)}">`;
}
function mkCrow(label,path,optional){
  const id='c_'+path.replace(/\./g,'_');
  const meta=tokenMeta(path,label);
  const opacityLabel='Opacity for '+meta.label;
  return `
    <div class="crow" data-cpath="${path}">
      ${optional?optChk(path,meta.label):''}
      ${clabel(meta)}
      <div class="swatch" id="sw_${id}" onclick="openPick('${id}','${path}')">
        <div class="swatch-inner" id="swi_${id}"></div>
      </div>
      <input class="hexin" id="hex_${id}" type="text" maxlength="9" placeholder="#AARRGGBB"
        oninput="onHex('${id}','${path}')" onblur="syncC('${id}',rpath('${path}'))">
      <input class="alphasl" id="asl_${id}" type="range" min="0" max="255"
        aria-label="${opacityLabel}" title="${opacityLabel}"
        oninput="onAsl('${id}','${path}')">
      <span class="alphalbl" id="albl_${id}">100%</span>
      <input type="color" class="cpick-hidden" id="cpk_${id}" oninput="onPick('${id}','${path}')">
    </div>`;
}
function mkNrow(label,path,min,max,step,optional){
  const id='n_'+path.replace(/\./g,'_');
  const meta=tokenMeta(path,label);
  return `
    <div class="nrow">
      ${optional?optChk(path,meta.label):''}
      ${clabel(meta)}
      <input class="ninput" id="${id}" data-npath="${path}" type="number"
        min="${min}" max="${max}" step="${step||1}" oninput="onN(this)">
    </div>`;
}
function mkSrow(label,path,opts,notSet){
  const meta=tokenMeta(path,label);
  const options=opts.map(([v,l])=>`<option value="${esc(JSON.stringify(v))}">${esc(l)}</option>`).join('');
  return `
    <div class="trow" data-wpath="${path}">
      ${clabel(meta)}
      <select data-spath="${path}" aria-label="${esc(meta.label)}" onchange="onSel(this)"><option value="">${esc(notSet||'Not set')}</option>${options}</select>
    </div>`;
}
function mkTrow(label,path){
  const meta=tokenMeta(path,label);
  return `
    <div class="trow" data-wpath="${path}">
      ${clabel(meta)}
      <input type="checkbox" data-bpath="${path}" aria-label="${esc(meta.label)}" onchange="onBool(this)">
    </div>`;
}
const rnote=t=>`<div class="rnote">${t}</div>`;
function mkMetaRow(label,key,placeholder,max){
  return `
    <div class="trow" data-wpath="${key}">
      <label class="clabel" for="x_${key}"><span class="clabel-main">${label}</span><span class="clabel-sub">${key}</span></label>
      <input class="metain" id="x_${key}" data-meta="${key}" placeholder="${esc(placeholder)}"${max?` maxlength="${max}"`:''} oninput="onMeta(this)">
    </div>`;
}
function mkBsub(title,pref){
  return `<div class="bsub">
    <div class="bsubt">${title}</div>
    ${mkCrow('Color',pref+'.color')}
    ${mkNrow('Width (px)',pref+'.width',0,16,.5)}
  </div>`;
}

const RADIUS_KEYS=['topLeft','topRight','bottomLeft','bottomRight'];
function radiusDefault(key){ return key==='chipRadius'?999:8; }
function isNum(v){ return typeof v==='number'&&Number.isFinite(v); }
function radiusModeOf(v){
  if(v&&typeof v==='object'&&!Array.isArray(v)) return 'corners';
  return 'uniform';
}
function toRadiusCorners(v,fallback){
  const base=isNum(v)?v:fallback;
  if(v&&typeof v==='object'&&!Array.isArray(v)){
    return {
      topLeft:isNum(v.topLeft)?v.topLeft:base,
      topRight:isNum(v.topRight)?v.topRight:base,
      bottomLeft:isNum(v.bottomLeft)?v.bottomLeft:base,
      bottomRight:isNum(v.bottomRight)?v.bottomRight:base,
    };
  }
  return {
    topLeft:base,
    topRight:base,
    bottomLeft:base,
    bottomRight:base,
  };
}
function toRadiusUniform(v,fallback){
  if(isNum(v)) return v;
  if(v&&typeof v==='object'&&!Array.isArray(v)){
    const picks=RADIUS_KEYS.map((k)=>v[k]).filter(isNum);
    return picks.length?picks[0]:fallback;
  }
  return fallback;
}

const SECTIONS=[
  {id:'meta', title:'Theme details', open:true, custom:'meta'},
  {id:'bg',   title:'Background & Surface',open:true, tokens:[
    ['background','colors.background'],['onBackground','colors.onBackground'],
    ['surface','colors.surface'],['onSurface','colors.onSurface'],
    ['surfaceVariant','colors.surfaceVariant'],['scrim','colors.scrim'],
  ], opt:[['card','colors.card']]},
  {id:'acc',  title:'Accent', open:true, tokens:[
    ['accent','colors.accent'],['onAccent','colors.onAccent'],
  ], opt:[['accentSecondary','colors.accentSecondary']]},
  {id:'look', title:'Look & Fonts', open:true, custom:'look'},
  {id:'btn',  title:'Buttons', open:false, tokens:[
    ['buttonNormal','colors.buttonNormal'],['buttonFocused','colors.buttonFocused'],
    ['buttonDisabled','colors.buttonDisabled'],['buttonActive','colors.buttonActive'],
    ['onButtonNormal','colors.onButtonNormal'],['onButtonFocused','colors.onButtonFocused'],
    ['onButtonDisabled','colors.onButtonDisabled'],
  ]},
  {id:'inp',  title:'Input Fields', open:false, tokens:[
    ['inputBackground','colors.inputBackground'],['inputFocused','colors.inputFocused'],
    ['inputBorder','colors.inputBorder'],['inputBorderFocused','colors.inputBorderFocused'],
  ]},
  {id:'rng',  title:'Range & Seekbar', open:false, tokens:[
    ['rangeTrack','colors.rangeTrack'],['rangeProgress','colors.rangeProgress'],
    ['rangeThumb','colors.rangeThumb'],['seekbarBuffered','colors.seekbarBuffered'],
  ]},
  {id:'bdg',  title:'Badges', open:false, tokens:[
    ['badgeBackground','colors.badgeBackground'],['onBadge','colors.onBadge'],
    ['badgeUnplayed','colors.badgeUnplayed'],['badgeWatched','colors.badgeWatched'],
  ]},
  {id:'rec',  title:'Recording', open:false, tokens:[
    ['recordingActive','colors.recordingActive'],['recordingScheduled','colors.recordingScheduled'],
  ]},
  {id:'sem',  title:'Semantic / Status', open:false, tokens:[
    ['statusAvailable','semantic.statusAvailable'],['statusRequested','semantic.statusRequested'],
    ['statusPending','semantic.statusPending'],['statusDownloading','semantic.statusDownloading'],
    ['mediaTypeBadgeMovie','semantic.mediaTypeBadgeMovie'],['mediaTypeBadgeShow','semantic.mediaTypeBadgeShow'],
  ], opt:[['statusError','semantic.statusError'],['error','colors.error']]},
  {id:'book', title:'Book Tokens', open:false, custom:'book'},
  {id:'brd',  title:'Borders & Radius', open:false, custom:'brd'},
  {id:'glow', title:'Focus Glow', open:false, custom:'glow'},
  {id:'adv',  title:'Advanced (Text Glow · Nav Cycle)', open:false, custom:'adv'},
  {id:'lay',  title:'Layout Picks', open:false, custom:'layout'},
];

function buildEditor(){
  const el=document.getElementById('escroll');
  el.innerHTML=SECTIONS.map(sec=>{
    let body='';
    if(sec.tokens){
      body=sec.tokens.map(([lb,p])=>mkCrow(lb,p)).join('')+(sec.opt||[]).map(([lb,p])=>mkCrow(lb,p,true)).join('');
    } else if(sec.custom==='meta'){
      body=`
        ${mkMetaRow('ID','id','my-theme',40)}
        ${mkMetaRow('Name','displayName','My Theme',60)}
        ${mkMetaRow('Description','description','Optional')}
        ${mkMetaRow('Author','author','Optional',80)}
        ${rnote('Export limits: blur 0 to 64, spread -32 to 32, glow offsets -500 to 500, border width 0 to 16, corner radius 0 to 9999, text glow spread 0, at least 1 placeholder color, and 256 KiB per file. Ids are lowercase, and the built-in ids are reserved.')}`;
    } else if(sec.custom==='look'){
      body=`
        ${mkSrow('Font','fontFamily',FONTS,'Default')}
        ${mkSrow('Body Font','bodyFontFamily',FONTS,'Same as Font')}
        ${rnote('Roku uses its system font for Roboto and Rajdhani. Press Start 2P is drawn at 0.6 scale.')}
        ${mkTrow('Accent Titles','accentTitles')}
        ${mkTrow('Edge Glow','edgeGlow')}
        ${mkTrow('Outline Panels','outlinePanels')}
        ${mkTrow('Glass Look','isGlass')}
        ${rnote('Roku draws glass as a sheen, with no blur.')}
        ${mkTrow('Pixel Look','isPixel')}
        ${mkSrow('Nav Surface','navSurface',NAV_SURFACES.map(v=>[v,humanize(v)]))}
        ${rnote('Glass blurs where the platform can.')}`;
    } else if(sec.custom==='layout'){
      body=`
        <div class="trow">
          <label for="layoutScope">Scope</label>
          <select id="layoutScope" onchange="onLayoutScope(this.value)">${LAYOUT_SCOPES.map(s=>`<option value="${s}">${s}</option>`).join('')}</select>
        </div>
        ${rnote('A device applies global first, then its own scope. Layout picks change looks only, and apply only when a user picks the theme and says yes.')}
        <div id="layoutBody"></div>`;
    } else if(sec.custom==='brd'){
      body=`
        ${mkBsub('Card Border','borders.cardBorder')}
        ${mkBsub('Chip Border','borders.chipBorder')}
        ${mkBsub('Focus Border','borders.focusBorder')}
        <div class="bsub">
          <div class="bsubt">Card Radius</div>
          <div class="trow">
            <label for="radMode_cardRadius">Mode</label>
            <select id="radMode_cardRadius" onchange="onRadiusMode('cardRadius', this.value)">
              <option value="uniform">Uniform</option>
              <option value="corners">Per Corner</option>
            </select>
          </div>
          <div id="radBody_cardRadius"></div>
        </div>
        <div class="bsub">
          <div class="bsubt">Chip Radius</div>
          <div class="trow">
            <label for="radMode_chipRadius">Mode</label>
            <select id="radMode_chipRadius" onchange="onRadiusMode('chipRadius', this.value)">
              <option value="uniform">Uniform</option>
              <option value="corners">Per Corner</option>
            </select>
          </div>
          <div id="radBody_chipRadius"></div>
        </div>
        ${mkCrow('Chip Background','borders.chipBackground')}
        <div class="bsub" style="margin-top:4px">
          <div class="bsubt" style="display:flex;justify-content:space-between">Nav Border (optional)
            <input type="checkbox" id="navBEn" onchange="onNavBdr()">
          </div>
          <div id="navBFields" style="display:none;flex-direction:column;gap:3px">
            ${mkCrow('Nav Border Color','borders.navBorder.color')}
            ${mkNrow('Nav Border Width','borders.navBorder.width',0,16,.5)}
          </div>
        </div>
        <div class="bsub" style="margin-top:4px">
          <div class="bsubt">Card Focus</div>
          ${mkNrow('Focus Scale','card.focusScale',1,1.15,.01,true)}
          ${rnote('Applies only while the user\'s card focus expansion setting is on.')}
          ${mkSrow('Focus Effect','card.focusEffect',FOCUS_EFFECTS.map(v=>[v,humanize(v)]),'Not set (ring)')}
        </div>`;
    } else if(sec.custom==='book'){
      body=`
        ${mkCrow('Background','book.background')}
        ${mkCrow('Accent','book.accent')}
        ${mkCrow('Muted Text','book.mutedText')}
        ${mkCrow('Primary Text','book.primaryText')}
        ${mkCrow('Section Title','book.sectionTitle')}
        ${mkCrow('Divider','book.divider')}
        ${mkCrow('Placeholder','book.placeholder')}
        ${mkCrow('Shadow','book.shadow')}
        ${mkCrow('Gradient Top','book.gradientTop')}
        ${mkCrow('Gradient Bottom','book.gradientBottom')}
        ${mkCrow('Inactive Chip','book.inactiveChip')}
        <div id="bookPaletteBody"></div>`;
    } else if(sec.custom==='glow'){
      body='<div id="glowBody"></div>';
    } else if(sec.custom==='adv'){
      body='<div id="advBody"></div>';
    }
    return `<div class="sec${sec.open?' open':''}" id="sec-${sec.id}">
      <div class="sec-hd" onclick="toggleSec('sec-${sec.id}')"><span>${sec.title}</span><span class="ch">▼</span></div>
      <div class="sec-bd" id="bd-${sec.id}">${body}</div>
    </div>`;
  }).join('');
  rebuildSections();
}

function rebuildSections(){ rebuildRadiusEditors(); rebuildBook(); rebuildGlow(); rebuildAdv(); rebuildLayout(); }

function layoutPicks(scope){
  const l=ST.layout&&typeof ST.layout==='object'?ST.layout:{};
  return l[scope]&&typeof l[scope]==='object'?l[scope]:{};
}

// Layout keys and scopes the editor doesn't know stay in the theme as they are.
function layoutExtras(scope){
  const all=ST.layout&&typeof ST.layout==='object'?ST.layout:{};
  const keys=Object.keys(layoutPicks(scope)).filter(k=>!LAYOUT_KEYS[k]);
  const scopes=Object.keys(all).filter(s=>!LAYOUT_SCOPES.includes(s));
  return [keys.length?'Kept as is: '+esc(keys.join(', ')):'',scopes.length?'Other scopes kept as is: '+esc(scopes.join(', ')):''].filter(Boolean);
}

function rebuildLayout(){
  const el=document.getElementById('layoutBody');
  if(!el) return;
  el.innerHTML=Object.entries(LAYOUT_KEYS).map(([k,vals])=>
    mkSrow(humanize(k),`layout.${layoutScope}.${k}`,vals.map(v=>[v,typeof v==='boolean'?(v?'Yes':'No'):v]))
    +(LAYOUT_NOTES[k]?rnote(LAYOUT_NOTES[k]):'')).join('')
    +layoutExtras(layoutScope).map(rnote).join('')
    +screenPicker(layoutScope);
  syncScreenPickers();
}

function detailsTree(scope){
  const d=ST.screens&&ST.screens.details;
  return d&&typeof d==='object'?d[scope]:undefined;
}

// Other screens and scopes in screens stay as they are.
function setDetailsTree(scope,tree){
  if(tree!==undefined){
    if(!ST.screens||typeof ST.screens!=='object'||Array.isArray(ST.screens)) ST.screens={};
    if(!ST.screens.details||typeof ST.screens.details!=='object'||Array.isArray(ST.screens.details)) ST.screens.details={};
    ST.screens.details[scope]=tree;
    return;
  }
  if(detailsTree(scope)===undefined) return;
  delete ST.screens.details[scope];
  if(!Object.keys(ST.screens.details).length) delete ST.screens.details;
  if(!Object.keys(ST.screens).length) delete ST.screens;
}

function detailsPreset(tree){
  if(tree===undefined) return '';
  const j=JSON.stringify(tree);
  return Object.keys(DETAILS_PRESETS).find(k=>JSON.stringify(DETAILS_PRESETS[k].tree)===j)||'custom';
}

// The details page tree for one scope: a preset, or a tree typed as JSON.
function screenPicker(scope){
  return `<div class="screen-picker" data-screen-scope="${scope}">
    <label class="field"><span class="lbl">Details page layout</span>
      <select onchange="onDetailsPreset('${scope}',this.value)">
        <option value="">Leave it to the details style</option>
        ${Object.entries(DETAILS_PRESETS).map(([k,p])=>`<option value="${k}">${esc(p.label)}</option>`).join('')}
        <option value="custom">Custom tree</option>
      </select></label>
    <textarea class="tree-json" rows="8" spellcheck="false" aria-label="Details page layout tree as JSON" oninput="onDetailsJson('${scope}',this)"></textarea>
    <span class="muted" data-tree-msg></span>
    <span class="muted">Blocks: ${SCREEN_BLOCKS.details.ids.join(', ')}. Containers: ${TREE_CONTAINERS.join(', ')}. Content the tree leaves out is added at the end. It applies only when a user picks the theme and says yes.</span>
  </div>`;
}

function onDetailsPreset(scope,key){
  if(key==='custom'){
    if(detailsTree(scope)===undefined) setDetailsTree(scope,{type:'column',children:['actions']});
  } else setDetailsTree(scope,key?JSON.parse(JSON.stringify(DETAILS_PRESETS[key].tree)):undefined);
  refresh(); queuePersist();
}

function onDetailsJson(scope,el){
  const text=el.value.trim();
  if(!text) setDetailsTree(scope,undefined);
  else {
    let tree;
    try{ tree=JSON.parse(text); }catch(err){
      el.parentElement.querySelector('[data-tree-msg]').textContent='Not valid JSON yet: '+err.message;
      return;
    }
    setDetailsTree(scope,tree);
  }
  refresh(); queuePersist();
}

// Shows each picker's tree in place, so a box being typed in keeps its cursor.
function syncScreenPickers(){
  document.querySelectorAll('[data-screen-scope]').forEach(box=>{
    const scope=box.dataset.screenScope, tree=detailsTree(scope);
    const sel=box.querySelector('select'), area=box.querySelector('textarea');
    if(document.activeElement!==sel) sel.value=detailsPreset(tree);
    if(document.activeElement!==area) area.value=tree===undefined?'':JSON.stringify(tree,null,2);
    const errs=tree===undefined?[]:treeErrors(tree,SCREEN_BLOCKS.details,`screens.details.${scope}`);
    box.querySelector('[data-tree-msg]').textContent=errs.length
      ?errs[0]+(errs.length>1?` (and ${errs.length-1} more)`:'')
      :tree===undefined?'':'The tree is valid.';
  });
}

function onLayoutScope(scope){
  layoutScope=scope;
  rebuildLayout();
  populateAll();
}

function layoutLabels(){
  const sel=document.getElementById('layoutScope');
  if(!sel) return;
  [...sel.options].forEach(o=>{
    const n=Object.keys(layoutPicks(o.value)).length;
    o.textContent=o.value+(n?` (${n} set)`:'');
  });
  sel.value=layoutScope;
}

function rebuildRadiusEditors(){
  ['cardRadius','chipRadius'].forEach((key)=>{
    const modeEl=document.getElementById('radMode_'+key);
    const bodyEl=document.getElementById('radBody_'+key);
    if(!modeEl||!bodyEl) return;
    const mode=radiusModeOf(ST.borders[key]);
    modeEl.value=mode;
    if(mode==='corners'){
      ST.borders[key]=toRadiusCorners(ST.borders[key],radiusDefault(key));
      bodyEl.innerHTML=`
        ${mkNrow('Top Left','borders.'+key+'.topLeft',0,9999,1)}
        ${mkNrow('Top Right','borders.'+key+'.topRight',0,9999,1)}
        ${mkNrow('Bottom Left','borders.'+key+'.bottomLeft',0,9999,1)}
        ${mkNrow('Bottom Right','borders.'+key+'.bottomRight',0,9999,1)}`;
    } else {
      ST.borders[key]=toRadiusUniform(ST.borders[key],radiusDefault(key));
      bodyEl.innerHTML=mkNrow('Radius (px)','borders.'+key,0,9999,1);
    }
  });
}

function onRadiusMode(key,mode){
  if(mode==='corners'){
    ST.borders[key]=toRadiusCorners(ST.borders[key],radiusDefault(key));
  } else {
    ST.borders[key]=toRadiusUniform(ST.borders[key],radiusDefault(key));
  }
  rebuildRadiusEditors();
  populateAll();
  refresh();
  queuePersist();
}

function rebuildBook(){
  const palette=Array.isArray(ST.book?.placeholderPalette)?ST.book.placeholderPalette:[];
  let html='<div class="bsub"><div class="bsubt">Placeholder Palette</div>';
  html+=palette.map((_,i)=>`
    <div class="shadow-entry">
      <div class="shadow-hd"><span>Color ${i+1}</span><button class="rmbtn" onclick="rmBookPalette(${i})">✕</button></div>
      ${mkCrow('Value','book.placeholderPalette.'+i)}
    </div>`).join('');
  if(palette.length<16) html+=`<button class="addbtn" onclick="addBookPalette()">+ Add Color</button>`;
  html+='</div>';
  const el=document.getElementById('bookPaletteBody');
  if(el) el.innerHTML=html;
}

function addBookPalette(){
  if(!ST.book) ST.book=cloneBookDefaults();
  if(!Array.isArray(ST.book.placeholderPalette)) ST.book.placeholderPalette=[];
  if(ST.book.placeholderPalette.length>=16) return;
  ST.book.placeholderPalette.push('#FF1A5C9A');
  rebuildBook(); populateAll(); refresh(); queuePersist();
}

function rmBookPalette(i){
  if(!Array.isArray(ST.book?.placeholderPalette)) return;
  if(ST.book.placeholderPalette.length<=1){
    setStatus('Palette needs at least one color','warn');
    return;
  }
  ST.book.placeholderPalette.splice(i,1);
  rebuildBook(); populateAll(); refresh(); queuePersist();
}

function rebuildGlow(){
  const shadows=ST.borders.focusGlow||[];
  let html=shadows.map((sh,i)=>`
    <div class="shadow-entry">
      <div class="shadow-hd"><span>Shadow ${i+1}</span><button class="rmbtn" onclick="rmGlow(${i})">✕</button></div>
      ${mkCrow('Color','borders.focusGlow.'+i+'.color')}
      ${mkNrow('Blur','borders.focusGlow.'+i+'.blurRadius',0,64,1)}
      ${mkNrow('Spread','borders.focusGlow.'+i+'.spreadRadius',-32,32,.5)}
      ${mkNrow('Offset X','borders.focusGlow.'+i+'.offsetX',-50,50,1)}
      ${mkNrow('Offset Y','borders.focusGlow.'+i+'.offsetY',-50,50,1)}
    </div>`).join('');
  if(shadows.length<8) html+=`<button class="addbtn" onclick="addGlow()">+ Add Shadow</button>`;
  const el=document.getElementById('glowBody');
  if(el) el.innerHTML=html;
}

function rebuildAdv(){
  const cyc=ST.navColorCycle||[], tg=ST.textGlow||[];
  let html=`<div class="bsubt">Nav Color Cycle</div>`;
  cyc.forEach((c,i)=>{ html+=mkCrow('Slot '+(i+1),'navColorCycle.'+i)+
    `<button class="rmbtn" onclick="rmCyc(${i})" style="border:1px solid #ef4444;border-radius:4px;padding:1px 5px;font-size:10px;margin:1px 0">✕ Remove</button>`; });
  if(cyc.length<16) html+=`<button class="addbtn" onclick="addCyc()">+ Add Color</button>`;
  html+=`<div class="bsubt" style="margin-top:10px">Text Glow</div>`;
  html+=rnote('Text glow spread is fixed to 0 for cross-platform consistency.');
  tg.forEach((g,i)=>{ html+=`
    <div class="shadow-entry">
      <div class="shadow-hd"><span>Glow ${i+1}</span><button class="rmbtn" onclick="rmTG(${i})">✕</button></div>
      ${mkCrow('Color','textGlow.'+i+'.color')}
      ${mkNrow('Blur','textGlow.'+i+'.blurRadius',0,64,1)}
      ${mkNrow('Offset X','textGlow.'+i+'.offsetX',-20,20,1)}
      ${mkNrow('Offset Y','textGlow.'+i+'.offsetY',-20,20,1)}
    </div>`; });
  if(tg.length<8) html+=`<button class="addbtn" onclick="addTG()">+ Add Glow</button>`;
  const el=document.getElementById('advBody');
  if(el){
    el.innerHTML=html;
  }
}

function addGlow(){
  if(!ST.borders.focusGlow) ST.borders.focusGlow=[];
  ST.borders.focusGlow.push({color:'#99FF2E92',blurRadius:8,spreadRadius:.5,offsetX:0,offsetY:0});
  rebuildGlow(); populateAll(); refresh(); queuePersist();
}
function rmGlow(i){ ST.borders.focusGlow.splice(i,1); rebuildGlow(); populateAll(); refresh(); queuePersist(); }
function addCyc(){
  if(!ST.navColorCycle) ST.navColorCycle=[];
  if(ST.navColorCycle.length>=16) return;
  ST.navColorCycle.push('#FFFF2E92');
  rebuildAdv(); populateAll(); refresh(); queuePersist();
}
function rmCyc(i){ ST.navColorCycle.splice(i,1); rebuildAdv(); populateAll(); refresh(); queuePersist(); }
function addTG(){
  if(!ST.textGlow) ST.textGlow=[];
  if(ST.textGlow.length>=8) return;
  ST.textGlow.push({color:'#6600E5FF',blurRadius:8,offsetX:0,offsetY:0});
  rebuildAdv(); populateAll(); refresh(); queuePersist();
}
function rmTG(i){ ST.textGlow.splice(i,1); rebuildAdv(); populateAll(); refresh(); queuePersist(); }

function onNavBdr(){
  const on=document.getElementById('navBEn').checked;
  const f=document.getElementById('navBFields');
  if(on){ ST.borders.navBorder={color:'#FF404040',width:1}; f.style.display='flex'; }
  else{ ST.borders.navBorder=null; f.style.display='none'; }
  populateAll(); refresh(); queuePersist();
}

function syncC(id,hex,keepText){
  if(!hex) return;
  const swi=document.getElementById('swi_'+id),
        hexEl=document.getElementById('hex_'+id),
        asl=document.getElementById('asl_'+id),
        albl=document.getElementById('albl_'+id),
        cpk=document.getElementById('cpk_'+id);
  if(!swi) return;
  swi.style.background=hex2css(hex);
  if(!keepText) hexEl.value=hex;
  const a=hex2a(hex);
  asl.value=a;
  albl.textContent=Math.round(a/255*100)+'%';
  cpk.value=hex2rgb(hex);
}
function openPick(id,path){ document.getElementById('cpk_'+id).click(); }
function onPick(id,path){
  const cpk=document.getElementById('cpk_'+id), asl=document.getElementById('asl_'+id);
  const h=rgb_a_to_hex(cpk.value,parseInt(asl.value));
  spath(path,h); syncC(id,h); refresh(); queuePersist();
}
function onHex(id,path){
  const v=document.getElementById('hex_'+id).value, p=parseHex(v.trim());
  // The text stays as typed, so a 6 digit prefix doesn't get rewritten while an 8 digit value is typed.
  if(p){ spath(path,p); syncC(id,p,true); refresh(); queuePersist(); }
}
function onOptToggle(el){
  const p=el.dataset.opath;
  if(el.checked) spath(p,OPT_INIT[p]()); else dpath(p);
  populateAll(); refresh(); queuePersist();
}
function onSel(el){
  const p=el.dataset.spath;
  if(el.value==='') dpath(p); else spath(p,JSON.parse(el.value));
  layoutLabels(); refresh(); queuePersist();
}
function onBool(el){
  if(el.checked) spath(el.dataset.bpath,true); else dpath(el.dataset.bpath);
  refresh(); queuePersist();
}
function setSelect(sel,v){
  [...sel.options].filter(o=>o.dataset.extra).forEach(o=>o.remove());
  if(v===undefined){ sel.value=''; return; }
  const values=[...sel.options].map(o=>o.value);
  const want=JSON.stringify(v), alt=JSON.stringify(String(v));
  if(values.includes(want)) sel.value=want;
  else if(values.includes(alt)) sel.value=alt;
  else {
    const o=new Option(`${v} (not in the list)`,want);
    o.dataset.extra='1';
    sel.add(o);
    sel.value=want;
  }
}
function onAsl(id,path){
  const asl=document.getElementById('asl_'+id), cpk=document.getElementById('cpk_'+id);
  const h=rgb_a_to_hex(cpk.value,parseInt(asl.value));
  spath(path,h); syncC(id,h); refresh(); queuePersist();
}
function onN(el){
  const raw=parseFloat(el.value);
  if(isNaN(raw)) return;

  let next=raw;
  const min=parseFloat(el.min);
  const max=parseFloat(el.max);
  const stepRaw=(el.step||'').trim();

  if(Number.isFinite(min)) next=Math.max(next,min);
  if(Number.isFinite(max)) next=Math.min(next,max);

  if(stepRaw&&stepRaw!=='any'){
    const step=parseFloat(stepRaw);
    if(Number.isFinite(step)&&step>0){
      next=Math.round(next/step)*step;
      const decimals=stepRaw.indexOf('.')>=0?stepRaw.split('.')[1].length:0;
      next=Number(next.toFixed(decimals));
      if(Number.isFinite(min)) next=Math.max(next,min);
      if(Number.isFinite(max)) next=Math.min(next,max);
    }
  }

  if(next!==raw){
    setStatus('Value clamped to allowed range','warn');
  }

  el.value=String(next);
  spath(el.dataset.npath,next);
  refresh();
  queuePersist();
}

function populateAll(){
  document.querySelectorAll('[data-cpath]').forEach(row=>{
    const p=row.dataset.cpath, v=rpath(p);
    if(typeof v==='string'){
      const id='c_'+p.replace(/\./g,'_');
      syncC(id,v);
    }
  });
  document.querySelectorAll('input.ninput[data-npath]').forEach(el=>{
    const v=rpath(el.dataset.npath);
    if(typeof v==='number') el.value=v;
  });
  document.querySelectorAll('select[data-spath]').forEach(el=>setSelect(el,rpath(el.dataset.spath)));
  document.querySelectorAll('input[data-bpath]').forEach(el=>{ el.checked=rpath(el.dataset.bpath)===true; });
  document.querySelectorAll('.optchk').forEach(ch=>{
    const set=rpath(ch.dataset.opath)!==undefined;
    const row=ch.parentElement;
    ch.checked=set;
    row.classList.toggle('unset',!set);
    row.querySelectorAll('input:not(.optchk)').forEach(i=>{ i.disabled=!set; });
    if(!set){
      row.querySelectorAll('.hexin,.ninput').forEach(i=>{ i.value=''; });
      const sw=row.querySelector('.swatch-inner'); if(sw) sw.style.background='transparent';
      const al=row.querySelector('.alphalbl'); if(al) al.textContent='';
    }
  });
  layoutLabels();
  const nbEn=document.getElementById('navBEn');
  if(nbEn){
    nbEn.checked=ST.borders.navBorder!=null;
    const f=document.getElementById('navBFields');
    if(f) f.style.display=ST.borders.navBorder?'flex':'none';
  }
  syncMeta();
}

// The name, id, description and author each have a field in more than one place.
function syncMeta(except){
  document.querySelectorAll('[data-meta]').forEach(el=>{
    if(el===except) return;
    const k=el.dataset.meta;
    el.value=typeof ST[k]==='string'?ST[k]:'';
  });
}

function onMeta(el){
  const k=el.dataset.meta;
  if(k==='id'&&el.value!==el.value.toLowerCase()) el.value=el.value.toLowerCase();
  const v=el.value.trim();
  if(k==='id') ST.id=v||'my-theme';
  else if(k==='displayName') ST.displayName=v||'My Theme';
  else if(k==='description') ST.description=v;
  else if(v) ST.author=v;
  else delete ST.author;
  syncMeta(el);
  refresh();
  queuePersist();
}
function toggleSec(id){ document.getElementById(id).classList.toggle('open'); }

function randInt(min,max){
  return min+Math.floor(Math.random()*(max-min+1));
}

function hslToArgb(h,s,l,alpha){
  s/=100; l/=100;
  const k=n=>(n+h/30)%12;
  const a=s*Math.min(l,1-l);
  const f=n=>l-a*Math.max(-1,Math.min(k(n)-3,9-k(n),1));
  const hex=v=>Math.max(0,Math.min(255,Math.round(v*255))).toString(16).padStart(2,'0').toUpperCase();
  const alphaHex=Math.max(0,Math.min(255,Math.round(alpha==null?255:alpha))).toString(16).padStart(2,'0').toUpperCase();
  return '#'+alphaHex+hex(f(0))+hex(f(8))+hex(f(4));
}

function buildRandomTheme(){
  const baseHue=randInt(0,359);
  const accentHue=(baseHue+[120,150,180,200,240][randInt(0,4)])%360;
  const accent=hslToArgb(accentHue,randInt(72,94),randInt(52,62));
  const accentAlpha=a=>hslToArgb(accentHue,randInt(72,94),randInt(52,62),a);
  const accentText=hslToArgb(accentHue,12,randInt(94,99));
  const text=hslToArgb(baseHue,randInt(4,12),randInt(93,98));
  const subtext=hslToArgb(baseHue,randInt(4,12),randInt(62,72));
  const surface=l=>hslToArgb(baseHue,randInt(14,30),l);
  return {
    colors:{
      background:surface(randInt(6,11)),
      onBackground:text,
      surface:surface(randInt(11,16)),
      onSurface:text,
      surfaceVariant:surface(randInt(16,22)),
      scrim:hslToArgb(baseHue,randInt(20,40),randInt(2,7),204),
      accent:accent,
      onAccent:accentText,
      buttonNormal:surface(randInt(16,24)),
      buttonFocused:accent,
      buttonDisabled:surface(randInt(12,17)),
      buttonActive:surface(randInt(24,30)),
      onButtonNormal:text,
      onButtonFocused:accentText,
      onButtonDisabled:subtext,
      inputBackground:surface(randInt(16,24)),
      inputFocused:surface(randInt(22,28)),
      inputBorder:surface(randInt(26,34)),
      inputBorderFocused:accent,
      rangeTrack:surface(randInt(24,32)),
      rangeProgress:accent,
      rangeThumb:accent,
      seekbarBuffered:hslToArgb(baseHue,6,94,128),
      badgeBackground:accent,
      onBadge:accentText,
      badgeUnplayed:accent,
      badgeWatched:hslToArgb(randInt(95,150),randInt(55,75),randInt(45,55)),
      recordingActive:hslToArgb(randInt(0,16),randInt(72,90),randInt(52,60)),
      recordingScheduled:hslToArgb(randInt(26,46),randInt(76,94),randInt(52,60)),
    },
    borders:{
      cardBorder:{color:accentAlpha(randInt(0,110)),width:randInt(0,2)},
      chipBorder:{color:accentAlpha(randInt(120,210)),width:1},
      focusBorder:{color:accent,width:randInt(1,3)},
      cardRadius:randInt(4,18),
      chipRadius:[8,12,999][randInt(0,2)],
      chipBackground:accentAlpha(randInt(20,64)),
      focusGlow:Math.random()<0.6?[{color:accentAlpha(randInt(120,180)),blurRadius:randInt(4,16),spreadRadius:0,offsetX:0,offsetY:0}]:[],
      navBorder:Math.random()<0.5?{color:accentAlpha(randInt(120,200)),width:1}:null,
    },
    semantic:{
      statusAvailable:hslToArgb(randInt(120,150),randInt(55,75),randInt(45,55)),
      statusRequested:hslToArgb(randInt(270,300),randInt(55,75),randInt(50,60)),
      statusPending:hslToArgb(randInt(40,55),randInt(72,92),randInt(50,58)),
      statusDownloading:hslToArgb(randInt(220,250),randInt(55,75),randInt(55,65)),
      mediaTypeBadgeMovie:hslToArgb(randInt(200,230),randInt(60,80),randInt(55,65)),
      mediaTypeBadgeShow:hslToArgb(randInt(255,285),randInt(55,75),randInt(58,68)),
    },
    book:{
      background:surface(randInt(7,12)),
      accent:accent,
      mutedText:subtext,
      primaryText:text,
      sectionTitle:text,
      divider:hslToArgb(baseHue,16,30,128),
      placeholder:surface(randInt(18,26)),
      shadow:hslToArgb(baseHue,30,4,180),
      gradientTop:surface(randInt(12,18)),
      gradientBottom:surface(randInt(5,10)),
      inactiveChip:surface(randInt(18,24)),
      placeholderPalette:[accent,hslToArgb((accentHue+40)%360,70,52),hslToArgb((accentHue+200)%360,68,50)],
    },
    textGlow:Math.random()<0.4?[{color:accentAlpha(110),blurRadius:randInt(4,12),offsetX:0,offsetY:0}]:[],
    navColorCycle:Math.random()<0.5?[accent,hslToArgb((accentHue+60)%360,randInt(70,90),randInt(52,60))]:[],
  };
}

function randomizeTheme(){
  // Only the palette is random. Fonts, flags, layout and unknown keys stay.
  startFromBase('Random colors',{...snapshot(),...buildRandomTheme()});
  setStatus('Random theme generated','ok');
}

function doImport(ev){
  const f=ev.target.files[0]; if(!f) return;
  const r=new FileReader();
  r.onload=e=>{
    ev.target.value='';
    const text=e.target.result;
    let j;
    try{ j=JSON.parse(text); }
    catch(err){
      setStatus('Import rejected','err');
      setIssues(['Import rejected. The file isn\'t valid JSON: '+err.message]);
      return;
    }
    // A partial or invalid file is refused whole, so it never merges into the current theme.
    const issues=[...fileErrors(text),...validateTheme(j)];
    if(issues.length){
      setStatus('Import rejected','err');
      setIssues(['Import rejected. The file isn\'t a complete, valid theme:',...issues]);
      return;
    }
    loadFromObj(j);
    setBase(j.displayName||j.id,j);
    setIssues([]);
    setStatus('Theme imported','ok');
  };
  r.readAsText(f);
}

// Replaces the whole state with j and keeps every key, known or not, for export.
function loadFromObj(j,persist=true){
  const next=JSON.parse(JSON.stringify(j));
  Object.keys(ST).forEach(k=>{ delete ST[k]; });
  Object.assign(ST,next);
  EDITOR_KEYS.forEach(k=>{ delete ST[k]; });
  if(!ST.colors||typeof ST.colors!=='object') ST.colors={};
  if(!ST.semantic||typeof ST.semantic!=='object') ST.semantic={};
  if(typeof ST.description!=='string') ST.description='';
  if(ST.navSurface===undefined&&ST.transparentNavbarSurface===true) ST.navSurface='transparent';
  normalizeStateForConstraints();
  rebuildSections();
  populateAll(); renderGuided(); refresh();
  if(persist) queuePersist();
}

function buildExport(){
  normalizeStateForConstraints();
  const s=snapshot();
  delete s.schemaVersion;
  delete s.exportedByEditorVersion;
  if(!s.description) delete s.description;
  if(!s.author) delete s.author;
  if(s.borders.navBorder==null) delete s.borders.navBorder;
  if(!s.textGlow.length) delete s.textGlow;
  if(!s.navColorCycle.length) delete s.navColorCycle;
  // 3.1 apps read only the old flag, so it follows navSurface whenever it's set.
  if(typeof s.navSurface==='string') s.transparentNavbarSurface=s.navSurface==='transparent'||s.navSurface==='glass';
  return {schemaVersion:2,exportedByEditorVersion:EDITOR_EXPORT_VERSION,id:s.id,displayName:s.displayName,...s};
}

function doExport(){
  const json=runValidation();
  if(!json){
    setStatus('Fix issues before export','err');
    if(view==='guided') openStep(4);
    return;
  }
  const a=document.createElement('a');
  a.href=URL.createObjectURL(new Blob([json],{type:'application/json'}));
  a.download=(ST.id||'theme')+'.theme.json';
  a.click();
  const n=themeWarnings(ST).length;
  setStatus(n?`Exported with ${n} warning${n===1?'':'s'}`:'Exported JSON',n?'warn':'ok');
}

const START_STATE=snapshot();

function init(){
  buildEditor();
  loadEditorLayout();
  initEditorResizer();
  populateAll();
  setStatus('Ready','ok');
  restoreDraftOnLoad();
  refresh();
  initPreview();
  window.addEventListener('keydown',e=>{
    if((e.ctrlKey||e.metaKey)&&e.key.toLowerCase()==='s'){
      e.preventDefault();
      doExport();
    }
  });
}
document.addEventListener('DOMContentLoaded',init);
