// Arrange: the board that lays out the screen trees in a theme's screens.
// Every edit on the board runs through treeErrors(), the same rules the apps apply.
const AR_SCREENS=[
  {id:'mediaBar',label:'Media bar',scene:'home',where:"Home's media bar"},
  {id:'details',label:'Details',scene:'details-movie',where:"a movie's details page"},
  {id:'person',label:'Person',scene:'person',where:"a person's page"},
];
const AR_FRAME={global:[960,540],tv:[960,540],desktop:[960,600],mobile:[390,844]};
const AR_HINT_KEY='moonfin-theme-editor-arrange-hint-v1';
const AR_JSON_KEY='moonfin-theme-editor-arrange-json-v1';
const AR_GAPS={none:0,small:8,medium:16,large:28};

const AR_ICONS={
  backdrop:'M3 5h18v14H3z M3 16l5-5 4 4 3-3 6 6',
  logo:'M5 6h14 M12 6v12 M9 18h6',
  info:'M4 9h16 M4 15h10',
  text:'M4 6h16 M4 10h16 M4 14h16 M4 18h10',
  buttons:'M3 8h18v8H3z M10 10l4 2-4 2z',
  dots:'M6 12h.01 M12 12h.01 M18 12h.01',
  arrows:'M9 6l-6 6 6 6 M15 6l6 6-6 6',
  star:'M12 3l2.7 5.6 6.1.9-4.4 4.3 1 6.1L12 17l-5.4 2.9 1-6.1L3.2 9.8l6.1-.9z',
  tag:'M3 12l9-9h8v8l-9 9z M15.5 8.5h.01',
  poster:'M6 3h12v18H6z M9 8h6 M9 12h6',
  tracks:'M3 6h18v12H3z M6 14h5 M13 14h5',
  people:'M9 11a3 3 0 1 0 0-6 3 3 0 0 0 0 6z M3 20a6 6 0 0 1 12 0 M17 11a2.5 2.5 0 1 0 0-5 M21 20a5 5 0 0 0-4-4.9',
  pair:'M4 6h7v12H4z M13 6h7v12h-7z',
  face:'M12 12a4 4 0 1 0 0-8 4 4 0 0 0 0 8z M4 21a8 8 0 0 1 16 0',
  cal:'M4 6h16v14H4z M4 10h16 M8 3v5 M16 3v5',
  heart:'M12 20s-7-4.5-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.5-7 10-7 10z',
  rows:'M3 5h5v6H3z M10 5h5v6h-5z M17 5h4v6h-4z M3 14h5v6H3z M10 14h5v6h-5z M17 14h4v6h-4z',
  mask:'M4 4h16v8a8 8 0 0 1-16 0z M9 9h.01 M15 9h.01 M9 14a4 4 0 0 0 6 0',
  clap:'M4 9h16v11H4z M4 9l3-5h13l-3 5 M10 4l-3 5 M16 4l-3 5',
  list:'M8 6h13 M8 12h13 M8 18h13 M3 6h.01 M3 12h.01 M3 18h.01',
  column:'M5 3h14v5H5z M5 10h14v5H5z M5 17h14v4H5z',
  row:'M3 6h5v12H3z M10 6h5v12h-5z M17 6h4v12h-4z',
  grid:'M4 4h7v7H4z M13 4h7v7h-7z M4 13h7v7H4z M13 13h7v7h-7z',
  rail:'M1 7h7v10H1z M10 7h7v10h-7z M19 7h4 M19 17h4',
  overlay:'M3 5h14v11H3z M7 9h14v11H7',
};
function arIcon(key,size=16){
  return `<svg aria-hidden="true" width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="${AR_ICONS[key]||AR_ICONS.list}"/></svg>`;
}
// A div that acts as a button. Firefox won't start a drag from a real button.
const AR_ACT=`role="button" tabindex="0" onkeydown="if(event.key==='Enter'||event.key===' '){event.preventDefault();this.click();}"`;

// What each piece is, in the words the board uses. h is its height on the wireframe, w its width when it isn't stretched.
const AR_PIECES={
  details:{
    backdrop:{name:'Backdrop',short:"The title's backdrop",icon:'backdrop',h:0,w:1,
      what:"The title's backdrop. In a Layers box it fills the box, and anywhere else it's a 16:9 picture. Left out, it's drawn behind the whole page.",
      notes:["The darkening is drawn in the theme's scrim color, as strong as the viewer's Details Background Blur.","Where the picture is cropped to fit, the part kept in view is its center, unless you pick another."]},
    poster:{name:'Poster',short:"The poster, or an episode's still",icon:'poster',h:0,w:.2,
      what:"The poster, or an episode's still.",notes:["Left out, it isn't drawn. Backdrop and Poster are the two pieces the app doesn't add back."]},
    title:{name:'Title',short:'The logo, or the name',icon:'logo',h:56,w:.5,what:"The title's logo, or its name when there's no logo."},
    info:{name:'Details line',short:'Year, runtime, ratings, tagline',icon:'info',h:22,w:.6,what:'The details line, such as year and runtime, with the ratings and the tagline.'},
    overview:{name:'Overview',short:"What it's about",icon:'text',h:60,w:.7,what:"What the title is about. On a TV it opens up when it's long.",notes:["People can select it when it's long enough to open."]},
    actions:{name:'Buttons',short:'Play and the other buttons',icon:'buttons',h:44,w:.5,what:'Play and the other buttons. Titles from Seerr get their request buttons here too.',notes:['The app picks where focus starts, which is Play on details.']},
    tracks:{name:'Audio and subtitles',short:'Audio, subtitle and version pickers',icon:'tracks',h:36,w:.6,what:'The audio, subtitle and version pickers.'},
    facts:{name:'People and studios',short:'The people and studios behind it',icon:'people',h:64,w:1,what:'The people and studios behind the title.'},
    episodes:{name:'Episodes',short:'Seasons and episodes',icon:'rows',h:120,w:1,what:"A show's seasons and episodes, or the other episodes of an episode."},
    collection:{name:'Collection titles',short:"A collection's own titles",icon:'rows',h:120,w:1,what:"A collection's own titles."},
    cast:{name:'Cast',short:'The cast, in a row',icon:'people',h:110,w:1,what:'The cast, in a row people can scroll.',notes:['A title with no cast skips it, and focus moves past.']},
    extras:{name:'Extras',short:'Trailers, featurettes and more',icon:'rows',h:100,w:1,what:'Extras, such as trailers and featurettes.'},
    chapters:{name:'Chapters',short:"The title's chapters",icon:'rows',h:100,w:1,what:"The title's chapters, where it has them."},
    collections:{name:'In collections',short:'Collections it belongs to',icon:'rows',h:100,w:1,what:'The collections the title belongs to.'},
    similar:{name:'More like this',short:'Titles like this one',icon:'pair',h:120,w:1,what:'More titles like this one.'},
    reviews:{name:'Reviews',short:'Reviews, where the app shows them',icon:'text',h:90,w:1,what:'Reviews, where the app shows them.'},
    seerrFacts:{name:'Seerr facts',short:'Status, release dates, budget',icon:'list',h:70,w:1,what:"Seerr's facts: status, release dates, budget, revenue and languages. The request buttons are part of Buttons."},
    seerrTags:{name:'Seerr tags',short:'Genre and keyword chips',icon:'tag',h:30,w:1,what:"Seerr's genre and keyword chips."},
    streaming:{name:'Streaming on',short:'Where it streams',icon:'tracks',h:40,w:1,what:'Where the title streams.'},
    seerrCollection:{name:'Seerr collection',short:"The collection Seerr says it's in",icon:'rows',h:100,w:1,what:'The collection Seerr says the title belongs to.'},
    seerrRows:{name:'Seerr picks',short:"Seerr's recommendations",icon:'rows',h:120,w:1,what:"Seerr's recommendations and similar titles."},
  },
  person:{
    backdrop:{name:'Backdrop',short:'A backdrop for the page',icon:'backdrop',h:0,w:1,what:"A backdrop for their page. In a Layers box it fills the box, and anywhere else it's a 16:9 picture.",notes:["The darkening uses the theme's scrim color, as on details.","Where the picture is cropped to fit, the part kept in view is its center, unless you pick another."]},
    poster:{name:'Photo',short:'Their photo',icon:'face',h:0,w:.18,what:'Their photo.',notes:["Left out, it isn't drawn. The app doesn't add it back."]},
    title:{name:'Name',short:'Their name',icon:'logo',h:48,w:.5,what:'Their name.'},
    info:{name:'Born and died',short:'Dates, age and birthplace',icon:'cal',h:22,w:.6,what:'Their birth and death dates, age and birthplace.',notes:['The date they died only shows for someone who has.']},
    overview:{name:'Biography',short:'Their biography',icon:'text',h:60,w:.7,what:"Their biography. On a TV it opens up when it's long.",notes:["People can select it when it's long enough to open."]},
    actions:{name:'Favorite',short:'Favorite, for people in the library',icon:'heart',h:40,w:.25,what:'Favorite, for someone in the library.',notes:["People from Seerr don't have it, so focus skips it."]},
    filmography:{name:'Movies and shows',short:'A row for each kind of title',icon:'rows',h:130,w:1,what:'Their titles in the library, a row for each kind, such as Movies and Shows.',notes:['A kind with no titles has no row.']},
    appearances:{name:'Acting, from Seerr',short:'What Seerr lists them acting in',icon:'mask',h:120,w:1,what:'The titles Seerr lists them acting in.'},
    crew:{name:'Behind the camera',short:'What Seerr lists them working on',icon:'clap',h:120,w:1,what:'The titles Seerr lists them working on behind the camera.'},
  },
  mediaBar:{
    backdrop:{name:'Backdrop',short:"The slide's art, and its trailer",icon:'backdrop',h:0,w:1,
      what:"The slide's art, and its trailer. Right under the top Layers box it covers the whole bar, in a nested Layers box it fills that box, and anywhere else it's a 16:9 picture. Left out, it covers the whole bar behind the layout.",
      notes:['A trailer only plays while the art covers the whole bar.',"The darkening uses the viewer's Media Bar Overlay Color and Opacity. The board draws it at their defaults, gray at 50%.",
        'With a look, it draws the way that bar draws its art.',
        "Thumbnail shows each title's landscape thumbnail, and Banner its wide banner art, which suits a short bar. A title without the picture asked for uses its backdrop. Titles from outside the library always do."]},
    logo:{name:'Title logo',short:"The title's logo, or its name",icon:'logo',h:64,w:.4,what:"The title's logo, or its name when there's no logo.",
      notes:["With the Banner look, it's left out while the slide shows its banner, which carries the title."]},
    release:{name:'New release label',short:'A label like New season',icon:'tag',h:18,w:.2,what:'The new release label, such as a new season.'},
    info:{name:'Details line',short:'Year, age rating, runtime, genres',icon:'info',h:18,w:.45,what:'Year, age rating, runtime and genres on one line.',
      notes:['With the MakD look, the genres get a line of their own, and the line leads with the scores unless Ratings has a spot of its own.']},
    ratings:{name:'Ratings',short:'Community and critic scores',icon:'star',h:20,w:.3,what:"Community, critic and extra ratings, as the viewer's media bar ratings settings pick them."},
    overview:{name:'Plot',short:'A few lines of the plot',icon:'text',h:54,w:.45,what:'The plot. 3 lines on TVs and computers, 2 on phones.'},
    buttons:{name:'Buttons',short:'Info, Play and Favorite',icon:'buttons',h:40,w:.35,what:"Info, Play and Favorite, in the theme's button colors. Titles from outside the library only get Info.",
      notes:['On a TV, Left and Right move across them first, then on to the next slide. Without them, Left and Right turn the slides.']},
    dots:{name:'Slide dots',short:'One mark for each slide',icon:'dots',h:14,w:.15,what:'One mark for each slide.'},
    arrows:{name:'Arrows',short:'Previous and next, for a mouse',icon:'arrows',h:40,w:.12,what:'Previous and next buttons, for a mouse.',
      notes:['Phones never show arrows. Left off the bar, they come back at its edges on TVs and computers.']},
  },
};
const AR_OPTION_UI={
  scrim:{label:'Darken the picture',values:[['none','Not at all'],['bottom','From the bottom'],['start','From the start side'],['flat','Evenly']]},
  image:{label:'Picture',values:[['backdrop','Backdrop'],['thumb','Thumbnail'],['banner','Banner']]},
  position:{label:'Part of the picture kept in view',grid:true},
  style_dots:{label:'Style',values:[['dots','Dots'],['bars','Bars']]},
  style_arrows:{label:'Style',values:[['edges','One at each side'],['pair','Side by side']]},
};
const AR_BLOCK_DEFAULTS={
  details:{scrim:'flat',position:'center'},
  person:{scrim:'flat',position:'center'},
  mediaBar:{scrim:'none',image:'backdrop',position:'center',style_dots:'dots',style_arrows:'edges'},
};
const AR_BOXES={
  column:{name:'Stack',what:'Stacks what it holds from top to bottom. Up and Down move between them.'},
  row:{name:'Side by side',what:"Puts what it holds side by side, sharing the width by each one's share. Left and Right move between them."},
  grid:{name:'Grid',what:'Lays what it holds out in lines of cells. All four arrows move between them.'},
  rail:{name:'Scrolling row',what:'Puts what it holds side by side in a line that scrolls. Left and Right move between them.'},
  overlay:{name:'Layers',what:'Puts what it holds in layers over each other. It can hold only one piece people select.'},
};
const AR_PRESETS={
  details:{
    stacked:{label:'Stacked',tree:{type:'column',children:[{block:'poster',align:'center'},'title','info','actions','overview']}},
    beside:{label:'Poster beside',phone:{type:'column',children:[{block:'poster',align:'center'},'title','info','actions','overview','tracks','facts','episodes']},tree:{type:'column',gap:'large',children:[
      {type:'row',gap:'large',children:[
        {type:'column',flex:1,children:['poster','actions']},
        {type:'column',flex:3,gap:'small',children:['title','info','overview','tracks','facts','episodes']}]}]}},
    hero:{label:'Hero banner',tree:{type:'column',gap:'large',children:[
      {type:'overlay',height:0.55,gap:'large',children:['backdrop',{type:'column',align:'bottomStart',gap:'small',children:['title','info','actions']}]},
      'overview','tracks']}},
    right:{label:'Poster on the right',phone:{type:'column',children:[{block:'poster',align:'center'},'title','info','actions','overview','tracks']},tree:{type:'column',gap:'large',children:[
      {type:'row',gap:'large',children:[
        {type:'column',flex:3,gap:'small',children:['title','info','actions','overview','tracks']},
        {block:'poster',align:'end'}]}]}},
    grid:{label:'Rows in a grid',phone:{type:'column',children:[{block:'poster',align:'center'},'title','info','actions','overview','cast','similar','extras','collections']},tree:{type:'column',gap:'large',children:[
      {type:'row',gap:'large',children:['poster',{type:'column',flex:3,gap:'small',children:['title','info','actions','overview']}]},
      {type:'grid',columns:2,children:['cast','similar','extras','collections']}]}},
    rail:{label:'Rows side by side',phone:{type:'column',children:['title','info','actions','overview','cast','similar','extras']},tree:{type:'column',gap:'large',children:[
      'title','info','actions','overview',{type:'rail',itemWidth:0.6,children:['cast','similar','extras']}]}},
  },
  person:{
    beside:{label:'Photo beside',tree:{type:'column',gap:'large',children:[
      {type:'row',gap:'large',children:['poster',{type:'column',flex:4,gap:'small',children:['title','info','actions','overview']}]},'filmography']}},
    hero:{label:'Hero banner',tree:{type:'column',gap:'large',children:[
      {type:'overlay',height:0.5,gap:'large',children:[{block:'backdrop',scrim:'bottom'},{type:'column',align:'bottomStart',gap:'small',children:['title','info','actions']}]},
      'overview','filmography']}},
    stacked:{label:'Stacked',tree:{type:'column',children:[{block:'poster',align:'center'},'title','info','actions','overview','filmography']}},
  },
  // The four built-in bars, as trees with their look. Moonfin puts things differently on phones, so it has a phone tree too.
  // They match the looks_*.theme.json theme fixtures.
  mediaBar:{
    moonfin:{label:'Moonfin',
      tree:{type:'overlay',look:'moonfin',children:['backdrop',{block:'dots',align:'bottom'},{type:'column',children:['logo','release']},
        {type:'column',align:'bottom',surface:'card',children:['info','ratings','overview']},'arrows']},
      phone:{type:'overlay',look:'moonfin',children:['backdrop',{block:'dots',align:'bottom'},
        {type:'column',align:'bottom',children:['logo',{type:'column',surface:'card',children:['release','info','ratings','overview']}]},'arrows']}},
    makd:{label:'MakD',tree:{type:'overlay',look:'makd',children:['backdrop',
      {type:'column',align:'bottomStart',children:['logo','release','info','overview','buttons']},{block:'dots',align:'bottomEnd'},'arrows']}},
    aya:{label:'Aya',tree:{type:'overlay',look:'aya',children:['backdrop',{type:'column',children:['logo','release']},{block:'dots',align:'topEnd'},'arrows']}},
    banner:{label:'Banner',tree:{type:'overlay',look:'banner',children:['backdrop',
      {type:'column',align:'bottomStart',children:['logo','release','info','ratings']},{block:'dots',align:'topEnd'},'arrows']}},
    logoStart:{label:'Logo on the start side',tree:{type:'overlay',gap:'large',children:[
      {block:'backdrop',scrim:'start'},{type:'column',align:'start',gap:'small',children:['logo','info','overview','buttons']},
      {block:'dots',style:'bars',align:'bottomStart'},{block:'arrows',style:'pair',align:'bottomEnd'}]}},
    centered:{label:'Centered',tree:{type:'overlay',height:0.7,gap:'large',children:[
      {block:'backdrop',scrim:'bottom'},{type:'column',align:'bottom',gap:'small',children:[
        {block:'logo',align:'center'},{block:'info',align:'center'},{block:'buttons',align:'center'},{block:'dots',align:'center'}]}]}},
    card:{label:'Card on the start side',tree:{type:'overlay',height:0.75,gap:'large',children:[
      'backdrop',{type:'column',align:'start',gap:'small',surface:'card',children:['logo','release','info','ratings','overview','buttons']},
      {block:'dots',align:'bottomEnd'}]}},
  },
};
// The smallest tree each screen accepts, for a layout started from scratch.
const AR_STARTER={details:{type:'column',children:['title','info','actions']},person:{type:'column',children:['title','info']},
  mediaBar:{type:'overlay',gap:'large',children:['backdrop',{type:'column',align:'start',gap:'small',children:['logo','info','buttons']}]}};

const AR={screen:'details',view:'wire',sel:null,drag:null,place:null,slot:null,json:false,hint:true};
let editScope='global';

// A node is a block id, {block,...options} or {type,children,...options}.
const arBlock=n=>typeof n==='string'?n:isObj(n)&&typeof n.block==='string'?n.block:null;
const arIsBox=n=>isObj(n)&&!('block' in n)&&'type' in n;
const arKids=n=>arIsBox(n)&&Array.isArray(n.children)?n.children:[];
const arKey=path=>path.join('.');
const arPath=key=>key===''?[]:String(key).split('.').map(Number);
// True when path is at or under the node at prefix.
const arWithin=(path,prefix)=>prefix.length<=path.length&&prefix.every((v,i)=>path[i]===v);

function arScreen(){ return AR_SCREENS.find(s=>s.id===AR.screen); }
function arCatalog(){ return SCREEN_BLOCKS[AR.screen]; }
function arTrees(){
  const s=isObj(ST.screens)?ST.screens[AR.screen]:undefined;
  return isObj(s)?s:{};
}
function arOwn(){ return arTrees()[editScope]; }
// A device uses its own tree, or global's. Trees never merge.
function arSource(scope=editScope){
  const t=arTrees();
  if(scope in t) return scope;
  return 'global' in t?'global':null;
}
function arTree(){
  const src=arSource();
  return src?arTrees()[src]:undefined;
}
function arSetTree(tree){
  if(tree===undefined){
    if(editScope in arTrees()) dpath(`screens.${AR.screen}.${editScope}`);
    return;
  }
  if(!isObj(ST.screens)) ST.screens={};
  if(!isObj(ST.screens[AR.screen])) ST.screens[AR.screen]={};
  ST.screens[AR.screen][editScope]=tree;
}
// Puts a whole new tree in, or takes the scope's own away with undefined, and clears the selection.
function arReplace(tree){
  arSetTree(tree);
  AR.sel=null;
  refresh(); queuePersist();
}
function arNode(tree,path){
  let n=tree;
  for(const i of path){ n=arKids(n)[i]; if(n===undefined) return undefined; }
  return n;
}
function arFind(tree,pred,path=[]){
  if(pred(tree)) return path;
  const kids=arKids(tree);
  for(let i=0;i<kids.length;i++){ const p=arFind(kids[i],pred,path.concat(i)); if(p) return p; }
  return null;
}
function arFindBlock(tree,id){ return tree===undefined?null:arFind(tree,n=>arBlock(n)===id); }
function arPlaced(tree){
  const out=new Set();
  const walk=n=>{ const b=arBlock(n); if(b) out.add(b); arKids(n).forEach(walk); };
  if(tree!==undefined) walk(tree);
  return out;
}
function arStats(tree){
  let nodes=0, depth=0;
  const walk=(n,d)=>{ nodes++; depth=Math.max(depth,d); arKids(n).forEach(c=>walk(c,d+1)); };
  if(tree!==undefined) walk(tree,1);
  return {nodes,depth};
}
// What the app does with a piece that isn't in the tree: the media bar draws its arrows at the edges and drops
// the rest, and a page draws the backdrop behind it, leaves the poster out and adds the rest at the end.
function arLeftOut(id){
  if(AR.screen==='mediaBar') return id==='arrows'&&editScope!=='mobile'?'edges':'off';
  return id==='backdrop'?'behind':id==='poster'?'hidden':'end';
}
// Before or after a child, from where the point is on it.
function arAfter(ptype,x,y,r){
  if(ptype==='overlay') return true;
  return ptype==='row'||ptype==='rail'?x>r.left+r.width/2:y>r.top+r.height/2;
}
// The start, center or end an align value has across a box.
function arAcross(align){ return /Start$|^start$/.test(align)?'start':/End$|^end$/.test(align)?'end':'center'; }

// Layout keys merge, global first, then the device's own.
function arLayoutValue(key,scope=editScope){
  const own=layoutPicks(scope)[key];
  return own!==undefined||scope==='global'?own:layoutPicks('global')[key];
}
function arBarOff(scope=editScope){ return arLayoutValue('mediaBarMode',scope)==='off'; }
// A tree without a height draws at about the height Home gives its look's bar, or the Moonfin style's without a look.
// Moonfin's is the whole screen apart from a phone held upright.
function arBarDefault(){
  const tree=arTree(), look=arIsBox(tree)?tree.look:undefined;
  if(look==='aya') return 0.65;
  if(look==='banner') return 0.3;
  if(look==='makd') return 1;
  return editScope==='mobile'?0.55:1;
}

// Each rule message starts with the path of the node it points at, which arErrorPath reads and arRuleKey strips.
const AR_AT=/^screens\.[^.\s]+\.[^.\s]+((?:\.children\[\d+\])*)/;
function arErrors(tree,scope=editScope){
  if(tree===undefined) return [];
  return treeErrors(tree,arCatalog(),`screens.${AR.screen}.${scope}`);
}
function arErrorPath(msg){
  const m=AR_AT.exec(msg);
  return m?[...m[1].matchAll(/\[(\d+)\]/g)].map(x=>Number(x[1])):[];
}
function arRuleKey(msg){ return msg.replace(AR_AT,'@'); }
const AR_EMPTY_BOX='@.children must be a list with at least one node';

function arName(id){ const p=AR_PIECES[AR.screen][id]; return p?p.name:id; }
function arBoxName(type){ return AR_BOXES[type]?AR_BOXES[type].name:String(type); }
function arScopeName(scope=editScope){ return SCOPE_LABELS[scope]||scope; }

// The plain sentence for a rule message. The raw one shows under it.
function arPlain(msg){
  const screen=arScreen().label;
  let m;
  if((m=/has no "(\w+)" block$/.exec(msg))) return `${screen} needs ${arName(m[1])}. It can't be left out.`;
  if((m=/block "([^"]*)" is placed more than once$/.exec(msg))) return `${arName(m[1])} is on the board twice. Each piece goes on once.`;
  if((m=/block "([^"]*)" is not a block this screen has$/.exec(msg))) return `"${m[1]}" isn't a piece ${screen} has.`;
  if(/is a rail inside a rail$/.test(msg)) return "A scrolling row can't hold another scrolling row.";
  if(/holds more than one part that takes focus$/.test(msg)) return 'A Layers box can hold only one piece people select.';
  if(/is nested deeper than \d+ levels$/.test(msg)) return `Boxes go more than ${TREE_LIMITS.depth} levels deep.`;
  if(/has more than \d+ nodes$/.test(msg)&&!/children has/.test(msg)) return `The layout has more than ${TREE_LIMITS.nodes} pieces and boxes.`;
  if(/children has more than \d+ nodes$/.test(msg)) return `A box holds more than ${TREE_LIMITS.children} things.`;
  if(/children must be a list with at least one node$/.test(msg)) return arErrorPath(msg).length
    ?'This box is empty. Drop a piece in it or remove it.'
    :`${AR.screen==='mediaBar'?'The bar':'The page'} is empty. Drop a piece in it.`;
  if(/must be a (column|overlay)$/.test(msg)||/\.type must be (column|overlay) at the top of a tree$/.test(msg))
    return `The outermost box on ${screen} has to be a ${arBoxName(arCatalog().root)}.`;
  if(/has both a block and a type$/.test(msg)) return 'One node is both a piece and a box.';
  return msg;
}

function arToast(text,kind='warn'){
  const el=document.getElementById('arToast');
  if(!el) return;
  el.hidden=!text;
  el.className='ar-toast '+(text?kind:'');
  el.innerHTML=text?`<span>${esc(text)}</span><button type="button" class="linkbtn" onclick="arToast(null)">Dismiss</button>`:'';
}

// Runs one edit on a copy of the tree the scope uses, giving the scope its own copy first.
// The edit is refused, with the rule it would break, when it adds a rule message the tree didn't have.
// An empty box is let through, since a new box starts out empty.
function arEdit(fn,done){
  const before=arTree();
  const work=before===undefined?clone(AR_STARTER[AR.screen]):clone(before);
  const next=fn(work);
  if(next===false) return false;
  const tree=next===undefined?work:next;
  const count=errs=>errs.map(arRuleKey).reduce((m,k)=>(m[k]=(m[k]||0)+1,m),{});
  const had=count(arErrors(before)), now=arErrors(tree);
  const seen={};
  const added=now.find(e=>{ const k=arRuleKey(e); seen[k]=(seen[k]||0)+1; return k!==AR_EMPTY_BOX&&seen[k]>(had[k]||0); });
  if(added){ arToast(`Can't do that: ${arPlain(added)}`); return false; }
  arSetTree(tree);
  arToast(null);
  if(done) done(tree);
  refresh();
  queuePersist();
  return true;
}

function arRemoveEmpty(tree,box){
  let target=box;
  while(target&&target!==tree&&arKids(target).length===0){
    const p=arFind(tree,n=>n===target);
    if(!p||!p.length) return;
    const parent=arNode(tree,p.slice(0,-1));
    arKids(parent).splice(p[p.length-1],1);
    target=parent;
  }
}

// Moves node, found at from or new when from is null, to index in the box at parentPath.
// The index counts the box's children before node leaves its old spot.
function arPut(tree,from,node,parentPath,index){
  const parent=arNode(tree,parentPath);
  if(!arIsBox(parent)) return false;
  if(from&&arWithin(parentPath,from)) return false;
  if(!Array.isArray(parent.children)) parent.children=[];
  const ref=parent.children[index];
  let oldParent=null;
  if(from){
    oldParent=arNode(tree,from.slice(0,-1));
    if(ref===node) return tree;
    arKids(oldParent).splice(from[from.length-1],1);
  }
  let at=ref===undefined?parent.children.length:parent.children.indexOf(ref);
  if(at<0) at=parent.children.length;
  parent.children.splice(at,0,node);
  if(oldParent&&oldParent!==parent) arRemoveEmpty(tree,oldParent);
  return tree;
}

// A drop or a keyboard placement. src is {block}, {box} or {path}, slot is {path,index} or {tray:true}.
function arApply(src,slot){
  if(!slot) return false;
  if(slot.tray){
    if(src.box) return false;
    const id=src.block||arBlock(arNode(arTree(),arPath(src.path)));
    if(id) return arAway(id);
    return false;
  }
  let selAfter=null;
  return arEdit(tree=>{
    let from=null, node;
    if(src.box){ node={type:src.box,children:[]}; }
    else if(src.block){ from=arFindBlock(tree,src.block); node=from?arNode(tree,from):src.block; }
    else { from=arPath(src.path); node=arNode(tree,from); }
    if(node===undefined) return false;
    if(from&&!from.length){ arToast("The outermost box stays where it is."); return false; }
    if(arPut(tree,from,node,slot.path,slot.index)===false){
      arToast(arIsBox(arNode(tree,slot.path))?"A box can't go inside itself.":"That spot isn't in a box.");
      return false;
    }
    const b=arBlock(node);
    selAfter=b?'b:'+b:'p:'+arKey(arFind(tree,n=>n===node)||[]);
    return tree;
  },()=>{ AR.sel=selAfter; });
}

// Takes a piece off the tree, so it joins the end of the page, or leaves the bar.
function arAway(id){
  return arEdit(tree=>{
    const p=arFindBlock(tree,id);
    if(!p||!p.length) return false;
    const parent=arNode(tree,p.slice(0,-1));
    arKids(parent).splice(p[p.length-1],1);
    arRemoveEmpty(tree,parent);
    return tree;
  });
}

// Takes a box away and keeps what it held in its place.
function arUnwrap(key){
  const path=arPath(key);
  if(!path.length) return false;
  return arEdit(tree=>{
    const parent=arNode(tree,path.slice(0,-1)), box=arNode(tree,path);
    arKids(parent).splice(path[path.length-1],1,...arKids(box));
    arRemoveEmpty(tree,parent);
    return tree;
  },()=>{ AR.sel=null; });
}

// Adds a piece that isn't in the tree at the end of the outermost box.
function arAdd(id){
  const tree=arTree();
  return arApply({block:id},{path:[],index:arKids(tree===undefined?AR_STARTER[AR.screen]:tree).length});
}

// Sets one option on the node at key, or removes it with undefined.
function arSetOpt(key,name,value){
  const path=arPath(key);
  arEdit(tree=>{
    let n=arNode(tree,path);
    if(n===undefined) return false;
    if(typeof n==='string'){
      n={block:n};
      if(path.length) arKids(arNode(tree,path.slice(0,-1)))[path[path.length-1]]=n; else return false;
    }
    if(value===undefined) delete n[name]; else n[name]=value;
    if(isObj(n)&&'block' in n&&Object.keys(n).length===1&&path.length) arKids(arNode(tree,path.slice(0,-1)))[path[path.length-1]]=n.block;
    return tree;
  });
}

function arSetType(key,type){
  const path=arPath(key);
  arEdit(tree=>{
    const n=arNode(tree,path);
    if(!arIsBox(n)||!path.length) return false;
    n.type=type;
    TREE_ONLY.forEach(([k,owner])=>{ if(owner!==type) delete n[k]; });
    return tree;
  });
}

function arUsePreset(key){
  const presets=AR_PRESETS[AR.screen], p=presets[key];
  if(!p) return;
  arToast(null);
  // On Global a preset also lays out Phone, unless Phone has a layout of its own that no preset put there.
  const trees=arTrees(), same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
  const phone=editScope==='global'&&(!('mobile' in trees)||Object.values(presets).some(q=>q.phone&&same(q.phone,trees.mobile)));
  if(phone&&p.phone) ST.screens={...ST.screens,[AR.screen]:{...trees,mobile:clone(p.phone)}};
  else if(phone&&'mobile' in trees) dpath(`screens.${AR.screen}.mobile`);
  arReplace(clone(editScope==='mobile'&&p.phone?p.phone:p.tree));
  setStatus(`${p.label} layout${phone&&p.phone?`, with its phone layout on Phone`:''}`,'ok');
}
function arStart(){ arReplace(clone(AR_STARTER[AR.screen])); }
function arOwnCopy(){
  const t=arTree();
  if(t===undefined||editScope==='global'||arOwn()!==undefined) return;
  arSetTree(clone(t));
  refresh(); queuePersist();
}
function arUseGlobal(){
  if(editScope!=='global') arReplace(undefined);
}
// The scope turns the media bar off itself.
function arOwnBarOff(){ return AR.screen==='mediaBar'&&layoutPicks(editScope).mediaBarMode==='off'; }
function arCanReset(){ return arOwn()!==undefined||arOwnBarOff(); }
function arReset(){
  if(!arCanReset()) return;
  if(arOwnBarOff()) dpath(`layout.${editScope}.mediaBarMode`);
  arToast(null);
  arReplace(undefined);
  setStatus('Layout reset','ok');
}

// The media bar switch is the scope's mediaBarMode. Off is "off". On takes it away, or picks Moonfin when global's is off.
function arSetBar(on){
  if(on){
    if(layoutPicks(editScope).mediaBarMode==='off') dpath(`layout.${editScope}.mediaBarMode`);
    if(arBarOff()) spath(`layout.${editScope}.mediaBarMode`,'moonfin');
  } else spath(`layout.${editScope}.mediaBarMode`,'off');
  refresh(); queuePersist();
}

// Selection is 'b:<block>' for a piece, placed or not, or 'p:<path>' for a box.
function arSelected(){
  const tree=arTree(), ids=arCatalog().ids;
  const s=AR.sel||'';
  if(s.startsWith('b:')){
    const id=s.slice(2);
    if(!ids.includes(id)) return null;
    const path=arFindBlock(tree,id);
    return {kind:'block',id,path,node:path?arNode(tree,path):undefined};
  }
  if(s.startsWith('p:')&&tree!==undefined){
    const path=arPath(s.slice(2)), node=arNode(tree,path);
    if(arIsBox(node)) return {kind:'box',path,node};
    const b=arBlock(node);
    if(ids.includes(b)) return {kind:'block',id:b,path,node};
  }
  return null;
}
function arPick(sel){
  AR.sel=sel;
  AR.place=null;
  renderArrange(true);
}
function arPickBlock(id){ arPick('b:'+id); }
function arPickBox(key){ arPick('p:'+key); }

function arSetScreen(id){
  if(id===AR.screen) return;
  AR.screen=id; AR.sel=null; AR.place=null;
  arToast(null);
  renderArrange(true);
  arrangeLiveChanged();
}
function arSetScope(scope){
  if(!LAYOUT_SCOPES.includes(scope)) return;
  editScope=scope;
  AR.place=null;
  renderArrange(true);
  renderGuided();
  arrangeLiveChanged();
}
function arSetView(v){
  AR.view=v==='live'?'live':'wire';
  AR.place=null;
  renderArrange(true);
  arrangeLiveChanged();
}
function arHideHint(){
  AR.hint=false;
  try{ localStorage.setItem(AR_HINT_KEY,'1'); }catch(e){}
  renderArrange(true);
}
function arToggleJson(){
  AR.json=!AR.json;
  try{ localStorage.setItem(AR_JSON_KEY,AR.json?'1':'0'); }catch(e){}
  renderArrange(true);
  if(!AR.json) return;
  const area=document.getElementById('arJsonText');
  area.focus();
  area.setSelectionRange(0,0);
  area.scrollTop=0;
}
function arOnJson(el){
  const text=el.value.trim();
  const msg=document.getElementById('arJsonMsg');
  let tree;
  try{ tree=text?JSON.parse(text):undefined; }catch(err){ if(msg) msg.textContent='Not valid JSON yet: '+err.message; return; }
  if(msg) msg.textContent='';
  arSetTree(tree);
  refresh(); queuePersist();
}

// Writes html into host only when it changed, keeps a slider or text box that's in use, and puts focus back.
function arPaint(host,html,force){
  if(!host||host._html===html) return;
  const a=document.activeElement, inside=a&&host.contains(a);
  if(inside&&!force&&(a.tagName==='TEXTAREA'||a.tagName==='INPUT'&&a.type!=='checkbox')) return;
  const k=inside?a.dataset.k:null;
  host.innerHTML=html;
  host._html=html;
  if(k){ const el=host.querySelector(`[data-k="${CSS.escape(k)}"]`); if(el) el.focus({preventScroll:true}); }
}

function renderArrange(force){
  if(mode!=='arrange') return;
  arPaint(document.getElementById('arPanel'),arPanelHtml(),force);
  arPaint(document.getElementById('boardBar'),arBarHtml(),force);
  arPaint(document.getElementById('arInspector'),arInspectorHtml(),force);
  arSyncJson();
  arSyncQuick();
  const wire=document.getElementById('wire');
  if(wire){
    wire.hidden=AR.view!=='wire';
    if(AR.view==='wire'){ arPaint(document.getElementById('wireFrame'),arWireHtml(),true); arFitWire(); arShowSlot(); }
  }
  renderOutlines();
}

// The pieces list and the boxes.
function arPanelHtml(){
  const cat=arCatalog(), tree=arTree();
  const placed=arPlaced(tree), off=AR.screen==='mediaBar'&&arBarOff();
  const sel=arSelected();
  const tags={edges:['At the edges',''],off:['Drag to add','add'],behind:['Behind the page',''],hidden:['Not drawn',''],end:['Joins the end','add']};
  const tagFor=id=>{
    if(placed.has(id)) return cat.required.includes(id)?['Needed','need']:[AR.screen==='mediaBar'?'On the bar':'On the page',''];
    return tree===undefined?['','']:tags[arLeftOut(id)];
  };
  const hint=AR.hint?`<section class="ar-hint" aria-labelledby="arHintH">
      <h2 id="arHintH">First time arranging a screen?</h2>
      <p>This is ${esc(arScreen().where)} for ${esc(editScope==='global'?'every device':arScopeName())}. Click a piece to change it, or drag one from the list onto the board. Switch screens or flip to Live above the board, and Undo is always there.</p>
      <button type="button" class="btn btn-p small" data-k="hint" onclick="arHideHint()">Got it</button></section>`:'';
  const pieces=cat.ids.map(id=>{
    const p=AR_PIECES[AR.screen][id], [tag,cls]=tagFor(id);
    const on=sel&&sel.kind==='block'&&sel.id===id;
    return `<li><div ${off?'role="button" aria-disabled="true"':AR_ACT} class="ar-piece${placed.has(id)?'':' loose'}" draggable="${off?'false':'true'}" data-k="piece-${id}"
      aria-pressed="${on}" ${off?'':`onclick="arPickBlock('${id}')"`} ondragstart="arDragStart(event,{block:'${id}'})" ondragend="arDragEnd()">
      <span class="ar-ic">${arIcon(p.icon,18)}</span>
      <span class="ar-pt"><span class="ar-pn">${esc(p.name)}</span><span class="ar-ps">${esc(p.short)}</span></span>
      ${tag?`<span class="ar-tag${cls?' '+cls:''}">${esc(tag)}</span>`:''}</div></li>`;
  }).join('');
  const boxes=Object.entries(AR_BOXES).map(([type,b])=>
    `<div ${off?'role="button" aria-disabled="true"':AR_ACT} class="ar-box" draggable="${off?'false':'true'}" data-k="box-${type}" ondragstart="arDragStart(event,{box:'${type}'})" ondragend="arDragEnd()"
      ${off?'':`onclick="arStartPlace({box:'${type}'})"`} title="${esc(b.what)}">${arIcon(type,18)}<span>${esc(b.name)}</span></div>`).join('');
  return `${hint}
    ${off?`<p class="ar-note">The bar is off for ${esc(arScopeName())}, so its pieces are put away.</p>`:''}
    <h2 class="ar-h" id="arPiecesH">Pieces you can show</h2>
    <ul class="ar-pieces" aria-labelledby="arPiecesH">${pieces}</ul>
    <h2 class="ar-h" id="arBoxesH">Boxes that hold pieces</h2>
    <div class="ar-boxes" role="group" aria-labelledby="arBoxesH">${boxes}</div>
    <p class="muted">No mouse? Pick a piece, press Move with the keyboard, then use the arrow keys to pick a spot on the board and Enter to place it.</p>`;
}

function arDeviceCaption(scope){
  const t=arTrees(), own=scope in t;
  if(AR.screen==='mediaBar'&&arBarOff(scope)) return ['Bar off','off'];
  if(own&&arErrors(t[scope],scope).length) return ['Breaks a rule','err'];
  if(scope==='global') return own?['For devices without their own','on']:['No layout',''];
  if(own) return ['Own layout','on'];
  return 'global' in t?["Uses Global's layout",'inherit']:['No layout',''];
}

function arBarHtml(){
  const devices=Object.entries(SCOPE_LABELS).map(([k,name])=>{
    const [cap,cls]=arDeviceCaption(k);
    return `<button type="button" class="ar-dev" data-k="dev-${k}" aria-pressed="${k===editScope}" onclick="arSetScope('${k}')"><span>${esc(name)}</span><span class="ar-cap${cls?' '+cls:''}">${esc(cap)}</span></button>`;
  }).join('');
  const screens=AR_SCREENS.map(s=>`<button type="button" data-k="scr-${s.id}" aria-pressed="${s.id===AR.screen}" onclick="arSetScreen('${s.id}')">${esc(s.label)}</button>`).join('');
  const presets=Object.entries(AR_PRESETS[AR.screen]).map(([k,p])=>`<option value="${k}">${esc(p.label)}</option>`).join('');
  return `<div class="ar-row">
      <div class="ar-devs" role="group" aria-label="Layout for">${devices}</div>
    </div>
    <div class="ar-row">
      <div class="seg" role="group" aria-label="Screen">${screens}</div>
      <div class="seg" role="group" aria-label="View"><button type="button" data-k="v-wire" aria-pressed="${AR.view==='wire'}" onclick="arSetView('wire')">Wireframe</button><button type="button" data-k="v-live" aria-pressed="${AR.view==='live'}" onclick="arSetView('live')">Live</button></div>
      <span class="grow"></span>
      <button type="button" class="btn btn-s small" data-k="json" aria-pressed="${AR.json}" aria-controls="arJson" onclick="arToggleJson()">Layout as JSON</button>
      <label class="ar-preset"><span class="sr">Start from a layout</span>
        <select data-k="preset" onchange="if(this.value){arUsePreset(this.value);this.value='';}"><option value="">Start from...</option>${presets}</select></label>
      <button type="button" class="btn btn-s small" data-k="reset" onclick="arReset()"${arCanReset()?'':' disabled'}>Reset layout</button>
    </div>`;
}

function arWireHtml(){
  const tree=arTree(), screen=AR.screen;
  if(screen==='mediaBar'&&arBarOff()){
    return `<div class="wf-page"><div class="wf-offcard">
      <strong>The media bar is off</strong>
      <span>Home's rows start at the top of the screen. The bar's layout stays in the theme, so turning it back on brings it back as it was.</span>
      <code>layout.${esc(editScope)}.mediaBarMode: off</code>
      <button type="button" class="btn btn-p small" data-k="bar-on" onclick="arSetBar(true)">Show the media bar</button></div>
      ${arHomeRows()}</div>`;
  }
  if(tree===undefined){
    const style=screen==='mediaBar'?'Media Bar Style':'details style';
    const presets=Object.entries(AR_PRESETS[screen]).map(([k,p])=>`<button type="button" class="chip" data-k="pre-${k}" onclick="arUsePreset('${k}')">${esc(p.label)}</button>`).join('');
    return `<div class="wf-page wf-empty" data-drop="empty"><div class="wf-offcard">
      <strong>${esc(arScreen().label)} has no layout yet</strong>
      <span>Without one, it's drawn in the viewer's own ${style}. Start from one of these, start with the basics, or drag a piece here.</span>
      <div class="chips">${presets}<button type="button" class="chip" data-k="pre-start" onclick="arStart()">The basics</button></div></div></div>`;
  }
  if(!arIsBox(tree)){
    return `<div class="wf-page wf-empty"><div class="wf-offcard"><strong>This layout can't be drawn</strong>
      <span>${esc(arPlain(arErrors(tree)[0]||'It has to start with a box.'))} Fix it under Layout as JSON, pick a layout to start from, or reset it.</span></div></div>`;
  }
  const errs={};
  arErrors(tree).forEach(e=>{ const k=arKey(arErrorPath(e)); (errs[k]=errs[k]||[]).push(e); });
  const body=arNodeHtml(tree,[],null,errs);
  const placed=arPlaced(tree);
  const loose=arCatalog().ids.filter(id=>!placed.has(id)&&(screen==='mediaBar'||arLeftOut(id)==='end'));
  const tray=`<div class="wf-tray" data-drop="tray"><span class="wf-tray-h">${screen==='mediaBar'
      ?'Not on the bar. Drop a piece here to take it off.'
      :'The app adds these at the end of the page, so nothing goes missing. Drop a piece here to move it to the end.'}</span>
    <div class="wf-tray-list">${loose.map(arLooseHtml).join('')||`<span class="muted">${screen==='mediaBar'?'Every piece is on the bar.':'Every piece is in the layout.'}</span>`}</div></div>`;
  if(screen==='mediaBar'){
    const h=typeof tree.height==='number'?tree.height:arBarDefault();
    const edge=side=>`<button type="button" class="wf-edge ${side}" data-k="edge-${side}" onclick="arPickBlock('arrows')" aria-label="Arrows, drawn at the edges">${arIcon('arrows',18)}</button>`;
    const edges=!placed.has('arrows')&&arLeftOut('arrows')==='edges'?edge('start')+edge('end'):'';
    return `<div class="wf-page wf-bar"><div class="wf-barbox" style="height:calc(var(--fh) * ${h})">${body}${edges}
      ${typeof tree.height==='number'?'':'<span class="wf-note">Moonfin style height</span>'}</div>${tray}${arHomeRows()}</div>`;
  }
  const backed=!placed.has('backdrop');
  const backNote=backed?'<span class="wf-note top">Backdrop: drawn behind the whole page</span>':'';
  return `<div class="wf-page"${backed?` style="${arArtCss('flat')}"`:''}>${backNote}${body}${tray}</div>`;
}

function arHomeRows(){
  return `<div class="wf-rows" aria-hidden="true">${[0,1].map(()=>`<div class="wf-rowh"></div><div class="wf-cards">${'<span></span>'.repeat(6)}</div>`).join('')}</div>`;
}

function arLooseHtml(id){
  const p=AR_PIECES[AR.screen][id], sel=AR.sel==='b:'+id;
  return `<div ${AR_ACT} class="wf-loose${sel?' sel':''}" draggable="true" data-k="loose-${id}" aria-pressed="${sel}" onclick="event.stopPropagation();arPickBlock('${id}')"
    ondragstart="arDragStart(event,{block:'${id}'})" ondragend="arDragEnd()">${arIcon(p.icon,14)}<span>${esc(p.name)}</span></div>`;
}

function arAlignCss(align,inOverlay){
  if(!align) return inOverlay?'justify-self:start;align-self:start;':'';
  const h=arAcross(align);
  const v=/^top/.test(align)?'start':/^bottom/.test(align)?'end':'center';
  if(inOverlay) return `justify-self:${h};align-self:${v};`;
  return `align-self:${h==='center'?'center':'flex-'+h};`;
}

// A stand-in picture under the darkening, so the board shows what the scrim does to art.
const AR_ART='linear-gradient(135deg,#7d9cc0 0%,#d49a6a 55%,#3b4d63 100%)';
// The darkening the way the app's scrimLayer draws it: even, from the bottom, or from the start side.
function arScrimCss(scrim,r,g,b,a){
  const c=`rgba(${r},${g},${b},${a})`, clear=`rgba(${r},${g},${b},0)`;
  if(scrim==='flat') return `linear-gradient(${c},${c})`;
  if(scrim==='bottom') return `linear-gradient(to bottom,${clear} 20%,${c} 100%)`;
  if(scrim==='start') return `linear-gradient(to right,${c} 0%,${clear} 75%)`;
  return '';
}
// Details and person pages darken in the theme's scrim color, as strong as the layout's Details blur, or the app's default of 10.
// The app skips a blur that isn't a whole number, so the board does too.
// The media bar darkens in the viewer's Overlay Color and Opacity, drawn here at their defaults, gray at 50%.
function arArtCss(scrim){
  const screen=AR.screen;
  if(!TREE_SCRIMS.includes(scrim)) scrim=(AR_BLOCK_DEFAULTS[screen]||{}).scrim||'none';
  let dark;
  if(screen==='mediaBar') dark=arScrimCss(scrim,107,114,128,0.5);
  else{
    const set=arLayoutValue('detailsScreenBlur');
    const blur=/^-?\d+$/.test(String(set))?Math.min(25,Math.max(0,Number(set))):10;
    const h=argb(ST.colors&&ST.colors.scrim), ok=/^[0-9a-f]{8}$/i.test(h);
    const ch=i=>ok?parseInt(h.slice(i,i+2),16):0;
    dark=arScrimCss(scrim,ch(2),ch(4),ch(6),(0.55+blur/25*0.3).toFixed(3));
  }
  return `background:${dark?dark+',':''}${AR_ART};`;
}

function arNodeHtml(n,path,parentType,errs){
  const key=arKey(path), inOverlay=parentType==='overlay';
  const myErrs=errs[key]||[];
  const sel=AR.sel, cat=arCatalog();
  const style=[];
  if(parentType==='row'&&isObj(n)&&Number.isInteger(n.flex)) style.push(`flex:${n.flex} 1 0;`);
  if(isObj(n)) style.push(arAlignCss(n.align,inOverlay));
  else if(inOverlay) style.push(arAlignCss(undefined,true));
  const id=arBlock(n);
  if(id!==null){
    const p=AR_PIECES[AR.screen][id];
    const known=!!p&&cat.ids.includes(id);
    const isSel=sel==='b:'+id||sel==='p:'+key;
    const fill=id==='backdrop'&&inOverlay;
    let size='';
    if(fill) size='align-self:stretch;justify-self:stretch;min-height:calc(var(--k) * 40px);';
    else if(id==='backdrop') size='aspect-ratio:16/9;';
    else if(id==='poster') size='width:calc(var(--k) * 150px);aspect-ratio:2/3;flex:none;';
    else if(known) size=`height:calc(var(--k) * ${p.h}px);`;
    else size='height:calc(var(--k) * 30px);';
    const aligned=isObj(n)&&n.align||inOverlay;
    if(known&&aligned&&!fill&&id!=='poster') size+=`width:${Math.round(p.w*100)}%;`;
    const focus=cat.focusable.includes(id), need=cat.required.includes(id);
    const opts=isObj(n)?Object.keys(n).filter(k=>k!=='block').map(k=>`${k}: ${n[k]}`).join(', '):'';
    const art=id==='backdrop'?arArtCss(isObj(n)?n.scrim:undefined):'';
    return `<div class="wn wn-block${fill?' fill':''}${art?' art':''}${isSel?' sel':''}${myErrs.length?' bad':''}${known?'':' unknown'}" style="${style.join('')}${size}${art}"
      data-path="${key}" data-block="${esc(id)}" data-k="n-${esc(id)}" draggable="true" tabindex="-1"
      onclick="event.stopPropagation();arPickBlock(this.dataset.block)" ondragstart="arDragStart(event,{path:'${key}'})" ondragend="arDragEnd()"
      title="${esc(known?p.name:id)}${myErrs.length?': '+esc(arPlain(myErrs[0])):''}">
      <span class="wn-label">${arIcon(known?p.icon:'list',14)}<span>${esc(known?p.name:id)}</span>${need?'<span class="wn-badge need">Needed</span>':''}${focus?'<span class="wn-badge">Selectable</span>':''}</span>
      ${opts?`<code class="wn-opts">${esc(opts)}</code>`:''}</div>`;
  }
  if(!arIsBox(n)){
    return `<div class="wn wn-block bad unknown" data-path="${key}" style="${style.join('')}height:calc(var(--k) * 30px)"><span class="wn-label">Not a piece or a box</span></div>`;
  }
  const type=TREE_CONTAINERS.includes(n.type)?n.type:'column';
  const gap=AR_GAPS[n.gap]!=null?AR_GAPS[n.gap]:AR_GAPS.medium;
  const kids=arKids(n);
  const isSel=sel==='p:'+key, root=!path.length;
  const own=[`--g:calc(var(--k) * ${gap}px);`];
  if(type==='grid') own.push(`--cols:${Number.isInteger(n.columns)?n.columns:2};`);
  if(type==='rail') own.push(`--iw:${typeof n.itemWidth==='number'?n.itemWidth:0.4};`);
  if(type==='overlay'&&typeof n.height==='number'&&!(root&&AR.screen==='mediaBar')) own.push(`min-height:calc(var(--fh) * ${n.height});`);
  const opts=['look','gap','surface','columns','itemWidth','height','flex','align'].filter(k=>k in n).map(k=>`${k}: ${n[k]}`).join(', ');
  return `<div class="wn wn-box wn-${type}${n.surface==='card'?' card':''}${isSel?' sel':''}${myErrs.length?' bad':''}${root?' root':''}" data-path="${key}" data-box="${type}"
    style="${style.join('')}${own.join('')}" onclick="event.stopPropagation();arPickBox('${key}')">
    <div class="wn-head" draggable="${root?'false':'true'}" ondragstart="arDragStart(event,{path:'${key}'})" ondragend="arDragEnd()" title="${esc(arBoxName(type))}${myErrs.length?': '+esc(arPlain(myErrs[0])):''}">
      ${arIcon(type,13)}<span>${esc(root?(AR.screen==='mediaBar'?'The bar':'The page'):arBoxName(type))}</span>${opts?`<code>${esc(opts)}</code>`:''}</div>
    <div class="wn-kids">${kids.map((c,i)=>arNodeHtml(c,path.concat(i),type,errs)).join('')||'<span class="wn-hole">Drop pieces here</span>'}</div></div>`;
}

function arFitWire(){
  const wire=document.getElementById('wire'), frame=document.getElementById('wireFrameBox');
  if(!wire||!frame||wire.hidden) return;
  const [dw,dh]=AR_FRAME[editScope]||AR_FRAME.global;
  const pad=24, W=wire.clientWidth-pad*2, H=wire.clientHeight-pad*2;
  if(W<=0||H<=0) return;
  const s=Math.min(W/dw,H/dh);
  frame.style.width=Math.floor(dw*s)+'px';
  frame.style.height=Math.floor(dh*s)+'px';
  frame.style.setProperty('--k',s.toFixed(4));
  frame.style.setProperty('--fh',Math.floor(dh*s)+'px');
}

// The drop slot comes from where the pointer is over the wireframe.
function arDragStart(ev,src){
  ev.stopPropagation();
  AR.drag=src;
  AR.place=null;
  // A type of its own, so a drop on a text field doesn't type anything.
  try{ ev.dataTransfer.setData('application/x-moonfin-piece','1'); ev.dataTransfer.effectAllowed='move'; }catch(e){}
  document.body.classList.add('ar-dragging');
}
function arDragEnd(){
  AR.drag=null; AR.slot=null;
  document.body.classList.remove('ar-dragging');
  arShowSlot();
  renderOutlines();
}

// The children of a box element that stand for nodes.
function arKidEls(boxEl){
  const kidsEl=boxEl.querySelector(':scope > .wn-kids');
  return kidsEl?[...kidsEl.children].filter(c=>c.dataset.path!==undefined):[];
}

function arSlotFrom(target,x,y){
  const tree=arTree();
  if(!target||!target.closest) return null;
  if(target.closest('[data-drop="tray"]')) return {tray:true};
  if(tree===undefined) return target.closest('.wf-frame')?{empty:true}:null;
  if(!arIsBox(tree)) return null;
  const el=target.closest('[data-path]');
  if(!el||!el.closest('.wf-frame')){
    return target.closest('.wf-frame')?{path:[],index:arKids(tree).length}:null;
  }
  const path=arPath(el.dataset.path);
  if(el.dataset.box===undefined||target.closest('.wn-head')&&path.length){
    const parent=path.slice(0,-1);
    return {path:parent,index:path[path.length-1]+(arAfter((arNode(tree,parent)||{}).type,x,y,el.getBoundingClientRect())?1:0)};
  }
  const type=arNode(tree,path).type, kids=arKidEls(el);
  let index=kids.length;
  if(type!=='overlay'){
    for(let i=0;i<kids.length;i++){
      const r=kids[i].getBoundingClientRect();
      const before=type==='grid'?(y<r.top||y<r.bottom&&x<r.left+r.width/2):!arAfter(type,x,y,r);
      if(before){ index=i; break; }
    }
  }
  return {path,index};
}

function arSlotOk(src,slot){
  if(!slot||!src) return false;
  // Only a piece can go to the tray, where it leaves the tree.
  if(slot.tray) return !!(src.block||src.path!==undefined&&arBlock(arNode(arTree(),arPath(src.path))));
  if(slot.empty) return true;
  if(src.path!==undefined){
    const from=arPath(src.path);
    if(!from.length||arWithin(slot.path,from)) return false;
  }
  return true;
}

// Draws the slot line, or lights up the tray or the empty page. reveal scrolls the wireframe to the slot first.
function arShowSlot(reveal){
  const line=document.getElementById('wireSlot'), frame=document.getElementById('wireFrame'), outer=document.getElementById('wireFrameBox');
  if(!line||!frame||!outer) return;
  const slot=AR.slot, src=AR.drag||(AR.place&&AR.place.src);
  frame.querySelectorAll('.drop-on').forEach(e=>e.classList.remove('drop-on'));
  line.hidden=true;
  if(!slot||!src) return;
  if(slot.tray||slot.empty){
    const zone=frame.querySelector(`[data-drop="${slot.tray?'tray':'empty'}"]`);
    if(zone) zone.classList.add('drop-on');
    return;
  }
  const boxEl=frame.querySelector(`[data-path="${arKey(slot.path)}"]`);
  if(!boxEl) return;
  const kids=arKidEls(boxEl), type=boxEl.dataset.box;
  line.classList.toggle('no',!arSlotOk(src,slot));
  const horiz=type==='row'||type==='rail';
  let r;
  if(type==='overlay'||!kids.length){
    const k=(boxEl.querySelector(':scope > .wn-kids')||boxEl).getBoundingClientRect();
    boxEl.classList.add('drop-on');
    r={left:k.left,top:k.bottom-3,width:k.width,height:3};
  } else if(slot.index<kids.length){
    const c=kids[slot.index].getBoundingClientRect();
    r=horiz?{left:c.left-3,top:c.top,width:3,height:c.height}:{left:c.left,top:c.top-3,width:c.width,height:3};
  } else {
    const c=kids[kids.length-1].getBoundingClientRect();
    r=horiz?{left:c.right,top:c.top,width:3,height:c.height}:{left:c.left,top:c.bottom,width:c.width,height:3};
  }
  if(reveal){
    const f=frame.getBoundingClientRect();
    const dy=r.top<f.top?r.top-f.top-8:r.top+r.height>f.bottom?r.top+r.height-f.bottom+8:0;
    if(dy){ frame.scrollTop+=dy; arShowSlot(false); return; }
  }
  const fr=outer.getBoundingClientRect();
  line.hidden=false;
  line.style.left=(r.left-fr.left)+'px';
  line.style.top=(r.top-fr.top)+'px';
  line.style.width=Math.max(3,r.width)+'px';
  line.style.height=Math.max(3,r.height)+'px';
}

function arOnDragOver(ev){
  const src=AR.drag||(AR.place&&AR.place.src);
  if(!src) return;
  const slot=arSlotFrom(ev.target,ev.clientX,ev.clientY);
  if(ev.type==='dragover'){
    if(!arSlotOk(src,slot)) { AR.slot=slot; arShowSlot(); return; }
    ev.preventDefault();
    try{ ev.dataTransfer.dropEffect='move'; }catch(e){}
  }
  const same=JSON.stringify(slot)===JSON.stringify(AR.slot);
  AR.slot=slot;
  if(!same) arShowSlot();
}

function arOnDrop(ev){
  const src=AR.drag;
  if(!src) return;
  ev.preventDefault();
  const slot=arSlotFrom(ev.target,ev.clientX,ev.clientY);
  arDragEnd();
  arDrop(src,slot);
}

function arDrop(src,slot){
  if(!arSlotOk(src,slot)) return false;
  if(slot.empty){
    if(src.box){ arStart(); return true; }
    arSetTree(clone(AR_STARTER[AR.screen]));
    if(src.block&&!arPlaced(arTree()).has(src.block)) return arAdd(src.block);
    AR.sel='b:'+(src.block||'');
    refresh(); queuePersist();
    return true;
  }
  return arApply(src,slot);
}

// Placing with the keyboard, or by clicking a spot after picking a box: arrows walk every slot in the tree, Enter places.
function arSlots(src){
  const tree=arTree(), out=[];
  if(!arIsBox(tree)) return out;
  const skip=src.path!==undefined?arPath(src.path):null;
  const walk=(n,path)=>{
    if(skip&&arWithin(path,skip)) return;
    const kids=arKids(n);
    for(let i=0;i<=kids.length;i++){
      out.push({path,index:i});
      if(i<kids.length&&arIsBox(kids[i])) walk(kids[i],path.concat(i));
    }
  };
  walk(tree,[]);
  return out;
}
function arStartPlace(src){
  if(AR.screen==='mediaBar'&&arBarOff()) return;
  if(arTree()===undefined){ arDrop(src,{empty:true}); return; }
  const slots=arSlots(src);
  if(!slots.length) return;
  // The view goes first, since switching it ends a placement.
  if(AR.view!=='wire') arSetView('wire');
  AR.place={src,slots,i:slots.length-1};
  AR.slot=slots[AR.place.i];
  arShowSlot(true);
  const what=src.box?arBoxName(src.box):src.block?arName(src.block):'it';
  arToast(`Placing ${what}. Use the arrow keys or the mouse to pick a spot, then press Enter or click. Escape stops.`,'info');
  const frame=document.getElementById('wireFrame');
  if(frame) frame.focus({preventScroll:true});
}
function arPlaceKey(ev){
  // The key that started the placement, and keys typed anywhere but the board, aren't for it.
  if(!AR.place||ev.defaultPrevented||!ev.target.closest||!ev.target.closest('#wire')) return false;
  const k=ev.key;
  if(k==='Escape'){ AR.place=null; AR.slot=null; arToast(null); arShowSlot(); ev.preventDefault(); return true; }
  if(k==='ArrowUp'||k==='ArrowLeft'||k==='ArrowDown'||k==='ArrowRight'){
    const d=k==='ArrowUp'||k==='ArrowLeft'?-1:1;
    AR.place.i=Math.max(0,Math.min(AR.place.slots.length-1,AR.place.i+d));
    AR.slot=AR.place.slots[AR.place.i];
    arShowSlot(true);
    ev.preventDefault(); return true;
  }
  if(k==='Enter'||k===' '){
    const {src}=AR.place, slot=AR.slot;
    AR.place=null; AR.slot=null; arToast(null);
    arDrop(src,slot);
    arShowSlot();
    ev.preventDefault(); return true;
  }
  return false;
}
function arOnWireMove(ev){
  if(!AR.place) return;
  const slot=arSlotFrom(ev.target,ev.clientX,ev.clientY);
  const key=JSON.stringify(slot);
  if(!slot||key===JSON.stringify(AR.slot)) return;
  AR.slot=slot;
  // The arrow keys carry on from the spot the mouse picked.
  const i=AR.place.slots.findIndex(s=>JSON.stringify(s)===key);
  if(i>=0) AR.place.i=i;
  arShowSlot();
}
function arOnWireClick(ev){
  if(!AR.place) return;
  ev.stopPropagation(); ev.preventDefault();
  const slot=arSlotFrom(ev.target,ev.clientX,ev.clientY)||AR.slot;
  const {src}=AR.place;
  AR.place=null; AR.slot=null; arToast(null);
  arDrop(src,slot);
  arShowSlot();
}

// The bar switch, the selected piece or box, and the rules. Quick colors and the JSON have their own sections in the inspector.
function arInspectorHtml(){
  const tree=arTree(), scope=editScope;
  const off=AR.screen==='mediaBar'&&arBarOff();
  let html='';
  if(AR.screen==='mediaBar'){
    const h=arIsBox(tree)&&typeof tree.height==='number'?tree.height:null;
    html+=`<section class="ar-sec" aria-labelledby="arBarH"><h2 id="arBarH">Home's media bar</h2>
      <label class="switch"><input type="checkbox" role="switch" data-k="bar-switch" ${off?'':'checked'} onchange="arSetBar(this.checked)">Show the media bar</label>
      ${arPickLine('mediaBarMode',scope)}
      ${off?`<p class="muted">On ${esc(scope==='global'?'every device without its own pick':arScopeName())}, Home starts with its rows. Viewers can still turn the bar back on under Settings &gt; Media Bar Style, and their choice wins.</p>`:''}
      ${!off&&arIsBox(tree)?`<div class="field"><span class="lbl" id="arBarHt">Bar height</span>
        <div class="inline"><input type="range" min="0.2" max="1" step="0.05" value="${h==null?arBarDefault():h}" aria-labelledby="arBarHt" data-k="bar-h"
          oninput="arOnSlide('','height',this,false)" onchange="arOnSlide('','height',this,true)"><output>${h==null?(arLookName(tree)?`${arLookName(tree)}'s own height`:`Moonfin style, ${Math.round(arBarDefault()*100)}% of the screen${scope==='global'?', 55% on a phone':''}`):Math.round(h*100)+'% of the screen'}</output>
          ${h==null?'':'<button type="button" class="linkbtn" data-k="bar-h-reset" onclick="arSetOpt(\'\',\'height\',undefined)">Reset</button>'}</div></div>`:''}
      ${!off&&scope!=='mobile'?arPeekHtml(scope):''}
      ${!off&&arIsBox(tree)?arLookHtml(tree):''}
    </section>`;
  }
  if(!off) html+=arSelectedHtml(tree);
  if(!off&&tree!==undefined) html+=arRulesHtml(tree);
  return html;
}

const arLookName=tree=>(AR_LOOKS.find(([v])=>arIsBox(tree)&&v===tree.look)||[])[1];
function arLookHtml(tree){
  const name=arLookName(tree);
  return arChips('Look',tree.look||'none',[['none','Its own'],...AR_LOOKS],v=>`arSetOpt('','look',${v==='none'?'undefined':arArg(v)})`,'look')
    +(name?`<p class="muted" data-k="look-note">Each piece draws the way ${esc(name)}'s bar draws it, in that bar's places and spacing, and Home sizes the bar like ${esc(name)}. A piece ${esc(name)} doesn't have draws as it does without a look.</p>`:'');
}
const AR_LOOKS=[['moonfin','Moonfin'],['makd','MakD'],['aya','Aya'],['banner','Banner']];

// A layout pick's key and value under its switch: the scope's own, Global's, or not set.
function arPickLine(key,scope){
  const own=layoutPicks(scope)[key], value=arLayoutValue(key,scope);
  const shown=own!==undefined?own:value===undefined?'not set':value+' (from Global)';
  return `<code class="ar-key">layout.${esc(scope)}.${key}: ${esc(String(shown))}</code>`;
}
// Peek Home Rows as the scope's mediaBarRowPeek pick. Reset leaves it to Global, or to the viewer.
function arPeekHtml(scope){
  const own=layoutPicks(scope).mediaBarRowPeek;
  return `<div class="inline"><label class="switch"><input type="checkbox" role="switch" data-k="bar-peek" ${arLayoutValue('mediaBarRowPeek',scope)===true?'checked':''} onchange="arSetPeek(this.checked)">Peek Home Rows</label>
      ${own===undefined?'':'<button type="button" class="linkbtn" data-k="bar-peek-reset" onclick="arSetPeek(undefined)">Reset</button>'}</div>
      ${arPickLine('mediaBarRowPeek',scope)}`;
}
function arSetPeek(on){
  if(on===undefined) dpath(`layout.${editScope}.mediaBarRowPeek`);
  else spath(`layout.${editScope}.mediaBarRowPeek`,on);
  refresh(); queuePersist();
}

// While a slider moves, its value goes straight into the tree and only its own box on the board and the preview follow.
// Letting go runs it through the rules like any other edit, and history keeps it as one step.
function arOnSlide(key,name,el,done){
  const v=Number(Number(el.value).toFixed(2));
  const out=el.parentElement.querySelector('output');
  if(out) out.textContent=Math.round(v*100)+(name==='itemWidth'?'% of the row':'% of the screen');
  if(done){ arSetOpt(key,name,v); renderArrange(true); return; }
  if(arOwn()===undefined) arOwnCopy();
  const n=arNode(arTree(),arPath(key));
  if(!arIsBox(n)) return;
  n[name]=v;
  const bar=key===''&&AR.screen==='mediaBar';
  const box=document.querySelector(bar?'#wireFrame .wf-barbox':`#wireFrame [data-path="${key}"]`);
  if(box){
    if(name==='itemWidth') box.style.setProperty('--iw',v);
    else box.style[bar?'height':'minHeight']=`calc(var(--fh) * ${v})`;
  }
  previewThemeChanged();
}

function arChips(label,cur,values,onpick,k){
  return `<div class="field"><span class="lbl" id="lbl-${k}">${esc(label)}</span><div class="chips" role="group" aria-labelledby="lbl-${k}">${values.map(([v,l])=>
    `<button type="button" class="chip opt" data-k="${k}-${esc(String(v))}" aria-pressed="${cur===v}" onclick="${onpick(v)}">${esc(l)}</button>`).join('')}</div></div>`;
}
// The nine align values as a 3 by 3 picker.
function arAlignGrid(label,lblId,cur,k,onpick){
  return `<div class="field"><span class="lbl" id="${lblId}">${esc(label)}</span>
      <div class="ar-align" role="group" aria-labelledby="${lblId}">${TREE_ALIGNS.map(v=>{
        const l=humanize(v), name=l[0]+l.slice(1).toLowerCase();
        return `<button type="button" data-k="${k}-${v}" aria-pressed="${cur===v}" aria-label="${name}" title="${name}" onclick="${onpick(v)}"></button>`;}).join('')}</div></div>`;
}
// A value written into an onclick attribute.
const arArg=v=>esc(JSON.stringify(v));

function arSelectedHtml(tree){
  const sel=arSelected(), screen=AR.screen, cat=arCatalog();
  if(tree===undefined&&!sel) return `<section class="ar-sec"><h2>Nothing to select yet</h2><p class="muted">Pick a layout to start from, or drag a piece onto the board.</p></section>`;
  if(!sel){
    if(arIsBox(tree)){ AR.sel='p:'; return arSelectedHtml(tree); }
    return '';
  }
  if(sel.kind==='block'){
    const p=AR_PIECES[screen][sel.id], placed=!!sel.path, node=sel.node;
    const parent=placed&&sel.path.length?arNode(tree,sel.path.slice(0,-1)):null, ptype=parent&&parent.type;
    const key=placed?arKey(sel.path):'';
    const need=cat.required.includes(sel.id), focus=cat.focusable.includes(sel.id);
    let opts='';
    if(placed){
      const o=isObj(node)?node:{};
      const own=(cat.options||{})[sel.id]||{};
      Object.keys(own).forEach(name=>{
        const id=name==='style'?'style_'+sel.id:name, ui=AR_OPTION_UI[id];
        if(!ui) return;
        // Aya's own slide marks are bars.
        const def=id==='style_dots'&&screen==='mediaBar'&&arIsBox(tree)&&tree.look==='aya'?'bars':AR_BLOCK_DEFAULTS[screen][id];
        const cur=o[name]!==undefined?o[name]:def;
        const pick=v=>`arSetOpt('${key}','${name}',${v===def?'undefined':arArg(v)})`;
        opts+=ui.grid?arAlignGrid(ui.label,`o-${name}-${key}`,cur,`o-${name}`,pick):arChips(ui.label,cur,ui.values,pick,`o-${name}`);
      });
      opts+=arPlaceOpts(key,o,ptype);
    }
    const left=arLeftOut(sel.id);
    const away={edges:'Take it off the bar',off:'Take it off the bar',behind:'Leave it out',hidden:'Leave it out',end:'Move it to the end of the page'}[left];
    const loose=!placed&&tree!==undefined?{
      edges:"It isn't on the bar, so the app draws it at the bar's edges.",
      off:"It isn't on the bar, and the bar doesn't add it back.",
      behind:"It isn't in the layout, so it's drawn behind the whole page.",
      hidden:"It isn't in the layout, so it isn't drawn.",
      end:"It isn't in the layout, so the app adds it at the end of the page."}[left]:'';
    return `<section class="ar-sec" aria-labelledby="arSelH">
      <p class="ar-from">${AR.view==='live'?'Selected, outlined in the live app':'Selected on the wireframe'}</p>
      <h2 id="arSelH" class="ar-title">${arIcon(p.icon,18)}${esc(p.name)}<code>${esc(sel.id)}</code></h2>
      <p>${esc(p.what)}</p>
      <div class="ar-badges">${need?'<span class="wn-badge need">Needed</span>':''}${focus?'<span class="wn-badge">Selectable</span>':''}</div>
      ${loose?`<p class="ar-note">${esc(loose)}</p>`:''}
      ${opts}
      ${need&&placed?`<div class="ar-req"><strong>${esc(arScreen().label)} needs ${esc(p.name)}</strong><span>It can't be removed. To move it, drag it to another spot or use Move with the keyboard.</span></div>`:''}
      <div class="ar-actions">
        ${placed&&!need?`<button type="button" class="btn btn-s small danger" data-k="away" onclick="arAway('${sel.id}')">${esc(away)}</button>`:''}
        ${!placed?`<button type="button" class="btn btn-s small" data-k="add" onclick="arAdd('${sel.id}')">Add to the board</button>`:''}
        <button type="button" class="btn btn-s small" data-k="kbd" onclick="arStartPlace({block:'${sel.id}'})">Move with the keyboard</button>
      </div>
      ${(p.notes||[]).length?`<ul class="ar-notes">${p.notes.map(n=>`<li>${esc(n)}</li>`).join('')}</ul>`:''}
    </section>`;
  }
  const n=sel.node, key=arKey(sel.path), root=!sel.path.length;
  const parent=root?null:arNode(tree,sel.path.slice(0,-1)), ptype=parent&&parent.type;
  const type=n.type, b=AR_BOXES[type]||{name:String(type),what:''};
  let opts='';
  if(!root) opts+=arChips('Kind of box',type,Object.entries(AR_BOXES).map(([k,v])=>[k,v.name]),v=>`arSetType('${key}',${arArg(v)})`,'type');
  // A look bar spaces its pieces its own way.
  const looked=AR.screen==='mediaBar'&&arIsBox(tree)&&tree.look;
  if(!looked) opts+=arChips('Space between',n.gap||'medium',TREE_GAPS.map(v=>[v,humanize(v)]),v=>`arSetOpt('${key}','gap',${v==='medium'?'undefined':arArg(v)})`,'gap');
  opts+=arChips('Card behind it',n.surface||'none',[['none','Off'],['card','On']],v=>`arSetOpt('${key}','surface',${v==='none'?'undefined':arArg(v)})`,'surface');
  if(type==='grid') opts+=arChips('Columns',Number.isInteger(n.columns)?n.columns:2,[[2,'2'],[3,'3'],[4,'4'],[5,'5'],[6,'6']],v=>`arSetOpt('${key}','columns',${v===2?'undefined':v})`,'cols');
  if(type==='rail'){
    const w=typeof n.itemWidth==='number'?n.itemWidth:0.4;
    opts+=`<div class="field"><span class="lbl" id="iw-${key}">Each item's width</span><div class="inline">
      <input type="range" min="0.15" max="1" step="0.05" value="${w}" aria-labelledby="iw-${key}" data-k="iw" oninput="arOnSlide('${key}','itemWidth',this,false)" onchange="arOnSlide('${key}','itemWidth',this,true)">
      <output>${Math.round(w*100)}% of the row</output>${typeof n.itemWidth==='number'?`<button type="button" class="linkbtn" data-k="iw-reset" onclick="arSetOpt('${key}','itemWidth',undefined)">Reset</button>`:''}</div></div>`;
  }
  if(type==='overlay'&&!(root&&AR.screen==='mediaBar')){
    const h=typeof n.height==='number'?n.height:null;
    opts+=`<div class="field"><span class="lbl" id="oh-${key}">Minimum height</span><div class="inline">
      <input type="range" min="0.2" max="1" step="0.05" value="${h==null?0.5:h}" aria-labelledby="oh-${key}" data-k="oh" oninput="arOnSlide('${key}','height',this,false)" onchange="arOnSlide('${key}','height',this,true)">
      <output>${h==null?'As tall as what it holds':Math.round(h*100)+'% of the screen'}</output>${h==null?'':`<button type="button" class="linkbtn" data-k="oh-reset" onclick="arSetOpt('${key}','height',undefined)">Reset</button>`}</div></div>`;
  }
  if(!root) opts+=arPlaceOpts(key,n,ptype);
  const surfaceNote=n.surface==='card'&&AR.screen==='mediaBar'?"<li>The card takes the viewer's Media Bar Overlay Color and Opacity, and fades out while a trailer plays.</li>":'';
  return `<section class="ar-sec" aria-labelledby="arSelH">
    <p class="ar-from">${AR.view==='live'?'Boxes have no outline in the live app':'Selected on the wireframe'}</p>
    <h2 id="arSelH" class="ar-title">${arIcon(type,18)}${esc(root?(AR.screen==='mediaBar'?'The bar':'The page'):b.name)}<code>${esc(type)}</code></h2>
    <p>${esc(root?(AR.screen==='mediaBar'?'The outermost box, the whole bar. It has to be a Layers box.':'The outermost box, the whole page. It has to be a Stack.'):b.what)}</p>
    ${opts}
    <div class="ar-actions">
      ${root?'':`<button type="button" class="btn btn-s small danger" data-k="unwrap" onclick="arUnwrap('${key}')">Remove the box, keep its pieces</button>
      <button type="button" class="btn btn-s small" data-k="kbd" onclick="arStartPlace({path:'${key}'})">Move with the keyboard</button>`}
    </div>
    ${surfaceNote?`<ul class="ar-notes">${surfaceNote}</ul>`:''}
  </section>`;
}

// Share of a row's width, and where it sits in its box.
function arPlaceOpts(key,o,ptype){
  let html='';
  if(ptype==='row'){
    const f=Number.isInteger(o.flex)?o.flex:1;
    html+=`<div class="field"><span class="lbl" id="fx-${key}">Share of the row</span><div class="inline stepper">
      <button type="button" class="btn btn-s small" data-k="fx-dn" aria-label="Smaller share" onclick="arSetOpt('${key}','flex',${f-1<=1?'undefined':f-1})"${f<=1?' disabled':''}>-</button>
      <output aria-labelledby="fx-${key}">${f}</output>
      <button type="button" class="btn btn-s small" data-k="fx-up" aria-label="Bigger share" onclick="arSetOpt('${key}','flex',${f+1})"${f>=12?' disabled':''}>+</button></div></div>`;
  }
  if(ptype==='overlay'){
    html+=arAlignGrid(AR.screen==='mediaBar'?'Where it sits on the bar':'Where it sits in its box',`al-${key}`,o.align||'topStart','al',
      v=>`arSetOpt('${key}','align',${v==='topStart'?'undefined':arArg(v)})`);
  } else if(ptype){
    html+=arChips('Where it sits across its box',o.align?arAcross(o.align):'',[['','Fill'],['start','Start'],['center','Center'],['end','End']],v=>`arSetOpt('${key}','align',${v?arArg(v):'undefined'})`,'alh');
  }
  return html;
}

function arRulesHtml(tree){
  const errs=arErrors(tree), st=arStats(tree), cat=arCatalog(), screen=arScreen().label;
  const placed=arPlaced(tree);
  const need=cat.required.map(id=>placed.has(id)?`Has ${arName(id)}, which ${screen} needs.`:'').filter(Boolean);
  const pct=(n,max)=>Math.min(100,Math.round(n/max*100));
  const scopeNote=editScope!=='global'&&arOwn()===undefined
    ?`<p class="ar-note">${esc(arScopeName())} uses Global's layout. Your next change here gives ${esc(arScopeName())} its own copy. <button type="button" class="linkbtn" data-k="own" onclick="arOwnCopy()">Give it its own now</button></p>`
    :editScope!=='global'?`<p class="muted">${esc(arScopeName())} has its own layout, so Global's doesn't apply here. <button type="button" class="linkbtn" data-k="use-global" onclick="arUseGlobal()">Use Global's instead</button></p>`:'';
  const liveNote=AR.view==='live'&&editScope==='global'&&arSource(PV.profile)!=='global'&&arSource(PV.profile)
    ?`<p class="ar-note">The preview is on ${esc(arScopeName(PV.profile))}, which has its own layout, so it shows that one.</p>`:'';
  return `<section class="ar-sec" aria-labelledby="arRulesH"><h2 id="arRulesH">How this layout fits the rules</h2>
    ${scopeNote}${liveNote}
    <div class="ar-meter"><span>${st.nodes} pieces and boxes, room for ${Math.max(0,TREE_LIMITS.nodes-st.nodes)} more</span><span class="bar"><span style="width:${pct(st.nodes,TREE_LIMITS.nodes)}%"></span></span><span class="max">${TREE_LIMITS.nodes} max</span></div>
    <div class="ar-meter"><span>Boxes go ${st.depth} level${st.depth===1?'':'s'} deep${st.depth===TREE_LIMITS.depth-1?', one short of the limit':''}</span><span class="bar"><span style="width:${pct(st.depth,TREE_LIMITS.depth)}%"></span></span><span class="max">${TREE_LIMITS.depth} max</span></div>
    ${errs.length?`<p class="ar-bad">The apps ignore a layout that breaks a rule and keep the screen's normal style until it's fixed.</p><ul class="ar-errs">${errs.map(e=>{
        const p=arErrorPath(e), b=arBlock(arNode(tree,p));
        return `<li><button type="button" class="linkbtn" data-k="err-${esc(arRuleKey(e))}" data-pick="${esc(b?'b:'+b:'p:'+arKey(p))}" onclick="arPick(this.dataset.pick)">${esc(arPlain(e))}</button><code>${esc(e)}</code></li>`;}).join('')}</ul>`
      :`<p class="ar-ok">${esc([...need,cat.required.length?'':'Nothing is required on this screen.','It follows every rule, so the apps can draw it.'].filter(Boolean).join(' '))}</p>`}
    <p class="muted">Saved as <code>screens.${esc(AR.screen)}.${esc(arSource()||editScope)}</code>.</p>
  </section>`;
}

function arSyncJson(){
  const box=document.getElementById('arJson');
  if(!box) return;
  box.hidden=!AR.json;
  if(!AR.json) return;
  const area=document.getElementById('arJsonText'), msg=document.getElementById('arJsonMsg');
  const tree=arOwn();
  if(document.activeElement!==area) area.value=tree===undefined?'':JSON.stringify(tree,null,2);
  const errs=tree===undefined?[]:arErrors(tree);
  if(document.activeElement!==area||!msg.textContent.startsWith('Not valid'))
    msg.textContent=tree===undefined?(arSource()?`${arScopeName()} has no layout of its own and uses Global's. Typing here gives it one.`:'No layout yet.'):errs.length?arPlain(errs[0])+(errs.length>1?` (and ${errs.length-1} more)`:''):'This layout follows every rule.';
}

// Quick colors stay in place, so a color picker that's open keeps working.
function arQuickHtml(){
  return `<h2 class="ar-h" id="arQuickH">Quick colors and looks</h2>
    <div class="ar-wells" role="group" aria-labelledby="arQuickH">${GUIDED_COLORS.map((g,i)=>
      `<label class="ar-well" title="${esc(g.name)}"><input type="color" data-quick="${i}" aria-label="${esc(g.name)}" oninput="onColorPick(${i},this)" onchange="endColorEdit()"><span>${esc(g.name)}</span></label>`).join('')}</div>
    <div class="chips" role="group" aria-label="Looks">${TOUCHES.filter(t=>t[0]!=='textGlow').map(([k,name])=>
      `<button type="button" class="chip opt" data-quick-touch="${k}" onclick="onTouch('${k}',this.getAttribute('aria-pressed')!=='true')">${esc(name)}</button>`).join('')}</div>
    <button type="button" class="linkbtn" onclick="setMode('colors')">More colors</button> <button type="button" class="linkbtn" onclick="setMode('looks')">More looks</button>`;
}
function arSyncQuick(){
  const host=document.getElementById('arQuick');
  if(!host) return;
  if(!host.firstChild) host.innerHTML=arQuickHtml();
  host.querySelectorAll('[data-quick]').forEach(el=>{
    if(document.activeElement===el) return;
    el.value=hex2rgb(colorValue(GUIDED_COLORS[Number(el.dataset.quick)])).toLowerCase();
  });
  host.querySelectorAll('[data-quick-touch]').forEach(el=>el.setAttribute('aria-pressed',String(ST[el.dataset.quickTouch]===true)));
}

function initArrange(){
  try{ AR.hint=localStorage.getItem(AR_HINT_KEY)!=='1'; AR.json=localStorage.getItem(AR_JSON_KEY)==='1'; }catch(e){}
  const wire=document.getElementById('wire');
  if(wire){
    wire.addEventListener('dragover',arOnDragOver);
    wire.addEventListener('dragenter',arOnDragOver);
    wire.addEventListener('drop',arOnDrop);
    wire.addEventListener('mousemove',arOnWireMove);
    wire.addEventListener('click',arOnWireClick,true);
    if('ResizeObserver' in window) new ResizeObserver(()=>{ arFitWire(); arShowSlot(); }).observe(wire);
  }
  const frame=document.getElementById('wireFrame');
  if(frame) frame.addEventListener('scroll',()=>arShowSlot());
  document.addEventListener('keydown',ev=>{ if(mode==='arrange') arPlaceKey(ev); });
}
