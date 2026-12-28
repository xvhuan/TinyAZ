const glyphs=[
'M0 100L34 0L70 100M12 63L57 63',
'M0 0V100M0 0C80 -12 86 54 0 49C90 41 86 110 0 100',
'M70 12C-10 -45 -35 149 72 90',
'M0 0V100C99 110 97 -9 0 0',
'M67 0H0V100H68M0 51H53',
'M66 0H0V100M0 50H54',
'M72 12C-9 -43 -37 154 73 87V55H41',
'M0 0V100M70 0V100M0 50H70',
'M8 0H62M35 0V100M8 100H62',
'M5 0H67M50 0V73Q48 118 0 89',
'M0 0V100M66 0L0 55L70 100',
'M0 0V100H65',
'M0 100V0L42 68L84 0V100',
'M0 100V0L70 100V0',
'M35 0C-14 0 -13 100 35 100S86 0 35 0Z',
'M0 100V0C89 -8 87 64 0 55',
'M35 0C-14 0 -13 100 35 100S86 0 35 0ZM47 70L82 110',
'M0 100V0C89 -8 87 64 0 55M25 55L70 100',
'M65 12C16 -27 -34 32 35 50C108 69 48 126 0 87',
'M0 0H70M35 0V100',
'M0 0V70C0 110 70 110 70 70V0',
'M0 0L35 100L70 0',
'M0 0L21 100L45 35L69 100L91 0',
'M0 0L70 100M70 0L0 100',
'M0 0L35 50L70 0M35 50V100',
'M0 0H70L0 100H70']
function alph(seed,reps,compare){
 let next=()=>((seed=(1664525*seed+1013904223)>>>0)/4294967296)
 let results=[]
 for(let i=0;i<26;i++)for(let q=0;q<reps;q++){
 let scale=1.35+next()*1.2
 ctx.save();ctx.clearRect(0,0,392,392);ctx.translate(196,196);ctx.rotate((next()-.5)*.30)
 ctx.transform(scale*(.7+.6*next()),0,scale*(next()-.5)*.45,scale,0,0)
 ctx.translate(-35,-50);ctx.lineWidth=9+next()*10;ctx.stroke(new Path2D(glyphs[i]));ctx.restore()
 results.push([i,...compare()])
 }
 return results
}
