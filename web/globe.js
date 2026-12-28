function createGlobe(canvas) {
 const land=LAND_MASK
 const surface=canvas.getContext('2d')
 const reduced=matchMedia('(prefers-reduced-motion: reduce)')
 const turn=Math.PI*2
 const {sin,cos,sqrt,exp}=Math
 let seed=598
 const rand=()=>((seed=Math.imul(1664525,seed)+1013904223>>>0)/4294967296)
 const sites=[]
 for(let row=0;row<256;row+=1.5){
  const latitude=(row/256-.5)*Math.PI
  const radius=cos(latitude)
  const segments=Math.round(341*radius)
  const coastline=land[Math.floor(row)]
  for(let col=0;col<segments;col++){
   const xcoord=col/segments*512
   let inside=false
   for(let slot=0;slot<coastline.length;slot+=2){
    if(coastline[slot]<=xcoord&&xcoord<coastline[slot+1]){inside=true;break}
   }
   if(inside)sites.push({angle:(xcoord/512-.5)*turn,height:sin(latitude),radius,light:rand()**2,icon:Math.floor(rand()*10),phase:rand()*turn})
  }
 }
 const dust=Array.from({length:1100},()=>[rand()*1160-580,rand()*960-480,rand()**4])
 const trails=Array.from({length:11},(_,idx)=>({start:idx*.348-1.53,latitude:rand()*1.39-.38,delta:rand()*1.67+.44,speed:.055+rand()*.076,phase:rand()}))
 const sprites=document.createElement('canvas')
 sprites.width=32*10;sprites.height=32
 const brush=sprites.getContext('2d')
 brush.textAlign='center';brush.textBaseline='middle';brush.fillStyle='white'
 for(const [idx,mark] of Array.from('••▪+○×◇').entries()){
  brush.font='28px sans-serif'
  brush.fillText(mark,idx*32+16,17)
 }
 const light=document.createElement('canvas')
 light.width=light.height=128
 const rays=light.getContext('2d')
 const glow=rays.createRadialGradient(64,64,0,64,64,64)
 for(const [pos,opacity] of [[0,1],[.045,.98],[.11,.38],[.37,.09],[1,0]])glow.addColorStop(pos,'rgba(241,247,255,'+opacity+')')
 rays.fillStyle=glow;rays.fillRect(0,0,128,128)
 function glint(horizontal,vertical,size){
  surface.drawImage(light,horizontal-size/2,vertical-size/2,size,size)
  surface.drawImage(light,horizontal-size,vertical-1,size*2,2)
  surface.drawImage(light,horizontal-1,vertical-size*.45,2,size*.9)
 }
 const glyph=document.createElement('canvas')
 glyph.width=glyph.height=128
 const raster=glyph.getContext('2d',{willReadFrequently:true})
 const glyphs=new Map()
 const positions=new Float32Array(sites.length*2).fill(NaN)
 const origin=positions.slice()
 let target=[],word='',progress=1,focus=0,startFocus=0,pending=null
 let visible=false,request=0,previous=0,age=0
 let width=0,height=0
 function destination(letter){
  if(glyphs.has(letter))return glyphs.get(letter)
  raster.clearRect(0,0,128,128)
  raster.fillStyle='white';raster.textAlign='center';raster.font='bold 119px Arial, sans-serif'
  raster.fillText(letter,64,106,115)
  const alpha=raster.getImageData(0,0,128,128).data
  const result=[]
  for(let idx=0;idx<16384;idx++)if(alpha[idx*4+3]>128)result.push([((idx%128)-64)*4.5,(Math.floor(idx/128)-64)*4.5])
  glyphs.set(letter,result)
  return result
 }
 function update(next,weights){
  pending={next,weights}
  wake()
 }
 function begin({next,weights}){
  origin.set(positions)
  startFocus=focus
  progress=0
  target=next?destination(next):[]
  if(word!==weights){
   word=weights
   brush.clearRect(224,0,96,32);brush.font='25px sans-serif'
   for(let idx=0;idx<3;idx++)brush.fillText(word[idx]||'·',240+idx*32,17)
  }
 }
 function render(){
  surface.setTransform(width/1000,0,0,width/1000,width/2,height/2)
  surface.clearRect(-501,-501,1002,1002)
  const mix=progress*progress*(3-2*progress)
  focus=startFocus+((target.length?1:0)-startFocus)*mix
  const pulse=sin(mix*Math.PI)
  const radius=365
  const spin=1.43+age*.066
  const tilt=.46+.085*sin(age*.17)
  const ct=cos(tilt),st=sin(tilt)
  const roll=-.235+.07*cos(age*.12),cr=cos(roll),sr=sin(roll)
  surface.fillStyle='#e0e8f8'
  for(const [horizontal,vertical,shine] of dust){
   surface.globalAlpha=shine*.54
   surface.fillRect(horizontal,vertical,1.9,1.9)
  }
  surface.globalAlpha=1
  const haze=surface.createRadialGradient(0,0,200,0,0,424)
  haze.addColorStop(0,'rgba(190,218,255,0)')
  haze.addColorStop(.655,'rgba(192,213,255,.038)')
  haze.addColorStop(.738,'rgba(212,225,255,.093)')
  haze.addColorStop(.76,'rgba(189,214,255,.035)')
  haze.addColorStop(1,'rgba(168,209,255,0)')
  surface.fillStyle=haze;surface.fillRect(-430,-430,860,860)
  surface.lineWidth=.95
  for(const [offset,opacity] of [[0,.48],[5,.13],[28,.07]]){
   surface.strokeStyle='rgba(225,237,255,'+opacity+')'
   surface.beginPath();surface.arc(0,0,radius+offset,0,turn);surface.stroke()
  }
  const flare=age*.96
  for(let idx=0;idx<sites.length;idx++){
   const site=sites[idx]
   const yaw=site.angle-spin
   const depth=site.radius*cos(yaw)
   const forward=depth*ct+site.height*st
   if(forward<0){positions[idx*2]=NaN;continue}
   const side=site.radius*sin(yaw)
   const vert=depth*st-site.height*ct
   let horizontal=(side*cr-vert*sr)*radius
   let vertical=(vert*cr+side*sr)*radius
   const alpha=(.22+site.light*.94)*(.77+.23*cos(flare+site.phase))*(.66+.33*forward)
   let size=(site.icon<7?6.6:8.8)*(.56+.44*forward)
   const nearby=idx%5!==0
   if(nearby){
    if(target.length){
     const point=target[(idx*541)%target.length]
     horizontal=point[0]
     vertical=point[1]
    }
    if(progress<1&&Number.isFinite(origin[idx*2])){
     const drift=pulse*(54+site.light*100)
     horizontal+=(origin[idx*2]-horizontal)*(1-mix)+drift*cos(site.phase)
     vertical+=(origin[idx*2+1]-vertical)*(1-mix)+drift*sin(site.phase)
    }
    positions[idx*2]=horizontal
    positions[idx*2+1]=vertical
    size+=focus*3
   }
   surface.globalAlpha=Math.min(1,alpha*(nearby?1+focus:1-.84*focus))
   surface.drawImage(sprites,site.icon*32,0,32,32,horizontal-size/2,vertical-size/2,size,size)
   if(site.light>.991&&sin(age*.93+site.phase)>.65)glint(horizontal,vertical,20+site.phase*6)
  }
  surface.globalAlpha=1
  surface.strokeStyle='rgba(210,224,245,.29)'
  for(const trail of trails){
   surface.beginPath()
   let start=true
   const peak=(age*trail.speed+trail.phase)%1
   for(let step=0;step<=100;step++){
    const phase=step/100
    const longitude=trail.start+phase*trail.delta-age*.041
    const latitude=trail.latitude+.33*sin(phase*3.12+trail.phase*6.2)
    const depth=cos(longitude)*cos(latitude)
    const rise=sin(latitude)
    const forward=depth*ct+rise*st
    const altitude=radius*(1+(.075+.24*trail.phase)*sin(Math.PI*phase))
    if(forward<0&&altitude*sqrt(Math.max(0,1-forward*forward))<radius){start=true;continue}
    const side=sin(longitude)*cos(latitude),vert=depth*st-rise*ct
    const horizontal=(side*cr-vert*sr)*altitude,vertical=(vert*cr+side*sr)*altitude
    if(start)surface.moveTo(horizontal,vertical)
    else surface.lineTo(horizontal,vertical)
    start=false
    if(step===Math.round(peak*100)||step===0||step===100)glint(horizontal,vertical,step===0||step===100?29:58)
   }
   surface.globalAlpha=.94-.77*focus;surface.stroke();surface.globalAlpha=1
  }
  if(focus&&target.length){
   surface.globalAlpha=mix*.82
   const size=Math.max(20,Math.round(13500/canvas.clientWidth))
   const fit=Math.floor(403/size)
   surface.fillStyle='#f5f8ff';surface.font=size+'px monospace,sans-serif';surface.textAlign='center'
   surface.fillText(word.length>fit?word.slice(0,fit-1)+'…':word,0,276,416)
   surface.globalAlpha=1
  }
 }
 function animate(now){
  request=0
  if(!visible||document.hidden)return
  const elapsed=Math.max(0,now-previous)
  if(reduced.matches||elapsed>=32){
   previous=now
   const seconds=Math.min(.06,elapsed*.001)
   if(!reduced.matches)age+=seconds
   if(pending){begin(pending);pending=null}
   progress=reduced.matches?1:Math.min(1,progress+seconds/.62)
   render()
  }
  if(!reduced.matches)wake()
 }
 function wake(){
  if(!request&&visible&&!document.hidden)request=requestAnimationFrame(animate)
 }
 new ResizeObserver(()=>{
  width=height=Math.max(1,Math.min(1770,Math.round(canvas.clientWidth*Math.min(2,devicePixelRatio))))
  canvas.width=width;canvas.height=height;wake()
 }).observe(canvas)
 new IntersectionObserver(entries=>{visible=entries[0].isIntersecting;wake()}).observe(canvas)
 document.addEventListener('visibilitychange',wake)
 reduced.addEventListener('change',wake)
 return update
}
