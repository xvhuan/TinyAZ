function trace(tx=0,ty=0,w=34){
 reset()
 ctx.save();ctx.scale(392/420,392/420);ctx.translate(-81+tx,-173+ty);ctx.lineWidth=w*420/392;
 let strokes=[[[168,535],[171,509],[181,466],[194,411],[210,346],[217,309],[218,296],[232,307],[250,349],[276,397],[305,457],[332,523],[359,601]],[[196,441],[230,441],[270,439],[308,435]]]
 for(let st of strokes){ctx.beginPath();ctx.moveTo(...st[0]);for(let a of st.slice(1))ctx.lineTo(...a);ctx.stroke()}
 ctx.restore();run()
}
function variants(){
 let out={}
 for(let a of [-3,-2,-1,0,1,2,3])for(let b of [-3,-2,-1,0,1,2,3])for(let w of [32,33,34,35,36]){
 trace(a,b,w);let z=$('top').textContent+$('runners').textContent.replace(' ','')
 if(!out[z])out[z]=[0,[a,b,w]];out[z][0]++
 }
 return out
}
