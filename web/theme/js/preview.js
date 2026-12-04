// Live preview: Moonfin Web runs in preview mode at ../ and draws its real screens with the theme.
const PREVIEW_SIZES={tv:[1920,1080],desktop:[1440,900],mobile:[390,844]};
const SCENE_LABELS={home:'Home','details-movie':'Movie details','details-series':'Series details','library-video':'Movies',
  'library-music':'Music','library-books':'Books',player:'Player',search:'Search',livetv:'Live TV',settings:'Settings',
  seerr:'Seerr',calendar:'Calendar'};
const PROFILE_ICONS={
  tv:'<rect x="3" y="5" width="18" height="12" rx="2"/><path d="M8 21h8"/>',
  desktop:'<rect x="3" y="4" width="18" height="12" rx="2"/><path d="M8 20h8M12 16v4"/>',
  mobile:'<rect x="7" y="2" width="10" height="20" rx="2"/><path d="M11 18h2"/>',
};
let previewReadyMs=20000;

// moonfin.io is a public site, so its preview only shows the sample library.
const SAMPLE_ONLY=/(^|\.)moonfin\.io$/.test(location.hostname);

const PV={profile:'tv',source:SAMPLE_ONLY?'sample':'library',scene:'home',useLayout:true,options:{},
  ready:null,state:'idle',error:null,frame:null,readyTimer:null,themeTimer:null,lastTheme:null,lastLayout:null};

function sceneLabel(id){ return SCENE_LABELS[id]||humanize(String(id).replace(/-/g,' ')); }

function initPreview(){
  PV.frame=document.getElementById('previewFrame');
  window.addEventListener('message',onPreviewMessage);
  PV.frame.addEventListener('load',()=>{
    if(PV.state!=='loading') return;
    clearTimeout(PV.readyTimer);
    PV.readyTimer=setTimeout(()=>{ if(!PV.ready) setPreviewState('silent'); },previewReadyMs);
  });
  if('ResizeObserver' in window) new ResizeObserver(fitPreview).observe(document.getElementById('stage'));
  document.getElementById('sourceSeg').parentElement.hidden=SAMPLE_ONLY;
  renderPreviewChrome();
  if(location.protocol==='file:'){ setPreviewState('file'); return; }
  // Hosts answer a missing file with their own page, so only a real script counts as the app.
  fetch('../flutter_bootstrap.js')
    .then(r=>{
      if(!r.ok||(r.headers.get('content-type')||'').includes('text/html')) throw new Error('no app');
      loadPreview();
    })
    .catch(()=>setPreviewState('missing'));
}

function loadPreview(){
  clearTimeout(PV.readyTimer);
  clearTimeout(PV.themeTimer);
  PV.ready=null;
  PV.error=null;
  PV.lastTheme=null;
  PV.lastLayout=null;
  setPreviewState('loading');
  PV.frame.src=`../?themePreview=1&profile=${encodeURIComponent(PV.profile)}&source=${encodeURIComponent(PV.source)}`;
}

function postPreview(msg){
  if(!PV.ready||!PV.frame.contentWindow) return;
  PV.frame.contentWindow.postMessage({type:'moonfin-preview',v:1,...msg},location.origin);
}

function onPreviewMessage(e){
  if(e.origin!==location.origin) return;
  if(!PV.frame||e.source!==PV.frame.contentWindow) return;
  const m=e.data;
  if(!m||typeof m!=='object'||m.type!=='moonfin-preview'||m.v!==1||typeof m.event!=='string') return;
  if(m.event==='ready') onPreviewReady(m);
  else if(m.event==='scene'&&typeof m.scene==='string'){
    if(PV.error&&PV.error.code==='unknown-scene') PV.error=null;
    renderPreviewChrome();
  }
  else if(m.event==='applied'){
    if(m.what==='theme'&&PV.error&&PV.error.code==='bad-theme'){ PV.error=null; renderPreviewChrome(); }
  }
  else if(m.event==='error'){
    PV.error={code:String(m.code||''),message:typeof m.message==='string'?m.message:''};
    renderPreviewChrome();
  }
}

function onPreviewReady(m){
  clearTimeout(PV.readyTimer);
  PV.ready={
    profile:typeof m.profile==='string'?m.profile:PV.profile,
    source:m.source==='sample'||m.source==='library'?m.source:PV.source,
    signedIn:m.signedIn===true,
    scenes:Array.isArray(m.scenes)?m.scenes.filter(s=>typeof s==='string'):[],
    options:m.options&&typeof m.options==='object'&&!Array.isArray(m.options)?m.options:{},
    licenseLine:typeof m.licenseLine==='string'?m.licenseLine:'',
  };
  setPreviewState('ready');
  // The app opens on Home, so only another scene needs asking for.
  if(!PV.ready.scenes.includes(PV.scene)) PV.scene='home';
  sendTheme(true);
  sendLayout(true);
  const opts={};
  Object.keys(PV.options).forEach(k=>{ if(k in PV.ready.options) opts[k]=PV.options[k]; });
  if(Object.keys(opts).length) postPreview({cmd:'options',options:opts});
  if(PV.scene!=='home') postPreview({cmd:'scene',scene:PV.scene});
  renderPreviewChrome();
}

function sendTheme(force){
  const theme=buildExport();
  const json=JSON.stringify(theme);
  if(!force&&json===PV.lastTheme) return;
  PV.lastTheme=json;
  postPreview({cmd:'theme',theme});
}

function sendLayout(force){
  const layout=ST.layout&&typeof ST.layout==='object'&&!Array.isArray(ST.layout)?ST.layout:null;
  const json=JSON.stringify([layout,PV.useLayout]);
  if(!force&&json===PV.lastLayout) return;
  PV.lastLayout=json;
  postPreview({cmd:'layout',layout,use:PV.useLayout});
}

function previewThemeChanged(){
  if(!PV.ready) return;
  clearTimeout(PV.themeTimer);
  PV.themeTimer=setTimeout(()=>{ sendTheme(false); sendLayout(false); },150);
}

function pickScene(id){
  PV.scene=id;
  postPreview({cmd:'scene',scene:id});
  document.querySelectorAll('#sceneTabs [data-scene]').forEach(b=>b.setAttribute('aria-selected',String(b.dataset.scene===id)));
  renderTryPanel();
}

function pickProfile(p){
  if(!PREVIEW_SIZES[p]||p===PV.profile&&PV.state!=='silent') return;
  PV.profile=p;
  loadPreview();
}

function pickSource(s){
  if(s===PV.source&&PV.ready&&PV.ready.source===s) return;
  PV.source=s;
  loadPreview();
}

function onUseLayout(el){
  PV.useLayout=el.checked;
  sendLayout(true);
}

// A null value takes the preview override away again.
function setOption(key,value){
  if(value===undefined||value===null) delete PV.options[key];
  else PV.options[key]=value;
  postPreview({cmd:'options',options:{[key]:value===undefined?null:value}});
}
function onOptionSelect(el){ setOption(el.dataset.opt,el.value===''?null:JSON.parse(el.value)); }
function onOptionSeg(btn){
  const key=btn.dataset.opt, v=JSON.parse(btn.dataset.v);
  setOption(key,PV.options[key]===v?null:v);
  btn.parentElement.querySelectorAll('button').forEach(b=>b.setAttribute('aria-pressed',String(PV.options[key]===JSON.parse(b.dataset.v))));
}
function resetOption(key){
  setOption(key,null);
  renderTryPanel();
}
function onOptionRange(el){
  const had=typeof PV.options[el.dataset.opt]==='number';
  setOption(el.dataset.opt,Number(el.value));
  el.nextElementSibling.textContent=el.value;
  if(!had) el.parentElement.insertAdjacentHTML('beforeend',`<button type="button" class="linkbtn" data-opt="${esc(el.dataset.opt)}" onclick="resetOption(this.dataset.opt)">Reset</button>`);
}

function setPreviewState(state){
  PV.state=state;
  renderPreviewChrome();
}

function fitPreview(){
  const stage=document.getElementById('stage'), box=document.getElementById('stageBox');
  if(!stage||!PV.frame) return;
  const [w,h]=PREVIEW_SIZES[PV.profile];
  const s=Math.max(0.05,Math.min(stage.clientWidth/w,stage.clientHeight/h));
  PV.frame.style.width=w+'px';
  PV.frame.style.height=h+'px';
  PV.frame.style.transform=`scale(${s})`;
  box.style.width=Math.floor(w*s)+'px';
  box.style.height=Math.floor(h*s)+'px';
}

const OPEN_ELSEWHERE='Open it from your Moonfin server at /Moonfin/Web/theme/ or at moonfin.io/web/theme/. You can still edit and export here.';
const STAGE_MESSAGES={
  loading:['Loading Moonfin Web','The real app is starting up in preview mode.'],
  file:['The live preview needs Moonfin Web',`The editor was opened from a file, so there's no app next to it. ${OPEN_ELSEWHERE}`],
  missing:['The live preview needs Moonfin Web',`There's no Moonfin Web app next to this editor. ${OPEN_ELSEWHERE}`],
  silent:['Moonfin Web didn\'t answer yet','It may still be loading over a slow connection, and the preview shows here once it\'s ready. If it never does, the live preview needs Moonfin Web 3.2 or newer next to the editor.'],
};

function renderPreviewChrome(){
  const st=PV.state, ready=!!PV.ready;
  document.getElementById('stage').dataset.state=st;
  const msg=STAGE_MESSAGES[st];
  const msgEl=document.getElementById('stageMsg');
  msgEl.hidden=!msg;
  if(msg) msgEl.innerHTML=`${st==='loading'?'<span class="spinner" aria-hidden="true"></span>':''}<strong>${esc(msg[0])}</strong><span>${esc(msg[1])}</span>
    ${st==='silent'?'<button type="button" class="btn btn-s" onclick="loadPreview()">Try again</button>':''}`;
  const errEl=document.getElementById('stageErr');
  errEl.hidden=!PV.error;
  if(PV.error) errEl.innerHTML=`<span>${esc(PV.error.message||'The preview hit a problem.')}</span><button type="button" class="linkbtn" onclick="PV.error=null;renderPreviewChrome()">Dismiss</button>`;

  const tabs=document.getElementById('sceneTabs');
  tabs.hidden=!ready;
  tabs.innerHTML=ready?PV.ready.scenes.map(id=>`<button type="button" role="tab" data-scene="${esc(id)}" aria-selected="${id===PV.scene}" onclick="pickScene(this.dataset.scene)">${esc(sceneLabel(id))}</button>`).join(''):'';

  const live=st!=='file'&&st!=='missing';
  const curSource=ready?PV.ready.source:PV.source;
  document.getElementById('profileSeg').innerHTML=Object.keys(PREVIEW_SIZES).map(p=>
    `<button type="button" aria-pressed="${p===PV.profile}" onclick="pickProfile('${p}')"${live?'':' disabled'}><svg aria-hidden="true" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">${PROFILE_ICONS[p]}</svg>${SCOPE_LABELS[p]}</button>`).join('');
  document.getElementById('sourceSeg').innerHTML=[['sample','Sample library'],['library','My library']].map(([s,l])=>
    `<button type="button" aria-pressed="${s===curSource}" onclick="pickSource('${s}')"${live?'':' disabled'}>${l}</button>`).join('');
  const note=document.getElementById('sourceNote');
  note.textContent=ready&&PV.source==='library'&&PV.ready.source==='sample'?'Not signed in to Moonfin Web in this browser, so this is the sample library.':'';
  document.getElementById('licenseLine').textContent=ready&&PV.ready.source==='sample'?PV.ready.licenseLine:'';
  renderTryPanel();
  fitPreview();
}

const OPTION_ORDER=Object.keys(LAYOUT_KEYS);
function renderTryPanel(){
  const panel=document.getElementById('tryPanel');
  if(!PV.ready){ panel.hidden=true; return; }
  panel.hidden=false;
  document.getElementById('tryTitle').textContent=`Try ${sceneLabel(PV.scene)} with`;
  document.getElementById('useLayout').checked=PV.useLayout;
  const all=Object.entries(PV.ready.options).filter(([,o])=>o&&typeof o==='object');
  const forScene=all.filter(([,o])=>Array.isArray(o.scenes)&&o.scenes.includes(PV.scene));
  const everywhere=all.filter(([,o])=>!Array.isArray(o.scenes));
  const rank=k=>{ const i=OPTION_ORDER.indexOf(k); return i<0?99:i; };
  const list=[...forScene,...everywhere.sort((a,b)=>rank(a[0])-rank(b[0]))];
  document.getElementById('tryControls').innerHTML=list.map(([k,o])=>optionControl(k,o)).join('')
    ||'<span class="muted">Nothing to try on this screen.</span>';
}

function optionControl(k,o){
  const label=esc(keyLabel(k)), cur=PV.options[k], id='opt_'+k.replace(/[^\w-]/g,'_');
  if(Array.isArray(o.range)&&o.range.length===2){
    const [min,max]=o.range;
    const set=typeof cur==='number';
    return `<div class="opt"><label for="${id}" class="lbl">${label}</label>
      <input type="range" id="${id}" data-opt="${esc(k)}" min="${Number(min)}" max="${Number(max)}" step="1" value="${set?cur:Number(min)}" oninput="onOptionRange(this)">
      <output for="${id}">${set?cur:'Unchanged'}</output>
      ${set?`<button type="button" class="linkbtn" data-opt="${esc(k)}" onclick="resetOption(this.dataset.opt)">Reset</button>`:''}</div>`;
  }
  const values=o.bool===true?[true,false]:Array.isArray(o.values)?o.values.filter(v=>['string','number','boolean'].includes(typeof v)):[];
  if(!values.length) return '';
  if(values.length<=3&&values.every(v=>typeof v==='string')){
    return `<div class="opt"><span class="lbl">${label}</span><div class="seg small" role="group" aria-label="${label}">${values.map(v=>
      `<button type="button" aria-pressed="${cur===v}" onclick="onOptionSeg(this)" data-opt="${esc(k)}" data-v="${esc(JSON.stringify(v))}">${esc(valueLabel(v,k))}</button>`).join('')}</div></div>`;
  }
  return `<div class="opt"><label for="${id}" class="lbl">${label}</label>
    <select id="${id}" data-opt="${esc(k)}" onchange="onOptionSelect(this)"><option value="">Unchanged</option>${values.map(v=>
      `<option value="${esc(JSON.stringify(v))}"${cur===v?' selected':''}>${esc(valueLabel(v,k))}</option>`).join('')}</select></div>`;
}
