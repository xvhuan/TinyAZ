const $=id=>document.getElementById(id),pad=$('pad'),ctx=pad.getContext('2d'),mini=$('mini').getContext('2d')
const letter=i=>String.fromCharCode(65+i)
const project=createGlobe($('earth'))
const languageKey='tinyaz.language'
const translations=Array.from(document.querySelectorAll('[data-en]'),node=>[node,node.textContent])
const englishNames={'Hanzi20.py':'Compact','Hanzi1500.py':'Balanced','HanziPlus.py':'High accuracy','Hanzi14.py':'Under 1 KiB','v3.py':'Previous'}
function browserLanguage(){
 const preferences=navigator.languages?.length?navigator.languages:[navigator.language]
 const match=preferences.find(tag=>/^(zh|en)(-|$)/i.test(tag))
 return /^zh/i.test(match)?'zh-CN':'en'
}
function savedLanguage(){
 try{
  const saved=localStorage.getItem(languageKey)
  if(saved==='en'||saved==='zh-CN')return saved
 }catch(error){if(error.name!=='SecurityError')throw error}
 return null
}
let preference=savedLanguage()
let language=preference||browserLanguage()
const text=(chinese,english)=>language==='en'?english:chinese
const modelName=model=>text(model.label,englishNames[model.file])+' · '+model.size.toLocaleString('en-US')+'\u00a0B'
function localize(){
 document.documentElement.lang=language
 document.title=text('字中有字 · TinyAZ · 手写版','TinyAZ · Handwriting')
 translations.forEach(([node,chinese])=>node.textContent=text(chinese,node.dataset.en))
 $('switchText').textContent=text('English','中文')
 $('switchText').lang=text('en','zh-CN')
 $('language').lang=text('en','zh-CN')
 $('trace').title=text('按截图临摹的触边样例','An A traced from an example that touches the edge')
 $('example').title=text('高横 A','A with a high crossbar')
 $('low').title=text('低横 A','A with a low crossbar')
 $('pad').setAttribute('aria-label',text('手写区','Drawing pad'))
 $('plot').setAttribute('aria-label',text('字母得分图','Letter scores'))
 document.querySelectorAll('#tabs button').forEach((button,idx)=>button.firstChild.nodeValue=modelName(models[idx]))
 document.querySelectorAll('#comparison span').forEach((node,idx)=>node.textContent=modelName(models[idx]))
 plot(input?last:[])
 describe(labels.findIndex(node=>node.classList.contains('on')))
 showStatus()
}
$('language').onclick=()=>{
 preference=language=text('en','zh-CN')
 localize()
 try{localStorage.setItem(languageKey,language)}
 catch(error){if(!['SecurityError','QuotaExceededError'].includes(error.name))throw error}
}
window.addEventListener('languagechange',()=>{
 if(!preference){language=browserLanguage();localize()}
})
let labels=[],index=0,input=null,edge=false,historyInk=[]
models.forEach((m,i)=>{
 const [prefix,word,suffix]=m.src.split("'")
 Object.assign(m,{prefix,word,suffix})
 const make=v=>Array.from(word,c=>Array.from({length:m.L},(_,j)=>Math.sin(c.charCodeAt(0)*(j+1)**3*v))).flat()
 m.a=make(1);m.b=make(1.1)
 let b=document.createElement('button');b.innerHTML=modelName(m)+'<b>'+m.accuracy+' <small>EMNIST</small></b>';b.onclick=()=>switchTo(i);$('tabs').append(b)
})
function switchTo(i){
 index=i
 let m=models[i]
 document.querySelectorAll('.count').forEach(el=>el.textContent=m.word.length)
 $('accuracy').textContent=m.accuracy
 $('bytes').textContent=m.size.toLocaleString('en-US')+' B'
 document.querySelectorAll('nav button').forEach((button,idx)=>{
  button.classList.toggle('active',i===idx)
  button.setAttribute('aria-pressed',String(i===idx))
 })
 $('filename').textContent=m.file+' / GBK'
 $('before').textContent=m.prefix+"'";$('after').textContent="'"+m.suffix
 $('seeds').replaceChildren()
 labels=Array.from({length:26},(_,i)=>{let e=document.createElement('span');e.textContent=m.word.slice(i*m.g,(i+1)*m.g);e.onclick=()=>select(i);e.title=letter(i);$('seeds').append(e);return e})
 $('scroll').scrollTop=0;show(input)
}
function describe(i){
 let m=models[index]
 const count=m.n*m.n*m.d
 $('detail').textContent=i<0
  ?text(m.word.length+' 个汉字，每个字母占 '+m.g+' 个。点一组汉字查看对应字母。',m.word.length+' Chinese characters, '+m.g+' per letter. Select a group to see its letter.')
  :letter(i)+'　'+labels[i].textContent+'　→　'+text('两组各 '+count+' 个有效权重','Two sets of '+count+' weights')
}
function select(i){
 labels.forEach((e,k)=>e.classList.toggle('on',k===i))
 describe(i)
 if(i>=0){let e=labels[i],box=$('scroll');box.scrollTop+=e.getBoundingClientRect().top-box.getBoundingClientRect().top-130}
}
$('copy').onclick=()=>{let a=document.createElement('a'),m=models[index];a.download=m.file;a.href='data:application/octet-stream;base64,'+m.raw;a.click()}
function classify(x,id=index){
 const m=models[id],{n,d,step,offset,sharp,p,pg,g,L}=m
 let f=new Float64Array(n*n*d),radius=1/sharp
 for(let i=0;i<784;i++){
 let r=i/28|0,c=i%28,dx=(x[i+(c<27)]-x[i-(c>0)])/(c&&c<27?2:1),dy=(x[i+28*(r<27)]-x[i-(r>0)*28])/(r&&r<27?2:1)
 let u=(r-offset)/step,v=(c-offset)/step
 for(let a=0;a<n;a++)for(let b=0;b<n;b++){
 let q=Math.max(0,1-Math.abs(u-a)*sharp)*Math.max(0,1-Math.abs(v-b)*sharp)
 if(!q)continue
 for(let k=0;k<d;k++){
 let t=k*2*Math.PI/d
 f[(b*n+a)*d+k]+=q*Math.max(0,dx*Math.cos(t)+dy*Math.sin(t))**pg
 }}}
 f=f.map(v=>v**p)
 let mean=f.reduce((a,b)=>a+b,0)/f.length
 let points=labels.map((_,i)=>{
 let first=f.reduce((a,b,j)=>a+(b-mean)*m.a[i*g*L+j],0)
 let second=f.reduce((a,b,j)=>a+(b-mean)*m.b[i*g*L+j],0)
 return [first,second,Math.hypot(first,second),i]})
 points.sort((a,b)=>b[2]-a[2])
 if(id===index)last=points
 return points.map(p=>p[3])
}
let last=[]
function plot(pts){
 const c=$('plot').getContext('2d')
 c.clearRect(0,0,660,660)
 c.strokeStyle='#343941';c.lineWidth=2;c.beginPath()
 for(const r of [96,192,288]){c.moveTo(330+r,330);c.arc(330,330,r,0,Math.PI*2)}
 c.moveTo(16,330);c.lineTo(644,330);c.moveTo(330,16);c.lineTo(330,644);c.stroke()
 const columns=text(['字母','横坐标','纵坐标','距离'],['Letter','X','Y','Distance'])
 $('scores').innerHTML='<div>'+columns.map(label=>'<span>'+label+'</span>').join('')+'</div>'+pts.slice(0,3).map(p=>'<div><span>'+letter(p[3])+'</span>'+p.slice(0,3).map(v=>'<span>'+v.toFixed(1)+'</span>').join('')+'</div>').join('')
 if(!pts.length){c.fillStyle='#bdc3cd';c.textAlign='center';c.font='28px sans-serif';c.fillText(text('请先写一个字母','Draw a letter to see its scores'),330,296);return}
 let scale=283/Math.max(1e-8,pts[0][2])
 for(let i=25;i>=0;i--){
 const [a,b,m,k]=pts[i],x=330+a*scale,y=330-b*scale
 c.fillStyle=i===0?'#ffffff':i<3?'#bac7db':'#747985'
 if(!i){c.strokeStyle=c.fillStyle;c.lineWidth=4;c.beginPath();c.moveTo(330,330);c.lineTo(x,y);c.stroke()}
 c.beginPath();c.arc(x,y,i<3?9:6,0,Math.PI*2);c.fill()
 }
 const dots=pts.map(([real,imag])=>[330+real*scale,330-imag*scale])
 const placed=[]
 c.font='bold 32px Georgia';c.textAlign='center';c.textBaseline='middle'
 for(let rank=0;rank<3;rank++){
  const id=pts[rank][3]
  const [cx,cy]=dots[rank]
  let best=Infinity,position
  for(const radius of [39,61,85,111]){
   for(let step=0;step<12;step++){
    const angle=step*Math.PI/6
    const left=cx+radius*Math.cos(angle),top=cy+radius*Math.sin(angle)
    if(left<22||left>638||top<22||top>638)continue
    const nearDot=dots.some(([dx,dy])=>Math.hypot(dx-left,dy-top)<32)
    const crowded=placed.some(([dx,dy])=>Math.hypot(dx-left,dy-top)<65)
    const cost=radius+(crowded?500:0)+(nearDot?120:0)
    if(cost<best){best=cost;position=[left,top]}
   }
  }
  placed.push(position)
  c.strokeStyle='#090a0c';c.lineWidth=6
  c.fillStyle=rank?'#bac7db':'white'
  c.strokeText(letter(id),...position)
  c.fillText(letter(id),...position)
 }
 c.textBaseline='alphabetic'
}
function show(x){
 input=x;let a=x?classify(x):[]
 plot(x?last:[])
 $('comparison').innerHTML=models.map((m,i)=>'<div class="row '+(i===index?'focus':'')+'"><span>'+modelName(m)+'</span><b>'+(x?letter(classify(x,i)[0]):'–')+'</b></div>').join('')
 select(x?a[0]:-1)
 $('top').textContent=x?letter(a[0]):'–'
 document.querySelector('.hero').classList.toggle('active-ink',Boolean(x))
 project(x?letter(a[0]):'',x?labels[a[0]].textContent:models[index].word)
 showStatus()
 $('undo').disabled=!historyInk.length
 $('runners').textContent=x?letter(a[1])+' '+letter(a[2]):'– –'
}
function showStatus(){
 const close=input&&last[0][2]-last[1][2]<.06*last[0][2]
 $('status').textContent=[
  input&&edge&&text('笔迹碰到了边界，部分笔画可能被截断。','Your drawing touches the edge. Some strokes may be clipped.'),
  close&&text('前两名分数接近，可对照其他候选。','The top two scores are close. Check the other guesses.')
 ].filter(Boolean).join(text('',' '))
}
function reset(){historyInk=[];edge=false;ctx.clearRect(0,0,392,392);mini.clearRect(0,0,28,28);show()}
function original(){
 let m=ctx.getImageData(0,0,392,392).data,l=392,t=392,r=0,b=0
 for(let i=0;i<392*392;i++)if(m[4*i+3]){let x=i%392,y=i/392|0;l=Math.min(l,x);r=Math.max(r,x);t=Math.min(t,y);b=Math.max(b,y)}
 if(r<l)return reset()
 let z=21/Math.max(r-l+1,b-t+1),w=(r-l+1)*z,h=(b-t+1)*z
 mini.clearRect(0,0,28,28);mini.imageSmoothingQuality='high';mini.drawImage(pad,l,t,r-l+1,b-t+1,(28-w)/2,(28-h)/2,w,h)
 show(mini.getImageData(0,0,28,28).data.filter((_,i)=>i%4===3))
}
function measure(){
 const N=392,M=N+1,d=ctx.getImageData(0,0,N,N).data,table=new Float64Array(M*M)
 let l=N,t=N,r=0,b=0,mx=0,my=0,mass=0
 for(let y=0;y<N;y++){
  let sum=0
  for(let x=0;x<N;x++){
    const v=d[(y*N+x)*4+3]
    sum+=v;table[(y+1)*M+x+1]=table[y*M+x+1]+sum
    if(v>=60){l=Math.min(x,l);r=Math.max(x+1,r);t=Math.min(y,t);b=Math.max(y+1,b);mx+=v*(x+.5);my+=v*(y+.5);mass+=v}
  }
 }
 if(!mass)return null
 function area(x,y){
  x=Math.min(N,Math.max(0,x));y=Math.min(N,Math.max(0,y))
  let a=Math.min(N-1,Math.floor(x)),b=Math.min(N-1,Math.floor(y)),u=x-a,v=y-b,i=b*M+a
  return (table[i]*(1-u)+table[i+1]*u)*(1-v)+(table[i+M]*(1-u)+table[i+M+1]*u)*v
 }
 return {w:r-l,h:b-t,x:(l+r)/2,y:(t+b)/2,mx:mx/mass,my:my/mass,area}
}
function sample(box,size=20,aspect=.3,center=.3,dx=0,dy=0){
 const {w,h,x,y,mx,my,area}=box, z=Math.max(w,h)/size
 const sx=z*(w>h?1:Math.max(.79,(w/h)**aspect)),sy=z*(h>w?1:Math.max(.79,(h/w)**aspect))
 const ox=x+(mx-x)*center-(14+dx)*sx,oy=y+(my-y)*center-(14+dy)*sy
 let out=new Uint8ClampedArray(784),prev=new Float64Array(29)
 for(let i=0;i<=28;i++){
  let last=0
  for(let j=0;j<=28;j++){
   let cur=area(ox+j*sx,oy+i*sy),strip=cur-prev[j]
   if(i&&j)out[(i-1)*28+j-1]=(strip-last)/(sx*sy)
   last=strip;prev[j]=cur
  }
 }
 return out
}

function run(){
 const box=measure()
 if(!box){reset();return}
 edge=box.x-box.w/2<=0||box.x+box.w/2>=392||box.y-box.h/2<=0||box.y+box.h/2>=392
 if(!$('normalize').checked){original();return}
 const x=sample(box,20,.5,.38)
 let pix=mini.createImageData(28,28)
 for(let i=0;i<784;i++)pix.data.set([237,242,255,x[i]],i*4)
 mini.putImageData(pix,0,0)
 show(x)
}
$('normalize').onchange=run
$('undo').onclick=()=>{if(historyInk.length){ctx.putImageData(historyInk.pop(),0,0);run()}}
ctx.lineCap=ctx.lineJoin='round';ctx.lineWidth=34;ctx.strokeStyle='#f1f3fa'
function pos(e){let a=pad.getBoundingClientRect();return [(e.clientX-a.left)*392/a.width,(e.clientY-a.top)*392/a.height]}
let active=null
pad.onpointerdown=e=>{
 if(active!==null||e.button!==0)return
 active=e.pointerId;pad.setPointerCapture(active)
 historyInk.push(ctx.getImageData(0,0,392,392))
 if(historyInk.length>20)historyInk.shift()
 let [x,y]=pos(e)
 ctx.beginPath();ctx.moveTo(x,y);ctx.lineTo(x+.01,y);ctx.stroke()
}
pad.onpointermove=e=>{if(e.pointerId===active){ctx.lineTo(...pos(e));ctx.stroke()}}
pad.onpointerup=pad.onpointercancel=pad.onlostpointercapture=e=>{
 if(active!==e.pointerId)return
 if(e.type==='pointerup'){ctx.lineTo(...pos(e));ctx.stroke()}
 active=null;run()
}
$('clear').onclick=reset
$('low').onclick=()=>{reset();ctx.beginPath();ctx.moveTo(90,336);ctx.lineTo(196,52);ctx.lineTo(302,336);ctx.moveTo(130,230);ctx.lineTo(262,230);ctx.stroke();run()}
$('example').onclick=()=>{reset();ctx.beginPath();ctx.moveTo(90,336);ctx.lineTo(196,52);ctx.lineTo(302,336);ctx.moveTo(148,180);ctx.lineTo(244,180);ctx.stroke();run()}
$('trace').onclick=()=>{
 reset()
 ctx.save()
 ctx.scale(392/420,392/420)
 ctx.translate(-84,-176)
 ctx.lineWidth=32*420/392
 for(const points of [[[168,535],[171,509],[181,466],[194,411],[210,346],[217,309],[218,296],[232,307],[250,349],[276,397],[305,457],[332,523],[359,601]],[[196,441],[230,441],[270,439],[308,435]]]){
  historyInk.push(ctx.getImageData(0,0,392,392))
  ctx.beginPath();ctx.moveTo(...points[0])
  for(const p of points.slice(1))ctx.lineTo(...p)
  ctx.stroke()
 }
 ctx.restore();run()
}
switchTo(1)
localize()
