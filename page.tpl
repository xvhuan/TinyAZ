<!doctype html><html lang="zh-CN"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>字中有字 · TinyAZ · 手写版</title>
<style>
*{box-sizing:border-box}body{background:#f7f4ed;color:#22211e;margin:0;font:15px system-ui,sans-serif}main{width:min(1050px,92%);margin:4vh auto}header,.row{display:flex;align-items:center;justify-content:space-between;gap:12px}header{padding-bottom:14px;border-bottom:1px solid #25221d;font:bold 13px monospace;letter-spacing:1px}.seal{background:#b53220;color:white;padding:7px 10px}h1{font:700 clamp(28px,4vw,50px) Georgia,"Songti SC",SimSun,serif;margin:32px 0 10px}p{color:#685e52;line-height:1.6}article{display:grid;grid-template-columns:36% 1fr;gap:22px;margin:24px 0}section{min-width:0;border:1px solid #d6cdc0;padding:17px;background:#fffdf8;border-radius:12px}canvas{width:100%;aspect-ratio:1;touch-action:none;cursor:crosshair;background:linear-gradient(#dfd7c9,#dfd7c9) center/1px 100% no-repeat,linear-gradient(#dfd7c9,#dfd7c9) center/100% 1px no-repeat,#f9f6ef;border:1px solid #dfd7c9}button{font:inherit;background:#ece7dc;border:0;border-radius:6px;padding:8px 14px;cursor:pointer;color:inherit}button:hover{background:#e6d7c7}#example{background:#28251f;color:#fff}#mini{width:46px;image-rendering:pixelated;cursor:default;background:#fff}.row{margin:8px 0}.ink{background:#21231f;color:#fff9eb;border:0;padding:20px 23px}code{display:block;font:clamp(12px,1.25vw,15px)/1.6 monospace;white-space:pre-wrap;overflow-wrap:anywhere}#seeds{font:16px/1.6 SimSun,serif;color:#dcccae;word-break:break-all}#seeds span{cursor:pointer}#seeds span:hover,#seeds .on{color:white;background:#bf3c26}#seeds .on{outline:1px solid #ff8063}.ink button{background:#42443e;color:white;font-size:13px}.ink .row{margin:0 0 12px;color:#ded8cb;font:13px monospace}#top{font:bold 48px Georgia;color:#b53220}#runners{letter-spacing:7px;font:bold 23px Georgia}#detail{color:#ffe4be;border-top:1px solid #505047;margin-top:15px;padding-top:13px;font-size:14px}small{color:#716a5e}footer{font-size:13px;color:#6a6257;line-height:1.8}b{font-weight:650}@media(max-width:780px){article{grid-template-columns:1fr}canvas{display:block;max-width:345px;margin:auto}#mini{margin:0}#seeds{font-size:14px}.ink{padding:15px}header{font-size:11px}}
#plot{background:#fffdf8;cursor:default;border:none;display:block;max-width:330px;margin:auto}aside{border-top:1px solid #c4bcad;padding:20px 0;display:grid;grid-template-columns:40% 1fr;gap:18px;align-items:center}h2{font:700 24px Georgia,serif}#scores div{display:grid;grid-template-columns:1fr 1fr 1fr 1fr;padding:7px;text-align:right;border-top:1px solid #ddd6c8;font:15px monospace}#scores div:nth-child(2){color:#ac341f;font-weight:bold}#scores span:first-child{text-align:left}@media(max-width:780px){aside{grid-template-columns:1fr}}#seeds{font-size:15px}nav{display:flex;flex-wrap:wrap;gap:8px}nav button{flex:1;text-align:left;min-width:135px;border:1px solid #dcd4c8;background:transparent;font-size:14px}nav b{display:block;font:600 20px Georgia;margin-top:5px}nav .active{color:white;background:#a33120;border-color:#a33120}#seeds{font-size:14px}#scroll{max-height:460px;overflow:auto;scrollbar-width:thin}#comparison{margin-top:14px}#comparison .row{border-top:1px solid #e0d9cd;padding-top:8px}#comparison b{font:600 22px Georgia}#comparison .focus{color:#b53220}footer{margin-bottom:32px}#mini{width:38px}#pad{max-width:345px;display:block;margin:auto}#detail{line-height:1.65}button{padding:8px 12px}@media(max-width:650px){.row{gap:4px}nav button{min-width:40%}}nav small{font:10px monospace;color:inherit;opacity:.78}.tools{border-top:1px solid #ddd6c8;padding-top:10px;font-size:14px}.tools button{font-size:13px}input[type=checkbox]{accent-color:#a63021}#status{font-size:13px;line-height:1.5;color:#943524}button:disabled{opacity:.5;cursor:default}#pad{box-sizing:border-box}#mini{border:none}@media(max-width:430px){.row button{font-size:13px;padding:9px}}nav button{min-width:153px}@media(max-width:430px){nav button{min-width:44%;padding:10px;font-size:13px}}@media(max-width:920px){article{grid-template-columns:1fr}}@media(max-width:360px){.tools{font-size:12px}.row button{padding:7px 6px}}#detail{overflow-wrap:anywhere}</style>
<main><header><span><span class="seal">字中有字</span>　TinyAZ · 手写版</span><span>PYTHON / EMNIST LETTERS</span></header>
<h1>汉字里的手写字母识别器</h1>
<p>在方格里写一个英文字母。切换版本可对比预测，百分比来自 EMNIST 测试集。</p>
<nav id="tabs"></nav><article><section><canvas id="pad" width="392" height="392"></canvas>
<div class="row"><canvas id="mini" width="28" height="28"></canvas><button id="example">高横 A</button><button id="low">低横 A</button><button id="clear">清空</button></div>
<div class="row tools"><label><input id="normalize" type="checkbox" checked> 笔迹标准化</label><button id="trace" title="按截图临摹的触边样例">触边 A</button><button id="undo">撤销一笔</button></div>
<div id="status" role="status"></div><div class="row"><div><small>识别结果</small><div id="top">–</div></div><div><small>其他候选</small><div id="runners">– –</div></div></div><div id="comparison"></div></section>
<section class="ink"><div class="row"><span id="filename"></span><button id="copy">下载源码</button></div><div id="scroll"><code><span id="before"></span><span id="seeds"></span><span id="after"></span></code></div><div id="detail">点任意一组汉字，查看它对应的字母。</div></section></article>
<aside><canvas id="plot" width="660" height="660"></canvas><div><h2>离原点最远的字母胜出</h2><p>每个字母都有两个分数，分别作为横、纵坐标。把两个分数平方后相加，再开平方，就是这个点到原点的距离。红线指向第一名。</p><div id="scores"></div><small>距离只用来排名，不代表概率。</small></div></aside><footer>手写板默认先调整宽高与重心，再按笔画覆盖面积缩放。小图显示实际输入。「触边 A」按截图临摹，用于复测缩放效果。关闭标准化可对比原版。<br>每张卡片的百分比均为该版本在 EMNIST Letters 官方 20,800 张测试图片上的首选准确率。测试集每类 800 张，手写板表现受笔迹和缩放影响。<br>下载的 Python 源码含推理和权重，手写板预处理另由本页完成。源码按 GBK 原始字节计量，运行需要 NumPy。请提供 28×28 黑底亮字灰度数组 X。输出 p 从 0 到 25。</footer></main>
<script>
const models=MODELS, $=id=>document.getElementById(id),pad=$('pad'),ctx=pad.getContext('2d'),mini=$('mini').getContext('2d')
const letter=i=>String.fromCharCode(65+i)
let labels=[],index=0,input=null,edge=false,historyInk=[]
models.forEach((m,i)=>{
 const [prefix,word,suffix]=m.src.split("'")
 Object.assign(m,{prefix,word,suffix})
 const make=v=>Array.from(word,c=>Array.from({length:m.L},(_,j)=>Math.sin(c.charCodeAt(0)*(j+1)**3*v))).flat()
 m.a=make(1);m.b=make(1.1)
 let b=document.createElement('button');b.innerHTML=m.label+' · '+m.size.toLocaleString('en-US')+' B<b>'+m.accuracy+' <small>EMNIST</small></b>';b.onclick=()=>switchTo(i);$('tabs').append(b)
})
function switchTo(i){
 index=i
 let m=models[i]
 document.querySelectorAll('nav button').forEach((e,j)=>e.classList.toggle('active',i===j))
 $('filename').textContent=m.file+' / GBK'
 $('before').textContent=m.prefix+"'";$('after').textContent="'"+m.suffix
 $('seeds').replaceChildren()
 labels=Array.from({length:26},(_,i)=>{let e=document.createElement('span');e.textContent=m.word.slice(i*m.g,(i+1)*m.g);e.onclick=()=>select(i);e.title=letter(i);$('seeds').append(e);return e})
 $('scroll').scrollTop=0;show(input)
}
function select(i){
 let m=models[index]
 labels.forEach((e,k)=>e.classList.toggle('on',k===i))
 $('detail').textContent=i<0?m.word.length+' 个汉字，每个字母占 '+m.g+' 个。点一组汉字查看对应字母。':letter(i)+'　'+labels[i].textContent+'　→　两组各 '+m.n*m.n*m.d+' 个有效权重'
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
 c.strokeStyle='#dcd6c9';c.lineWidth=2;c.beginPath()
 for(const r of [96,192,288]){c.moveTo(330+r,330);c.arc(330,330,r,0,Math.PI*2)}
 c.moveTo(16,330);c.lineTo(644,330);c.moveTo(330,16);c.lineTo(330,644);c.stroke()
 $('scores').innerHTML='<div><span>字母</span><span>横坐标</span><span>纵坐标</span><span>距离</span></div>'+pts.slice(0,3).map(p=>'<div><span>'+letter(p[3])+'</span>'+p.slice(0,3).map(v=>'<span>'+v.toFixed(1)+'</span>').join('')+'</div>').join('')
 if(!pts.length){c.fillStyle='#81796e';c.textAlign='center';c.font='28px sans-serif';c.fillText('请先写一个字母',330,296);return}
 let scale=283/Math.max(1e-8,pts[0][2])
 for(let i=25;i>=0;i--){
 const [a,b,m,k]=pts[i],x=330+a*scale,y=330-b*scale
 c.fillStyle=i===0?'#b53220':i<3?'#24251e':'#a9a395'
 if(!i){c.strokeStyle=c.fillStyle;c.lineWidth=4;c.beginPath();c.moveTo(330,330);c.lineTo(x,y);c.stroke()}
 c.beginPath();c.arc(x,y,i<3?9:6,0,Math.PI*2);c.fill()
 if(i<3){c.font='bold 32px Georgia';c.textAlign=x>570?'right':'left';c.fillText(letter(k),x+(x>570?-14:14),y-10)}
 }
}
function show(x){
 input=x;let a=x?classify(x):[]
 plot(x?last:[])
 $('comparison').innerHTML=models.map((m,i)=>'<div class="row '+(i===index?'focus':'')+'"><span>'+m.label+' · '+m.size.toLocaleString('en-US')+' B</span><b>'+(x?letter(classify(x,i)[0]):'–')+'</b></div>').join('')
 select(x?a[0]:-1)
 $('top').textContent=x?letter(a[0]):'–'
 const close=x&&last[0][2]-last[1][2]<.06*last[0][2]
 $('status').textContent=(x&&edge?'笔迹碰到了边界，部分笔画可能被截断。':'')+(close?'前两名分数接近，可对照其他候选。':'')
 $('undo').disabled=!historyInk.length
 $('runners').textContent=x?letter(a[1])+' '+letter(a[2]):'– –'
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
 for(let i=0;i<784;i++)pix.data.set([23,61,51,x[i]],i*4)
 mini.putImageData(pix,0,0)
 show(x)
}
$('normalize').onchange=run
$('undo').onclick=()=>{if(historyInk.length){ctx.putImageData(historyInk.pop(),0,0);run()}}
ctx.lineCap=ctx.lineJoin='round';ctx.lineWidth=34;ctx.strokeStyle='#173d33'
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
</script></html>
