<!doctype html><html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>字中有字 · TinyAZ · 手写版</title>
<style>*{box-sizing:border-box}
:root{color-scheme:dark;--base:#090a0c;--silver:#b7bbc2;--muted:#999fa8;--rule:#ffffff23;--mono:ui-monospace,"SFMono-Regular",Consolas,monospace}
body{margin:0;background:var(--base);color:#f4f4f4;font:15px/1.55 -apple-system,BlinkMacSystemFont,"Segoe UI",Arial,"PingFang SC","Microsoft YaHei",sans-serif}
body:before{content:"";position:absolute;inset:0 0 auto;height:960px;background:radial-gradient(ellipse 50% 60% at 68% 41%,#1c20264d,transparent);pointer-events:none}
main{width:min(88%,1260px);position:relative;margin:auto}
header,.brand,.links,.links a,button,.tools,label,.samples,.sectionline,.row{display:flex;align-items:center}
header,.sectionline,.row{justify-content:space-between}
header{border-bottom:1px solid var(--rule);min-height:82px;position:relative;z-index:2}
.brand{gap:10px;letter-spacing:-1.1px;font-size:26px;font-weight:600}
.brand svg{width:27px}
button,a,label{color:inherit;cursor:pointer;text-decoration:none;transition:background .2s,color .2s,border-color .2s}
button{font:inherit;gap:7px;justify-content:center;background:none;border:0;padding:0;min-height:40px}
button:disabled{opacity:.39;cursor:default}
a:hover,button:enabled:hover,label:hover{color:white}
:focus-visible{outline:2px solid #deebff;outline-offset:4px}
.links{gap:32px;font-size:14px;color:#c2c4c9}
.links a{gap:7px;min-height:42px}
.links a svg{width:15px}
#language{min-width:104px;border:1px solid #ffffff42;border-radius:24px;background:#ffffff06;color:white}
#language:hover,.samples button:hover{background:#ffffff19}
.hero{position:relative;display:grid;grid-template-columns:38% 62%;align-items:center;min-height:clamp(680px,82svh,860px);padding:52px 0 56px;isolation:isolate}
.writing{position:relative;z-index:1}
h1,h2,h3,p{margin:0}
h1{font-size:clamp(46px,4.4vw,68px);font-weight:500;line-height:1.18;letter-spacing:-.055em;margin-bottom:34px}
h1 em{font:italic 1.13em/.9 Georgia,"Times New Roman",serif;letter-spacing:-.05em;color:#d3d6db}
html:lang(zh) h1 [lang=en],html:lang(en) h1 [lang=zh-CN]{display:none}
html:lang(en) h1{font-size:clamp(35px,3.4vw,54px);width:130%;line-height:1.13}
.padgroup{width:clamp(310px,28vw,374px);max-width:100%}
.padframe{position:relative;isolation:isolate;aspect-ratio:1;background:radial-gradient(circle,#ffffff09,#ffffff03),radial-gradient(#ffffff26 .9px,transparent 1px) center/18px 18px;box-shadow:inset 0 0 0 1px #ffffff1a}
.padframe:before,.padframe:after{content:"";position:absolute;inset:0;z-index:-1}
.padframe:before{background:linear-gradient(#ffffff1a,#ffffff1a) center/1px 100% no-repeat,linear-gradient(#ffffff1a,#ffffff1a) center/100% 1px no-repeat}
.padframe:after{border:1px solid #c2c6cf;clip-path:polygon(0 0,14px 0,14px 100%,0 100%,0 calc(100% - 14px),100% calc(100% - 14px),100% 100%,calc(100% - 14px) 100%,calc(100% - 14px) 0,100% 0,100% 14px,0 14px)}
#pad{position:absolute;inset:0;width:100%;height:100%;cursor:crosshair;touch-action:none;filter:drop-shadow(0 0 10px #c7e6ff40)}
.guide{position:absolute;inset:0;display:grid;place-content:center;justify-items:center;gap:12px;color:#bbbfc6;font-size:14px;pointer-events:none}
.guide svg{width:25px;height:25px;color:#eaedf1}
#pad:active+.guide,.active-ink .guide,.active-ink .metrics,.readout{display:none}
.tools,.samples{gap:16px;margin-top:8px;font-size:14px;color:var(--silver)}
.tools label,.samples>span{margin-right:auto}
.tools label{gap:8px;min-height:42px}
.tools button{gap:6px}
.tools svg{width:16px}
input{margin:0;width:16px;height:16px;accent-color:#efefef}
.samples{font-size:13px;gap:8px;color:var(--muted)}
.samples button{color:#d4d6da;background:#ffffff08;border:1px solid var(--rule);min-height:35px;border-radius:6px;padding:0 12px}
#status{font-size:13px;color:#e9d1ab;margin-top:12px}
#status:empty{margin-top:0}
.projection{position:relative;container-type:size;height:100%;min-height:545px;pointer-events:none}
#earth{position:absolute;left:50%;top:41%;width:107%;width:min(110%,110cqh,890px);aspect-ratio:1;transform:translate(-50%,-50%);mask-image:radial-gradient(ellipse,#000 55%,transparent 71%)}
.metrics,.active-ink .readout{display:grid;grid-template-columns:repeat(3,1fr);align-items:center;position:absolute;bottom:0;left:9%;width:84%}
.metrics>div,.readout>div{display:flex;flex-direction:column;gap:6px;text-align:center;color:var(--muted);font-size:13px;align-items:center}
.metrics>div+div,.readout>div+div{border-left:1px solid var(--rule)}
.metrics strong,.readout strong{font:400 clamp(24px,2.4vw,37px)/1.1 Georgia,serif;letter-spacing:-.035em;color:#f4f4f4}
.readout strong{font-family:var(--mono);font-size:31px}
#mini{width:35px;image-rendering:pixelated}
.inspector,.chart,footer{border-top:1px solid var(--rule)}
.inspector,.chart{padding:60px 0}
h2{font-weight:500;letter-spacing:-.04em;font-size:clamp(27px,2.7vw,40px)}
h3{font-size:17px;font-weight:500;color:white}
nav{display:grid;grid-template-columns:repeat(5,1fr);gap:12px;margin:24px 0 48px}
nav button{padding:18px 8px;flex-direction:column;align-items:flex-start;text-align:left;justify-content:space-between;font-size:14px;color:#b7bbc2;border-bottom:1px solid var(--rule)}
nav button.active{color:white;border-color:#f7f7f8;background:linear-gradient(transparent,#ffffff0d)}
nav button:hover{background:#ffffff09}
nav b{font-size:23px;font-weight:500;font-variant-numeric:tabular-nums}
nav small{font:12px var(--mono);color:var(--muted)}
.columns{display:grid;grid-template-columns:34% minmax(0,1fr);gap:8%}
.sectionline{min-height:58px;padding-bottom:10px;color:#adb1ba;font:13px var(--mono)}
.sectionline h3{font-family:system-ui,sans-serif}
.sectionline button{color:white;font:14px system-ui,sans-serif}
.sectionline button:hover{text-decoration:underline}
.row,#scores>div{border-top:1px solid var(--rule);color:#b5bbc5;padding:13px 0;font-size:14px}
.row.focus,#scores>div:nth-child(2){color:#fff;font-weight:600}
.row b{font:20px var(--mono)}
p,footer{color:#aeb3bb;font-size:14px;line-height:1.8}
p{margin-top:20px}
.ink{min-width:0}
#scroll{height:365px;overflow:auto;background:#121418;border:1px solid var(--rule);padding:18px;scrollbar-width:thin}
code{display:block;white-space:pre-wrap;overflow-wrap:anywhere;font:14px/1.7 var(--mono);color:#c7c9d0}
#seeds{color:#a2a7b0;font:16px/1.75 serif;word-break:break-all}
#seeds span{cursor:pointer}
#seeds .on,#seeds span:hover{color:#0b0d10;background:#f1f3fa;box-shadow:0 0 16px #eef5ff33}
#detail{color:#d5d7dd;margin-top:14px;font-size:14px;overflow-wrap:anywhere}
#plot{width:min(100%,360px);height:auto;margin:auto}
.chart{align-items:center}
#scores{margin-top:18px;font:14px var(--mono)}
#scores>div{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));text-align:right}
#scores span:first-child{text-align:left}
footer{font-size:13px;padding:30px 0 50px}
@media(max-width:1080px){
 main{width:92%}
 .hero{min-height:630px}
 #earth{width:107%;width:min(110%,110cqh)}
 nav{gap:6px}
 nav button{padding:13px 5px}
 .metrics,.active-ink .readout{left:3%;width:96%}
 .columns{gap:5%}
}
@media(max-width:900px){
 .hero{grid-template-columns:42% 58%}
 .padgroup{width:100%}
 .columns{grid-template-columns:38% minmax(0,1fr)}
 .tools{gap:10px;font-size:13px}
 .samples button{padding-inline:8px}
 h1{font-size:40px}
 nav{grid-template-columns:repeat(3,1fr)}
}
@media(max-width:740px){
 main{width:90%}
 header{min-height:66px}
 .brand{font-size:21px;gap:6px}
 .brand svg{width:21px}
 .links{font-size:13px;gap:16px}
 #language{min-width:77px;min-height:36px;gap:5px}
 #language svg{width:15px}
 .links a svg{display:none}
 .hero{display:flex;flex-direction:column;min-height:0;padding:33px 0 40px;gap:25px}
 .writing{display:contents}
 h1,html:lang(en) h1{width:100%;margin:0;order:0;text-align:center;font-size:clamp(34px,7.3vw,45px);line-height:1.2}
 html:lang(en) h1{font-size:clamp(28px,6.6vw,36px)}
 .projection{order:1;width:100%;height:clamp(268px,72vw,356px);min-height:0}
 #earth{width:min(84vw,382px);left:50%;top:38%;mask-image:radial-gradient(ellipse,#000 49%,transparent 69%)}
 .metrics,.active-ink .readout{width:100%;left:0;bottom:-5px}
 .metrics strong,.readout strong{font-size:22px}
 #mini{width:24px}
 .metrics>div,.readout>div{gap:3px;font-size:12px}
 .padgroup{order:2;max-width:342px;position:relative}
 .padframe{background-color:#0c0d10}
 .tools{margin-top:6px}
 .samples button{min-height:40px;padding:0 10px}
 .columns{grid-template-columns:minmax(0,1fr);gap:26px}
 .inspector,.chart{padding:36px 0}
 .sectionline{font-size:12px;min-height:50px}
 nav{grid-template-columns:repeat(2,minmax(0,1fr));margin:15px 0 28px}
 nav button{font-size:13px}
 nav b{font-size:20px}
 #scroll{height:325px;padding:13px}
 #scores>div{font-size:13px}
}
@media(max-width:370px){
 .links{gap:10px;font-size:12px}
 .brand{font-size:19px}
 .projection{height:260px}
 .samples{gap:4px}
 .samples button{padding:0 7px}
 .tools{gap:8px}
 .tools button{gap:4px}
 .tools svg{display:none}
 .metrics>div{font-size:12px}
 nav button{padding-inline:2px}
}
</style></head>
<body><main><header><div class="brand"><svg width="32" height="32" viewBox="0 0 32 32" aria-hidden="true"><circle fill="currentColor" cx="16" cy="4" r="2.3"></circle><circle fill="currentColor" cx="10" cy="10" r="2.3"></circle><circle fill="currentColor" cx="22" cy="10" r="2.3"></circle><circle fill="currentColor" cx="4" cy="16" r="2.3"></circle><circle fill="currentColor" cx="28" cy="16" r="2.3"></circle><circle fill="currentColor" cx="4" cy="22" r="2.3"></circle><circle fill="currentColor" cx="10" cy="22" r="2.3"></circle><circle fill="currentColor" cx="16" cy="22" r="2.3"></circle><circle fill="currentColor" cx="22" cy="22" r="2.3"></circle><circle fill="currentColor" cx="28" cy="22" r="2.3"></circle><circle fill="currentColor" cx="4" cy="28" r="2.3"></circle><circle fill="currentColor" cx="28" cy="28" r="2.3"></circle></svg>TinyAZ</div><div class="links"><a href="https://github.com/xvhuan/TinyAZ" target="_blank" rel="noopener">GitHub<svg aria-hidden="true" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round"><path d="M5 19 19 5 M6 5h13v13"></path></svg></a><button id="language" type="button"><svg aria-hidden="true" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2a10 10 0 1 0 0 20 10 10 0 1 0 0-20 M2 12h20 M12 2c-6 5-6 15 0 20 6-5 6-15 0-20"></path></svg><span id="switchText" lang="en">English</span></button></div></header><section class="hero"><div class="writing"><h1><span lang="zh-CN">用 <em class="count">598</em> 个汉字<br/>识别手写 <em>A–Z</em></span><span lang="en">Read <em>A–Z</em> with<br/><em class="count">598</em> Chinese characters</span></h1><div class="padgroup"><div class="padframe"><canvas id="pad" width="392" height="392"></canvas><div class="guide"><svg aria-hidden="true" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round"><path d="M4 16 16 4a2.8 2.8 0 0 1 4 4L8 20l-5 1z M14 6l4 4"></path></svg><span data-en="Draw a letter here">在这里写一个英文字母</span></div></div><div class="tools"><label><input id="normalize" type="checkbox" checked=""/><span data-en="Normalize">笔迹标准化</span></label><button id="undo" type="button"><svg aria-hidden="true" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round"><path d="M9 5 3 11l6 6 M4 11h10a6 6 0 0 1 6 6v2"></path></svg><span data-en="Undo">撤销一笔</span></button><button id="clear" type="button"><svg aria-hidden="true" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round"><path d="m4 16 11-12a2 2 0 0 1 3 0l3 3a2 2 0 0 1 0 3L11 21H8l-4-4z M9 11l7 6 M10 21h11"></path></svg><span data-en="Clear">清空</span></button></div><div class="samples"><span data-en="Examples">试试示例</span><button id="example" data-en="High A">高横 A</button><button id="low" data-en="Low A">低横 A</button><button id="trace" data-en="Edge A">触边 A</button></div><div id="status" role="status"></div></div></div><div class="projection"><canvas id="earth" aria-hidden="true"></canvas><div class="readout" aria-live="polite"><div class="pixel"><span data-en="Input">输入</span><canvas id="mini" width="28" height="28"></canvas></div><div><span data-en="Prediction">识别结果</span><strong id="top">–</strong></div><div><span data-en="Other guesses">其他候选</span><strong id="runners">– –</strong></div></div><div class="metrics"><div><strong id="accuracy"></strong><span data-en="EMNIST accuracy">EMNIST 准确率</span></div><div><strong id="bytes"></strong><span data-en="Code + weights">代码和权重</span></div><div><strong>28 × 28</strong><span data-en="Input pixels">输入像素</span></div></div></div></section><section class="inspector"><h2 data-en="Compare models">模型对比</h2><nav id="tabs"></nav><div class="columns"><div class="results"><div class="sectionline"><h3 data-en="Predictions">各版本预测</h3><span>EMNIST Letters</span></div><div id="comparison"></div><p data-en="Accuracy is measured on 20,800 EMNIST Letters test images, 800 per letter. Your results may vary with handwriting and scaling.">准确率来自 EMNIST Letters 官方测试集，共 20,800 张，每个字母 800 张。实际识别受笔迹和缩放影响。</p><p data-en="Normalization adjusts proportions and centering before resizing the strokes. Try Edge A with normalization on and off.">笔迹标准化会调整宽高与重心，再按笔画覆盖面积缩放。试试「触边 A」，对比开关前后的结果。</p></div><div class="ink"><div class="sectionline"><span id="filename"></span><button id="copy"><svg aria-hidden="true" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3v13 m-6-6 6 6 6-6 M4 17v4h16v-4"></path></svg><span data-en="Download code">下载源码</span></button></div><div id="scroll"><code><span id="before"></span><span id="seeds"></span><span id="after"></span></code></div><div id="detail"></div></div></div></section><section class="columns chart"><canvas id="plot" width="660" height="660"></canvas><div><h2 data-en="Farthest from the center wins">离原点最远的字母胜出</h2><p data-en="Each letter’s two scores give its X and Y coordinates. The brightest line connects the center to the top prediction. Distance ranks the letters; it is not a probability.">每个字母的两个分数分别作为横、纵坐标。最亮的线指向第一名。距离只用于排名，不代表概率。</p><div id="scores"></div></div></section><footer data-en="The GBK file contains the Python classifier and weights, not the drawing pad’s preprocessing. With NumPy installed, supply X as a 28 × 28 grayscale array with light strokes on black. Output p ranges from 0 (A) to 25 (Z).">下载的 GBK 文件包含 Python 推理代码和权重，不含手写板预处理。运行需要 NumPy。请提供 28 × 28 黑底亮字灰度数组 X，输出 p 从 0（A）到 25（Z）。</footer></main>
<script>
const models=MODELS
function createGlobe(canvas) {
 const land=[[0,512],[0,512],[0,512],[0,512],[0,512],[0,512],[0,512],[0,44,48,512],[0,21,43,512],[13,16,38,500],[38,495],[38,172,177,491],[35,168,185,194,196,487],[33,42,44,158,163,172,179,192,204,485],[47,154,162,172,179,195,214,486],[25,31,37,148,170,171,183,195,205,491],[23,30,34,146,185,195,205,495],[24,28,31,152,187,194,205,494],[31,151,210,490],[31,33,44,157,215,489],[48,164,220,490],[48,166,229,492],[60,101,112,169,232,494],[77,81,82,88,89,91,92,96,109,170,233,498],[75,77,82,84,109,117,123,135,142,143,145,147,152,171,233,499],[109,120,129,130,149,159,160,170,237,500],[110,117,118,119,149,170,240,354,358,500],[151,170,241,244,246,249,252,256,257,355,358,498],[154,168,263,272,273,288,290,354,360,487],[154,158,159,168,267,268,280,285,299,356,361,483],[155,158,159,167,303,310,313,356,367,479],[160,164,304,306,317,355,369,470],[160,165,321,343,346,351,372,465],[160,167,326,340,378,379,380,384,386,388,390,391,396,398,399,425,429,464],[162,169,330,338,381,382,400,407,414,420,442,451],[164,168,402,404,448,450],[166,170,172,173],[169,175],[173,176],[],[],[],[],[],[],[],[],[],[],[157,164],[153,164],[152,163],[151,160],[150,159],[149,160,169,174],[149,159,171,175],[149,159],[149,161,354,357],[148,161,354,357],[148,162,354,355],[149,163],[150,164],[148,161,493,499],[150,161,493,500],[150,164,494,500],[150,164,495,501],[151,164,464,466,496,503],[150,152,153,167,463,467,499,503],[150,166,463,468,499,504],[151,164,165,167,462,468,500,507],[151,169,462,464,465,468,501,504,505,508],[151,168,505,509],[152,169,464,465,503,510],[151,174,458,461,462,466,504,511],[151,175,456,470,505,511],[151,175,455,470,504,507,509,510],[152,176,455,470,504,507],[153,175,452,471,503,505],[153,177,178,179,284,285,422,425,449,450,451,471,502,505],[154,180,282,288,420,427,448,450,451,472,502,503],[154,181,282,295,420,433,448,472],[154,182,282,297,421,435,447,473],[154,183,281,298,421,438,445,474],[154,184,282,299,421,474],[154,185,281,300,420,475],[154,185,280,301,420,475],[154,186,280,302,420,475],[154,187,279,303,419,475],[154,188,278,303,418,475],[155,188,278,303,418,475],[155,188,277,304,417,475],[155,188,277,304,417,475],[155,188,277,305,319,323,417,474],[156,190,276,307,318,324,417,473],[156,193,276,308,318,325,417,473],[156,197,276,308,318,325,418,472],[156,198,276,308,318,325,418,471,493,495],[156,199,276,308,318,325,418,470,491,494],[156,199,275,307,318,326,421,469,490,493],[156,199,274,306,319,326,422,469,489,492],[156,200,274,307,319,326,426,468],[156,200,274,309,319,327,429,466],[156,201,273,309,319,327,430,465,508,511],[154,201,273,311,319,327,430,465,508,511],[0,1,153,201,273,313,319,328,430,455,457,464,494,495,510,512],[0,1,151,201,273,314,319,328,431,453,457,464,494,496,511,512],[149,202,273,315,321,329,433,451,457,464,493,495],[148,202,273,315,324,328,434,450,457,464,493,495],[147,202,273,315,324,328,435,439,440,451,457,461,462,463],[148,202,274,315,324,328,441,451,457,461],[147,202,275,315,325,328,442,452,457,461],[146,203,275,315,326,327,443,451,458,461],[145,204,276,315,443,446,458,460],[145,205,275,315,427,429,432,433,459,460,468,471,485,488],[145,206,275,314,425,429,432,434,465,470,483,487],[144,207,274,313,422,425,427,430,432,437,457,461,464,469,483,486],[144,207,275,313,413,422,423,426,427,432,434,438,452,461,464,468,482,486],[143,208,274,313,409,421,452,468,480,484],[143,208,274,313,406,417,447,448,453,466,477,482],[140,207,273,312,406,411,414,416,447,449,453,467,468,471,477,480],[141,207,273,312,405,410,426,428,430,432,447,449,452,466,467,473,476,478],[140,206,273,313,404,407,426,428,429,432,450,464,469,474,476,477],[141,203,272,313,402,408,419,422,426,428,429,432,445,447,448,464,472,475],[142,202,271,314,401,408,415,417,418,422,425,431,435,443,445,463,472,474],[142,201,270,315,400,408,413,423,425,430,437,443,444,459,470,473],[141,196,269,315,400,407,413,423,426,430,444,448,450,457],[141,193,269,316,399,405,412,423,426,432,442,448,451,454],[141,192,269,317,398,404,411,424,426,428,429,432,438,440,442,448],[142,188,269,319,397,405,411,424,426,428,432,433,438,440],[142,186,270,320,397,404,411,426,427,434,437,440],[144,186,269,321,396,405,411,425,428,429,434,435,437,440],[144,185,270,322,395,405,412,413,414,425,437,439],[144,184,270,323,394,399,400,405,414,424],[146,184,269,324,394,399,400,404,417,424],[146,184,245,247,264,325,393,397,399,404,418,426],[146,182,243,255,264,325,392,396,399,404,419,426],[146,182,242,259,263,326,370,372,392,394,399,403,420,427,434,435],[146,175,178,179,241,326,370,373,398,403,421,424,433,436],[141,143,145,174,238,327,370,373,398,402,422,424,429,431,432,437],[138,139,140,143,144,173,238,328,366,367,369,373,396,400,430,437],[137,172,237,328,365,368,369,373,396,400,406,407,423,425,431,437],[136,146,148,170,237,329,365,372,396,399,405,407,423,426,431,432,433,437],[134,140,143,145,148,154,155,170,236,329,364,369,370,371,396,398,405,408,424,426,430,436],[134,138,149,164,165,170,235,330,364,371,396,398,403,410,425,427,430,435],[134,138,149,159,233,319,324,330,364,371,396,398,403,411,426,427,429,436],[133,138,153,158,232,319,327,330,363,371,396,399,402,412,428,430,434,435],[131,138,154,155,232,321,362,371,396,412,428,429,432,435],[128,138,232,324,362,371,396,412,427,433],[126,139,232,316,317,327,362,371,395,412,427,433],[125,139,231,316,317,329,362,371,395,412,427,430],[119,121,123,138,232,315,317,331,361,371,391,393,395,412,427,430],[117,133,134,137,233,313,317,332,361,373,390,394,395,411,427,431],[113,132,232,312,316,335,360,374,390,410,427,431],[111,132,145,149,154,155,233,312,315,337,360,375,390,409,427,431],[109,132,145,148,150,164,233,312,315,338,360,376,390,408,411,413,428,431],[34,36,107,121,125,132,150,159,233,310,315,339,360,377,389,407,410,414],[34,37,106,120,127,133,145,150,152,158,233,310,314,339,360,379,388,408,410,415],[34,36,106,119,127,133,145,152,232,310,313,340,360,380,387,409,412,415],[31,35,106,118,128,134,144,149,232,310,312,341,356,381,387,410,412,415],[29,30,31,32,106,118,130,133,135,137,141,147,232,309,312,342,354,385,387,418,428,429],[29,30,100,101,105,118,136,146,232,309,312,342,355,422,427,429],[99,101,104,118,138,143,233,308,311,341,354,423,427,429],[98,101,104,118,145,147,233,308,310,341,352,425,427,430],[96,100,103,118,144,147,234,307,309,331,334,337,351,426,428,430],[96,99,101,118,140,143,145,146,235,306,309,330,335,337,339,426,429,430],[96,99,100,119,140,143,146,147,235,306,308,328,329,330,336,337,338,427],[94,98,100,119,139,143,144,147,236,305,308,328,332,428],[92,97,99,119,138,142,237,305,307,327,331,428],[92,93,94,120,138,142,238,326,329,430],[94,121,127,130,138,142,240,326,328,430],[92,94,96,130,135,136,137,142,241,326,327,431],[91,94,96,141,242,430],[91,94,95,141,242,283,285,430,442,443],[90,141,242,280,284,296,299,302,305,430,441,444],[89,143,243,279,285,291,305,429,441,444],[89,144,244,278,286,289,306,429,440,448],[87,146,245,272,306,428,441,451],[84,147,246,271,302,304,307,428,436,438,442,455],[84,148,247,272,289,294,302,305,307,427,436,441,445,456],[83,149,248,250,254,273,290,291,298,299,302,304,305,306,307,429,436,441,447,457],[82,149,243,244,245,246,247,254,257,273,277,278,287,290,295,430,435,441,449,457],[82,149,243,255,265,267,268,273,274,279,286,290,294,328,332,431,435,441,450,451,452,457],[81,150,243,256,274,280,286,291,293,327,332,426,428,429,433,440,453,457],[80,151,242,257,269,270,279,281,285,290,294,327,333,424,428,430,434,440,454,458],[80,152,243,257,268,271,278,281,284,290,293,327,332,426,429,439,455,459],[79,152,243,257,268,271,277,280,281,283,284,292,293,329,331,428,429,440,455,459],[79,155,244,259,268,271,276,282,283,328,331,441,455,458],[79,157,243,260,268,270,273,281,284,300,302,310,315,327,331,332,333,441,455,458],[79,158,243,261,268,271,272,280,282,297,304,308,315,325,327,329,331,443,455,458,459,461],[79,156,243,262,264,267,268,270,271,278,280,296,313,325,329,444,445,448,455,463],[79,158,162,165,245,268,271,276,279,298,313,325,328,449,456,464],[79,161,162,166,254,275,278,298,303,306,311,324,328,451,457,464],[80,171,254,299,302,324,329,452,457,460],[80,172,254,300,302,326,330,453,458,459],[80,171,180,182,253,309,310,329,332,454,458,461],[80,166,170,171,176,182,253,454,458,461],[79,165,171,182,250,455,458,460],[77,81,82,166,172,181,249,456,458,460],[76,165,166,169,173,181,251,456,458,463],[74,163,164,172,173,178,248,250,251,252,253,255,257,457,458,462],[73,172,174,177,249,457,458,461],[74,178,244,246,249,259,260,461,479,481],[69,70,74,142,143,178,242,247,249,259,262,461,478,482],[68,69,72,140,144,178,243,247,249,259,262,461,478,483],[67,69,72,140,143,178,242,248,249,257,263,460,478,485],[22,24,67,140,143,175,242,248,252,256,268,276,277,457,458,460,478,486],[21,27,70,140,142,175,244,255,268,272,273,274,279,283,284,451,477,488],[24,31,68,139,146,173,248,254,268,271,272,277,286,452,477,487],[28,33,68,134,147,170,248,254,268,273,274,280,286,454,477,489],[30,34,36,40,66,131,147,170,247,254,268,272,273,280,286,455,478,489],[32,41,65,125,146,169,248,254,270,272,273,280,287,289,291,457,479,489],[26,29,30,38,60,124,146,168,249,253,264,269,272,281,289,458,481,488],[26,39,40,43,58,124,144,160,162,167,264,271,272,283,289,469,471,478,483,489],[19,22,23,46,50,122,146,158,163,166,192,195,264,284,289,477,485,492,493,495,498,499],[18,47,48,122,145,158,164,165,191,195,264,283,286,479,484,485,486,501],[20,124,145,158,186,196,263,281,286,482,483,487,488,503],[20,125,137,140,142,144,145,155,161,163,185,197,263,281,287,488,489,507],[21,127,137,141,142,144,145,150,151,152,155,163,164,165,185,197,264,283,286,512],[12,17,22,128,132,138,141,142,153,160,161,165,183,198,229,231,267,285,287,512],[9,11,12,13,14,15,27,132,133,143,145,148,152,164,182,199,224,234,269,286,288,511],[0,1,6,12,19,141,144,164,165,166,182,199,222,237,271,288,290,512],[0,14,17,138,145,168,182,203,221,238,272,290,292,307,309,311,313,512],[0,15,19,139,150,169,180,206,222,227,229,237,274,307,308,512],[0,14,21,141,147,148,152,169,180,209,233,236,275,315,316,317,319,512],[0,8,22,141,146,150,152,166,179,211,277,315,318,361,362,512],[0,6,19,97,100,111,116,132,133,140,147,163,181,218,278,314,319,323,326,512],[0,2,20,112,116,121,122,132,134,141,147,162,183,220,279,311,318,321,330,334,340,341,343,351,353,512],[24,60,63,88,89,113,114,128,129,131,134,144,145,161,178,223,282,307,341,348,351,360,361,497,498,511],[26,54,71,72,73,77,79,80,88,113,116,118,119,127,130,160,178,226,285,302,335,338,351,361,362,484,498,501],[0,4,29,41,79,84,88,109,115,118,119,126,128,157,179,226,291,299,331,339,351,360,361,483,510,512],[0,3,77,108,113,119,120,124,128,151,153,155,177,226,329,337,353,440,444,451,453,473,511,512],[77,107,110,125,128,142,143,150,178,225,331,337,353,361,362,365,366,441,454,470],[78,98,100,101,102,108,110,127,129,134,135,149,177,227,331,338,354,360,362,364,371,440,455,463],[80,92,104,107,113,119,120,128,130,135,138,140,141,147,176,228,332,339,371,426,431,439,456,460],[78,90,94,103,120,123,125,143,174,229,335,342,378,415,453,462,466,470],[89,107,110,112,113,117,118,143,172,229,335,347,380,419,451,463,464,471],[81,87,91,98,100,106,110,118,121,122,124,131,135,144,159,229,337,354,384,419,452,460],[83,95,99,103,110,117,118,128,129,146,156,231,278,281,346,355,396,416],[86,92,97,99,118,124,131,146,154,230,276,282,285,290,401,408],[95,101,106,115,116,123,124,149,152,229,274,283,286,292,397,406],[96,101,106,114,116,121,122,150,152,229,272,290,391,407],[106,112,119,156,161,231,271,295,389,399,400,405],[118,157,159,233,274,276,278,296,322,329,386,398],[119,237,284,287,289,291,320,330,388,396],[124,240,391,394],[128,181,183,226],[134,136,139,169,189,227],[201,222],[],[],[],[],[],[],[],[]]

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

</script></body></html>