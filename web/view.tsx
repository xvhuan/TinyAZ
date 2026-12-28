import { readFileSync, writeFileSync } from "node:fs"
import { renderToStaticMarkup } from "react-dom/server"
import React from "react"

const paths = {
  pen: "M4 16 16 4a2.8 2.8 0 0 1 4 4L8 20l-5 1z M14 6l4 4",
  undo: "M9 5 3 11l6 6 M4 11h10a6 6 0 0 1 6 6v2",
  clear: "m4 16 11-12a2 2 0 0 1 3 0l3 3a2 2 0 0 1 0 3L11 21H8l-4-4z M9 11l7 6 M10 21h11",
  globe: "M12 2a10 10 0 1 0 0 20 10 10 0 1 0 0-20 M2 12h20 M12 2c-6 5-6 15 0 20 6-5 6-15 0-20",
  arrow: "M5 19 19 5 M6 5h13v13",
  down: "M12 3v13 m-6-6 6 6 6-6 M4 17v4h16v-4",
}
function Icon({name}:{name:keyof typeof paths}){
  return <svg aria-hidden="true" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" strokeWidth="1.65" strokeLinecap="round" strokeLinejoin="round"><path d={paths[name]}/></svg>
}
function Header(){
  return <header>
    <div className="brand">
      <svg width="32" height="32" viewBox="0 0 32 32" aria-hidden="true">{["00100","01010","10001","11111","10001"].map((row,vertical)=>[...row].map((bit,horizontal)=>bit==="1"&&<circle fill="currentColor" key={horizontal} cx={4+horizontal*6} cy={4+vertical*6} r={2.3}/>))}</svg>
      TinyAZ
    </div>
    <div className="links">
      <a href="https://github.com/xvhuan/TinyAZ" target="_blank" rel="noopener">GitHub<Icon name="arrow"/></a>
      <button id="language" type="button"><Icon name="globe"/><span id="switchText" lang="en">English</span></button>
    </div>
  </header>
}
function Writing(){
  return <div className="writing">
    <h1>
      <span lang="zh-CN">用 <em className="count">598</em> 个汉字<br/>识别手写 <em>A–Z</em></span>
      <span lang="en">Read <em>A–Z</em> with<br/><em className="count">598</em> Chinese characters</span>
    </h1>
    <div className="padgroup">
      <div className="padframe">
        <canvas id="pad" width="392" height="392"></canvas>
        <div className="guide"><Icon name="pen"/><span data-en="Draw a letter here">在这里写一个英文字母</span></div>
      </div>
      <div className="tools">
        <label><input id="normalize" type="checkbox" defaultChecked/><span data-en="Normalize">笔迹标准化</span></label>
        <button id="undo" type="button"><Icon name="undo"/><span data-en="Undo">撤销一笔</span></button>
        <button id="clear" type="button"><Icon name="clear"/><span data-en="Clear">清空</span></button>
      </div>
      <div className="samples"><span data-en="Examples">试试示例</span><button id="example" data-en="High A">高横 A</button><button id="low" data-en="Low A">低横 A</button><button id="trace" data-en="Edge A">触边 A</button></div>
      <div id="status" role="status"></div>
    </div>
  </div>
}
function Projection(){
  return <div className="projection">
    <canvas id="earth" aria-hidden="true"></canvas>
    <div className="readout" aria-live="polite">
      <div className="pixel"><span data-en="Input">输入</span><canvas id="mini" width="28" height="28"/></div>
      <div><span data-en="Prediction">识别结果</span><strong id="top">–</strong></div>
      <div><span data-en="Other guesses">其他候选</span><strong id="runners">– –</strong></div>
    </div>
    <div className="metrics">
      <div><strong id="accuracy"></strong><span data-en="EMNIST accuracy">EMNIST 准确率</span></div>
      <div><strong id="bytes"></strong><span data-en="Code + weights">代码和权重</span></div>
      <div><strong>28 × 28</strong><span data-en="Input pixels">输入像素</span></div>
    </div>
  </div>
}
function Inspector(){
  return <section className="inspector">
    <h2 data-en="Compare models">模型对比</h2>
    <nav id="tabs"></nav>
    <div className="columns">
      <div className="results">
        <div className="sectionline"><h3 data-en="Predictions">各版本预测</h3><span>EMNIST Letters</span></div>
        <div id="comparison"></div>
        <p data-en="Accuracy is measured on 20,800 EMNIST Letters test images, 800 per letter. Your results may vary with handwriting and scaling.">准确率来自 EMNIST Letters 官方测试集，共 20,800 张，每个字母 800 张。实际识别受笔迹和缩放影响。</p>
        <p data-en="Normalization adjusts proportions and centering before resizing the strokes. Try Edge A with normalization on and off.">笔迹标准化会调整宽高与重心，再按笔画覆盖面积缩放。试试「触边 A」，对比开关前后的结果。</p>
      </div>
      <div className="ink">
        <div className="sectionline"><span id="filename"></span><button id="copy"><Icon name="down"/><span data-en="Download code">下载源码</span></button></div>
        <div id="scroll"><code><span id="before"></span><span id="seeds"></span><span id="after"></span></code></div>
        <div id="detail"></div>
      </div>
    </div>
  </section>
}
function Scores(){
  return <section className="columns chart">
    <canvas id="plot" width="660" height="660"></canvas>
    <div>
      <h2 data-en="Farthest from the center wins">离原点最远的字母胜出</h2>
      <p data-en="Each letter’s two scores give its X and Y coordinates. The brightest line connects the center to the top prediction. Distance ranks the letters; it is not a probability.">每个字母的两个分数分别作为横、纵坐标。最亮的线指向第一名。距离只用于排名，不代表概率。</p>
      <div id="scores"></div>
    </div>
  </section>
}
function Page(){
  return <main><Header/><section className="hero"><Writing/><Projection/></section><Inspector/><Scores/>
    <footer data-en="The GBK file contains the Python classifier and weights, not the drawing pad’s preprocessing. With NumPy installed, supply X as a 28 × 28 grayscale array with light strokes on black. Output p ranges from 0 (A) to 25 (Z).">下载的 GBK 文件包含 Python 推理代码和权重，不含手写板预处理。运行需要 NumPy。请提供 28 × 28 黑底亮字灰度数组 X，输出 p 从 0（A）到 25（Z）。</footer>
  </main>
}
const read=(name:string)=>readFileSync(new URL(name,import.meta.url),"utf8")
const html=`<!doctype html><html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>字中有字 · TinyAZ · 手写版</title>
<style>${read("style.css")}</style></head>
<body>${renderToStaticMarkup(<Page/>)}
<script>
const models=MODELS
${read("globe.js").replace("LAND_MASK",read("land.json"))}
${read("recognizer.js")}
</script></body></html>`
writeFileSync(new URL("../page.tpl",import.meta.url),html)
