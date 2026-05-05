# task-1 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    return ``\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ``\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n})\n\nasync function createChart() {\n  // code here\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n\n```"
        },
        {
          "type": "text",
          "text": "- Check or uncheck `#axes` to create `LineChart` instance `chart` with config whose attributes values:\n  - type: the value of `#type`, default is `line`\n  - id: `{type}Chart`\n  - data: imported from `./assets/data.js`\n  - options: \n    - axes: the `checked` value of `#axes`\n- Call `chart.draw()`\n- Clear `#chart`, append `chart.svg` to `#chart`\n- Save codes as a function `createChart()` in `index.js`\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
index.js
import { data } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: data,
    options: {
      axes: axes
    }
  }
  
  const chart = new LineChart(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```
# task-2 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    return ``\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ``\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: data,\n    options: {\n      axes: axes\n    }\n  }\n  \n  const chart = new LineChart(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n\n```"
        },
        {
          "type": "text",
          "text": "Check or uncheck `#grids` to create `LineChart` instance:\n- reuse function `createChart()`\n- add new `options` attribute:\n  - grids: the `checked` value of `#grids`\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```index.js
import { data } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: data,
    options: {
      axes: axes,
      grids: grids
    }
  }
  
  const chart = new LineChart(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```
# task-3 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    return ``\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ``\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: data,\n    options: {\n      axes: axes,\n      grids: grids\n    }\n  }\n  \n  const chart = new LineChart(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n\n```"
        },
        {
          "type": "text",
          "text": "Select one or more `#datasets` options to create `LineChart` instance:\n- reuse function `createChart()`\n- filter `config.data.datasets` whose item (dataset) `label` value is selected\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```index.js
import { data } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids
    }
  }
  
  const chart = new LineChart(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```
# task-4 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    return ``\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ``\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids\n    }\n  }\n  \n  const chart = new LineChart(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n\n```"
        },
        {
          "type": "text",
          "text": "- Check or uncheck `#legends` to create `LineChart` instance:\n  - reuse function `createChart()`\n  - add new `options` attribute:\n    - legends: the `checked` value of `#legends`\n- In `./common/Chart.js`, when `options.legends` is true or not defined:\n  - append g element (class `legends`) on the top of `svg`\n  - append g element (class `legend legend-{index}`) in `.legends`\n  - append circle (color is the same as `.dataset` line color) and text (content `dataset.label`) in each `.legend`\n- In `./common/Chart.js` and `./common/LineChart.js`, when `options.legends` is true or not defined:\n  - reduce `.datasets` lines height\n  - reduce `.axes-y` axis-y height, update axis-y labels position\n  - and make `.legends`, `.datasets`, `.axes-x` and `.axes-y` fill the entire `svg` space\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```index.js
import { data } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  const legendsElement = document.querySelector('#legends')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  const legends = legendsElement ? legendsElement.checked : true
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids,
      legends: legends
    }
  }
  
  const chart = new LineChart(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```

```common/Chart.js
import { col, getColor } from './ChartTheme'
import { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'

export class Chart {
  /** @type {SVGElement} */
  svg
  /** @type {ChartConfig} */
  config

  /**
   * @param {ChartConfig} config
   */
  constructor(config) {
    this.config = config

    const svg = document.createElementNS(SVG_NS, 'svg')
    svg.setAttribute('id', config.id)
    svg.setAttribute('class', `chart ${config.type}`)
    svg.setAttribute('viewBox', '0 0 100 70')
    // svg.setAttribute('data-config', JSON.stringify({ ...config }))
    this.svg = svg

    const {
      data: { labels, datasets },
      options,
    } = config
    const values = getMinMaxValue(datasets)
    this.isDatasetsHidden = options?.datasets === false
    this.isLegendsHidden = options?.legends === false
    this.isGridsHidden = options?.grids === false
    this.isAxesHidden = options?.axes === false

    // utils
    const LEN = (this.LEN = labels.length)
    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)
    const W = (this.W = 100)
    const H = (this.H = 70)
    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })
    if (this.isLegendsHidden) PAD.t = 2
    else PAD.t = 15 // increase top padding for legends
    if (this.isAxesHidden) {
      PAD.l = 2
      PAD.b = 2
    }
    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count
    this.GRID_Y = 5 // vertical grid rects count
    this.MAX_V = values.max
    this.MIN_V = values.min
    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top
    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top
    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom
    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom
    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height
    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width
    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN

    this.HIDDEN = 'hidden'
    this.SELECTED = 'selected'
  }

  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawXAxes()} 
      ${this.drawYAxes()} 
      ${this.drawGrids()} 
      ${this.drawDatasets()}
      ${this.drawPoints()}
      ${this.drawDataLabels()}
    `

    this.onAfterDraw()
  }

  onBeforeDraw() {}

  onAfterDraw() {
    // this.debug()
  }

  drawLegends() {
    if (this.isLegendsHidden) return ''

    const { datasets } = this.config.data
    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 10 + i * 20
        const y = 5
        return `
          <g class="legend legend-${i}">
            <circle cx="${x}" cy="${y}" fill="${c}" />
            <text x="${x + 2}" y="${y + 1}">${dataset.label}</text>
          </g>
        `
      })
      .join('')

    return `<g class="legends">${legendsHtml}</g>`
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = getIndexArray(GRID_X + 1)
      .map((i) => {
        const x = PLB.x + DW * i
        return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
      })
      .join('')

    const gridYs = getIndexArray(GRID_Y + 1)
      .map((i) => {
        const y = PLB.y - DH * i
        return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
      })
      .join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const xLabels = labels
      .map(
        (label, i) =>
          `<text class="label label-${i}" x="${PLB.x + DW * i}" y="${H - PAD.b / 2}" text-anchor="${
            i === LEN - 1 ? 'end' : 'middle'
          }">${label}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawYAxes() {
    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const DV = (MAX_V - MIN_V) / GRID_Y
    const yLabels = getIndexArray(GRID_Y + 1)
      .map(
        (i) =>
          `<text class="label label-${i}" x="${PLB.x - 1}" y="${
            PLB.y - DH * i + (i === 0 ? 0 : 1)
          }" text-anchor="end">${MIN_V + DV * i}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-y">
  <polyline class="axis axis-y" points="${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}" ${arrow} />
  ${yLabels}
</g>`
  }

  drawDatasets() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawPoints() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawDataLabels() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    return -1
  }

  /**
   * @param {number} v
   */
  getY(v) {
    const { PLB } = this
    return PLB.y - this.getHeight(v)
  }

  /**
   * @param {number} v
   */
  getHeight(v) {
    const { H, MAX_V, MIN_V, PAD } = this
    const H1 = H - PAD.t - PAD.b
    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1
  }

  /**
   * @param {ChartConfig} config
   * @returns {Promise<Chart>}
   */
  static async create(config) {
    const { type } = config
    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`
    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]
    return new ChartClass(config)
  }
}
```
# task-5 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ``\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends\n    }\n  }\n  \n  const chart = new LineChart(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n\n```"
        },
        {
          "type": "text",
          "text": "- Check or uncheck `#dataLabels` to create `LineChart` instance:\n  - reuse function `createChart()`\n  - add new `options` attribute:\n    - dataLabels: the `checked` value of `#dataLabels`\n- In `./common/LineChart.js`, when `options.pointStyle` is `circle` or `rect`:\n  - append g element (class `points points-{index}`) inside `svg` for each `dataset`\n  - append points (each class `point point-{index}`, shape is `options.pointStyle`) inside `.points` for each item of `dataset.data`\n  - each point covers the `.dataset` line, distributes from left to right\n  - each point color is the same as `.dataset` line color\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```index.js
import { data } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  const legendsElement = document.querySelector('#legends')
  const dataLabelsElement = document.querySelector('#dataLabels')
  const pointStyleElement = document.querySelector('#pointStyle')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  const legends = legendsElement ? legendsElement.checked : true
  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false
  const pointStyle = pointStyleElement ? pointStyleElement.value : ''
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids,
      legends: legends,
      dataLabels: dataLabels,
      pointStyle: pointStyle
    }
  }
  
  const chart = new LineChart(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```

```common/LineChart.js
import { Chart } from './Chart'
import { col } from './ChartTheme'
import { Point } from './util'

export class LineChart extends Chart {
  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { pointStyle } = config.options || {}

    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.8" fill="${c}" />`
          } else if (pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.8}" y="${y - 0.8}" width="1.6" height="1.6" fill="${c}" />`
          }
        }).join('')

        return `<g class="points points-${i}">${pointElements}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    return ``
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    const { DW, PLB } = this
    const { x, y } = point
    if (x < PLB.x || y < this.PLT.y) return -1

    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))
    const index = Math.floor((indexForHalfDW + 1) / 2)
    // console.log({ x, DW, index })
    return index
  }
}
```
# task-5 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = new LineChart(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n\n```"
        },
        {
          "type": "text",
          "text": "- Check or uncheck `#dataLabels` to create `LineChart` instance:\n  - reuse function `createChart()`\n  - add new `options` attribute:\n    - dataLabels: the `checked` value of `#dataLabels`\n- In `./common/LineChart.js`, when `options.pointStyle` is `circle` or `rect`:\n  - append g element (class `points points-{index}`) inside `svg` for each `dataset`\n  - append points (each class `point point-{index}`, shape is `options.pointStyle`) inside `.points` for each item of `dataset.data`\n  - each point covers the `.dataset` line, distributes from left to right\n  - each point color is the same as `.dataset` line color\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/LineChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 5\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 34 tests using 6 workers\n  1) [chromium] › test/task-5.spec.js:31:1 › LineChart | check #dataLabels ─────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.chart .dataLabels')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.chart .dataLabels')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      34 | test('LineChart | check #dataLabels', async ({ page }) => {\n      35 |   await page.locator('#dataLabels').check()\n    > 36 |   await expect(page.locator('.chart .dataLabels')).toHaveCount(3)\n         |                                                    ^\n      37 | })\n      38 |\n      39 | test('LineChart | dataLabels', async ({ page }) => {\n        at ./task-5.spec.js:36:52\n    Error Context: test-results/task-5-LineChart-check-dataLabels-chromium/error-context.md\n  2) [chromium] › test/task-5.spec.js:37:1 › LineChart | dataLabels ────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.chart .dataLabels')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.chart .dataLabels')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      38 |\n      39 | test('LineChart | dataLabels', async ({ page }) => {\n    > 40 |   await expect(page.locator('.chart .dataLabels')).toHaveCount(3)\n         |                                                    ^\n      41 |   await expect(page.locator('.chart .dataLabels-0 .dataLabel')).toHaveCount(5)\n      42 |   await expect(page.locator('.chart .dataLabels-0 .dataLabel-0')).toBeVisible()\n      43 |   await expect(page.locator('.chart .dataLabels-0 .dataLabel-4')).toBeVisible()\n        at ./task-5.spec.js:40:52\n    Error Context: test-results/task-5-LineChart-dataLabels-chromium/error-context.md\n  3) [chromium] › test/task-5.spec.js:46:1 › LineChart | dataLabels color ──────────────────────────\n    Error: expect(locator).toHaveCSS(expected) failed\n    Locator: locator('.chart .dataLabels-0 .dataLabel-0')\n    Expected: \"rgb(96, 131, 231)\"\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toHaveCSS\" with timeout 5000ms\n      - waiting for locator('.chart .dataLabels-0 .dataLabel-0')\n      53 |     for await (const [j, item] of Object.entries(dataset.data)) {\n      54 |       const dataLabel = page.locator(`.chart .dataLabels-${i} .dataLabel-${j}`)\n    > 55 |       await expect(dataLabel).toHaveCSS('fill', lineStyle.stroke)\n         |                               ^\n      56 |     }\n      57 |   }\n      58 | })\n        at ./task-5.spec.js:55:31\n    Error Context: test-results/task-5-LineChart-dataLabels-color-chromium/error-context.md\n  4) [chromium] › test/task-5.spec.js:59:1 › LineChart | dataLabels layout ─────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.evaluate: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.chart .dataLabels-0')\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at ./task-5.spec.js:62:34\n    Error Context: test-results/task-5-LineChart-dataLabels-layout-chromium/error-context.md\n  4 failed\n    [chromium] › test/task-5.spec.js:31:1 › LineChart | check #dataLabels ──────────────────────────\n    [chromium] › test/task-5.spec.js:37:1 › LineChart | dataLabels ─────────────────────────────────\n    [chromium] › test/task-5.spec.js:46:1 › LineChart | dataLabels color ───────────────────────────\n    [chromium] › test/task-5.spec.js:59:1 › LineChart | dataLabels layout ──────────────────────────\n  30 passed (33.0s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/Chart.js
import { col, getColor } from './ChartTheme'
import { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'

export class Chart {
  /** @type {SVGElement} */
  svg
  /** @type {ChartConfig} */
  config

  /**
   * @param {ChartConfig} config
   */
  constructor(config) {
    this.config = config

    const svg = document.createElementNS(SVG_NS, 'svg')
    svg.setAttribute('id', config.id)
    svg.setAttribute('class', `chart ${config.type}`)
    svg.setAttribute('viewBox', '0 0 100 70')
    // svg.setAttribute('data-config', JSON.stringify({ ...config }))
    this.svg = svg

    const {
      data: { labels, datasets },
      options,
    } = config
    const values = getMinMaxValue(datasets)
    this.isDatasetsHidden = options?.datasets === false
    this.isLegendsHidden = options?.legends === false
    this.isGridsHidden = options?.grids === false
    this.isAxesHidden = options?.axes === false
    this.isDataLabelsHidden = options?.dataLabels === false

    // utils
    const LEN = (this.LEN = labels.length)
    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)
    const W = (this.W = 100)
    const H = (this.H = 70)
    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })
    if (this.isLegendsHidden) PAD.t = 2
    else PAD.t = 15 // increase top padding for legends
    if (this.isAxesHidden) {
      PAD.l = 2
      PAD.b = 2
    }
    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count
    this.GRID_Y = 5 // vertical grid rects count
    this.MAX_V = values.max
    this.MIN_V = values.min
    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top
    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top
    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom
    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom
    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height
    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width
    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN

    this.HIDDEN = 'hidden'
    this.SELECTED = 'selected'
  }

  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawXAxes()} 
      ${this.drawYAxes()} 
      ${this.drawGrids()} 
      ${this.drawDatasets()}
      ${this.drawPoints()}
      ${this.drawDataLabels()}
    `

    this.onAfterDraw()
  }

  onBeforeDraw() {}

  onAfterDraw() {
    // this.debug()
  }

  drawLegends() {
    if (this.isLegendsHidden) return ''

    const { datasets } = this.config.data
    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 10 + i * 20
        const y = 5
        return `
          <g class="legend legend-${i}">
            <circle cx="${x}" cy="${y}" fill="${c}" />
            <text x="${x + 2}" y="${y + 1}">${dataset.label}</text>
          </g>
        `
      })
      .join('')

    return `<g class="legends">${legendsHtml}</g>`
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = getIndexArray(GRID_X + 1)
      .map((i) => {
        const x = PLB.x + DW * i
        return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
      })
      .join('')

    const gridYs = getIndexArray(GRID_Y + 1)
      .map((i) => {
        const y = PLB.y - DH * i
        return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
      })
      .join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const xLabels = labels
      .map(
        (label, i) =>
          `<text class="label label-${i}" x="${PLB.x + DW * i}" y="${H - PAD.b / 2}" text-anchor="${
            i === LEN - 1 ? 'end' : 'middle'
          }">${label}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawYAxes() {
    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const DV = (MAX_V - MIN_V) / GRID_Y
    const yLabels = getIndexArray(GRID_Y + 1)
      .map(
        (i) =>
          `<text class="label label-${i}" x="${PLB.x - 1}" y="${
            PLB.y - DH * i + (i === 0 ? 0 : 1)
          }" text-anchor="end">${MIN_V + DV * i}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-y">
  <polyline class="axis axis-y" points="${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}" ${arrow} />
  ${yLabels}
</g>`
  }

  drawDatasets() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawPoints() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawDataLabels() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    return -1
  }

  /**
   * @param {number} v
   */
  getY(v) {
    const { PLB } = this
    return PLB.y - this.getHeight(v)
  }

  /**
   * @param {number} v
   */
  getHeight(v) {
    const { H, MAX_V, MIN_V, PAD } = this
    const H1 = H - PAD.t - PAD.b
    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1
  }

  /**
   * @param {ChartConfig} config
   * @returns {Promise<Chart>}
   */
  static async create(config) {
    const { type } = config
    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`
    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]
    return new ChartClass(config)
  }
}
```

```scss
common/Chart.scss
@use './config';

.chart {
  display: block;
  width: 100%;
  height: 100%;

  &:nth-child(4n + 2),
  &:nth-child(4n + 3) {
    background-color: #f6f6f6;
  }

  .hidden {
    display: none;
  }

  .debug {
    fill: #ccc;
    text-anchor: end;
  }

  polyline,
  line {
    stroke: black;
    stroke-width: 0.2;
    fill: none;
    stroke-linecap: round;
    stroke-linejoin: round;
  }

  text {
    font-size: 2px;
  }

  .legends {
    .legend {
      cursor: pointer;

      &:hover {
        opacity: 0.6;
      }

      &.hidden {
        display: block;
        opacity: 0.3;
      }

      circle {
        r: 1;
      }

      text {
        text-anchor: start;
      }
    }
  }

  .grids {
    .grid {
      stroke: #ddd;
      stroke-width: 0.1;
    }

    .grid-x {
      &.selected {
        stroke: #aaa;
        stroke-width: 0.2;
        stroke-dasharray: 0.5 0.5;
      }
    }
  }

  .axes {
    .axis {
      stroke: #ddd;
      stroke-width: 0.4;
    }
  }

  .datasets {
    .dataset {
      stroke-width: 0.4;
      fill: none;
    }
  }

  // .points {
  // }

  .dataLabels {
    text.dataLabel {
      text-anchor: middle;
      stroke-width: 0.1;
    }
  }
}
```

```javascript
common/ChartTheme.js
const theme = 'default'

export const themes = {
  default: {
    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],
  },
  dark: {
    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],
  },
}

export function getColor(index) {
  const colors = themes[theme].colors
  return colors[index % colors.length]
}

export const col = getColor
```

```javascript
common/LineChart.js
import { Chart } from './Chart'
import { col } from './ChartTheme'
import { Point } from './util'

export class LineChart extends Chart {
  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { pointStyle } = config.options || {}

    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.8" fill="${c}" />`
          } else if (pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.8}" y="${y - 0.8}" width="1.6" height="1.6" fill="${c}" />`
          }
        }).join('')

        return `<g class="points points-${i}">${pointElements}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 1
          
          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    const { DW, PLB } = this
    const { x, y } = point
    if (x < PLB.x || y < this.PLT.y) return -1

    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))
    const index = Math.floor((indexForHalfDW + 1) / 2)
    // console.log({ x, DW, index })
    return index
  }
}
```

```scss
common/config.scss
$color: #333;
$bgColor: #f5f5f5;
$primary: #4a90e2;
$border-radius: 4px;
$padding: 20px;

body {
  margin: 0;
  color: $color;
  background-color: $bgColor;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
}

.root {
  display: flex;
  padding: $padding;
  gap: 30px;

  #configs {
    flex:1;
    display: flex;
    flex-direction: column;
    gap: 20px;
    padding: 24px;
    background: white;
    border-radius: $border-radius;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);

    label {
      display: flex;
      flex-direction: column;
      gap: 8px;
      font-weight: 500;

      &:has(input[type='checkbox']) {
        flex-direction: row;
        align-items: center;
        gap: 8px;
      }
    }

    select,
    input[type='checkbox'] {
      padding: 8px;
      border: 1px solid #ddd;
      border-radius: $border-radius;
      width: 100%;

      &:focus {
        outline: none;
        border-color: $primary;
      }

      &[multiple] {
        height: 70px;
      }
    }

    input[type='checkbox'] {
      width: auto;
      margin: 0;
      cursor: pointer;
    }
  }

  #chart {
    width: 70vw;
    height: 49vw;
    background: white;
    border-radius: $border-radius;
    // padding: $padding;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  }
}
```

```javascript
common/util.js
/**
 * @param {string} selector
 * @returns {any}
 */
export function $(selector) {
  return document.querySelector(selector)
}

/**
 * @param {string} selector
 * @returns {any[]}
 */
export function $All(selector) {
  return [...document.querySelectorAll(selector)]
}

export const SVG_NS = 'http://www.w3.org/2000/svg'

export class ChartConfig {
  /** @type {string} */
  id
  /** @type {string} */
  type
  /** @type {ChartData} */
  data
  /** @type {ChartOptions=} */
  options
}

export class ChartData {
  /** @type {string[]} */
  labels
  /** @type {ChartDataset[]} */
  datasets = []
}

export class ChartDataset {
  /** @type {string} */
  label
  /** @type {number[]} */
  data
  /** @type {boolean} */
  hidden
}

export class ChartOptions {
  /** @type {boolean} */
  legends
  /** @type {boolean} */
  grids
  /** @type {boolean} */
  axes
  /** @type {boolean} */
  datasets
  /** @type {boolean} */
  lineSmooth
  /** @type {string} */
  pointStyle
  /** @type {boolean} */
  dataLabels
  /** @type {boolean} */
  tooltips
  /** @type {boolean} */
  axesArrows
  /** @type {number} */
  gridXCount
}

export class Point {
  /** @type {number} */
  x
  /** @type {number} */
  y

  /**
   * @param {Point} point
   * @param {Rect} rect
   */
  static isInRect(point, rect) {
    return (
      point.x >= rect.x &&
      point.x <= rect.x + rect.width &&
      point.y >= rect.y &&
      point.y <= rect.y + rect.height
    )
  }
}

export class Rect {
  /** @type {number} */
  x
  /** @type {number} */
  y
  /** @type {number} */
  width
  /** @type {number} */
  height
}

export function getIndexArray(length) {
  const arr = []
  for (let i = 0; i < length; i++) {
    arr.push(i)
  }
  return arr
  // return new Array(length).fill(0)
}

export const { min, max, abs } = Math

/**
 *
 * @param {ChartDataset[]} datasets
 */
export function getMinMaxValue(datasets) {
  return {
    min: min(...datasets.map((d) => min(...d.data))),
    max: max(...datasets.map((d) => max(...d.data))),
  }
}

export const DENSITY = document.body.clientWidth / 2 / 100
export const RAD = Math.PI / 180
```

```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Chart</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <div id="configs">
        <label
          >Chart Type:<br />
          <select id="type">
            <option value="line">Line Chart</option>
            <option value="smoothLine">SmoothLine Chart</option>
            <option value="scatter">Scatter Chart</option>
            <option value="step">Step Chart</option>
            <option value="area">Area Chart</option>
            <option value="bar">Bar Chart</option>
            <option value="pie">Pie Chart</option>
            <option value="doughnut">Doughnut Chart</option>
          </select>
        </label>

        <label><input type="checkbox" id="axes" checked /> Axes</label>
        <label><input type="checkbox" id="grids" checked /> Grids</label>
        <label><input type="checkbox" id="legends" checked /> Legends</label>
        <label><input type="checkbox" id="dataLabels" /> DataLabels</label>

        <label
          >Select PointStyle<br />
          <select id="pointStyle">
            <option value=""></option>
            <option value="circle">circle</option>
            <option value="rect">rect</option>
          </select>
        </label>

        <label
          >Y Value(s):<br />
          <select id="datasets" multiple>
            <option value="Pass@2" selected>Pass@2</option>
            <option value="Pass@1" selected>Pass@1</option>
            <option value="Error@1" selected>Error@1</option>
          </select>
        </label>
      </div>
      <div id="chart"></div>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```

```javascript
index.js
import { data } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  
  await createChart()
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  const legendsElement = document.querySelector('#legends')
  const dataLabelsElement = document.querySelector('#dataLabels')
  const pointStyleElement = document.querySelector('#pointStyle')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  const legends = legendsElement ? legendsElement.checked : true
  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false
  const pointStyle = pointStyleElement ? pointStyleElement.value : ''
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids,
      legends: legends,
      dataLabels: dataLabels,
      pointStyle: pointStyle
    }
  }
  
  const chart = new LineChart(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```

```scss
index.scss
@use './common/config';
@use './common/Chart';
```
# task-6 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = new LineChart(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "- Select `#pointStyle` to create `LineChart` instance:\n  - reuse function `createChart()`\n  - add new `options` attribute:\n    - pointStyle: the value of `#pointStyle`\n- In `./common/LineChart.js`, when `options.pointStyle` is `circle` or `rect`:\n  - append g element (class `points points-{index}`) inside `svg` for each `dataset`\n  - append points (each class `point point-{index}`, shape is `options.pointStyle`) inside `.points` for each item of `dataset.data`\n  - each point covers the `.dataset` line, distributes from left to right\n  - each point color is the same as `.dataset` line color\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Chart</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <div id="configs">
        <label
          >Chart Type:<br />
          <select id="type">
            <option value="line">Line Chart</option>
            <option value="smoothLine">SmoothLine Chart</option>
            <option value="scatter">Scatter Chart</option>
            <option value="step">Step Chart</option>
            <option value="area">Area Chart</option>
            <option value="bar">Bar Chart</option>
            <option value="pie">Pie Chart</option>
            <option value="doughnut">Doughnut Chart</option>
          </select>
        </label>

        <label><input type="checkbox" id="axes" checked /> Axes</label>
        <label><input type="checkbox" id="grids" checked /> Grids</label>
        <label><input type="checkbox" id="legends" checked /> Legends</label>
        <label><input type="checkbox" id="dataLabels" /> DataLabels</label>

        <label
          >Select PointStyle<br />
          <select id="pointStyle">
            <option value=""></option>
            <option value="circle">circle</option>
            <option value="rect">rect</option>
          </select>
        </label>

        <label
          >Y Value(s):<br />
          <select id="datasets" multiple>
            <option value="Pass@2" selected>Pass@2</option>
            <option value="Pass@1" selected>Pass@1</option>
            <option value="Error@1" selected>Error@1</option>
          </select>
        </label>
      </div>
      <div id="chart"></div>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```

```javascript
index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', createChart)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  
  await createChart()
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  const legendsElement = document.querySelector('#legends')
  const dataLabelsElement = document.querySelector('#dataLabels')
  const pointStyleElement = document.querySelector('#pointStyle')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  const legends = legendsElement ? legendsElement.checked : true
  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false
  const pointStyle = pointStyleElement ? pointStyleElement.value : ''
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids,
      legends: legends,
      dataLabels: dataLabels,
      pointStyle: pointStyle
    }
  }
  
  const chart = await Chart.create(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```

```javascript
common/LineChart.js
import { Chart } from './Chart'
import { col } from './ChartTheme'
import { Point } from './util'

export class LineChart extends Chart {
  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { pointStyle } = config.options || {}

    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.8" fill="${c}" />`
          } else if (pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.8}" y="${y - 0.8}" width="1.6" height="1.6" fill="${c}" />`
          }
        }).join('')

        return `<g class="points points-${i}">${pointElements}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 1
          
          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    const { DW, PLB } = this
    const { x, y } = point
    if (x < PLB.x || y < this.PLT.y) return -1

    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))
    const index = Math.floor((indexForHalfDW + 1) / 2)
    // console.log({ x, DW, index })
    return index
  }
}
```
# task-7 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "In `./common/LineChart.js`:\n- append an initially hidden g element (class `tooltips hidden`) inside `svg`\n- when mouse hovers over the `.datasets` area in `svg`, display `.tooltips` near the mouse position\n  - select the `.grid-x` (class `selected`) that is horizontally closest to the mouse \n  - append rect element (class `bg`) inside `.tooltips`\n  - in `.tooltips`, show all data items from the `.dataset` that corresponds to the selected `.grid-x`\n- when mouse not hovers over `.datasets` area in `svg`, hide `.tooltips` (add class `hidden`)\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/LineChart.js
import { Chart } from './Chart'
import { col } from './ChartTheme'
import { Point } from './util'

export class LineChart extends Chart {
  constructor(config) {
    super(config)
    this.tooltipVisible = false
  }

  draw() {
    super.draw()
    
    // Add tooltips container
    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    tooltipsElement.setAttribute('class', 'tooltips hidden')
    this.svg.appendChild(tooltipsElement)
    
    // Add event listeners for tooltip functionality
    const datasetsElement = this.svg.querySelector('.datasets')
    if (datasetsElement) {
      datasetsElement.addEventListener('mousemove', (e) => this.handleMouseMove(e))
      datasetsElement.addEventListener('mouseleave', () => this.hideTooltip())
    }
  }

  handleMouseMove(e) {
    const rect = this.svg.getBoundingClientRect()
    const x = ((e.clientX - rect.left) / rect.width) * 100
    const y = ((e.clientY - rect.top) / rect.height) * 70
    
    this.showTooltip(x, y)
  }

  showTooltip(mouseX, mouseY) {
    const { DW, PLB, config } = this
    const { labels, datasets } = config.data
    
    // Find closest grid-x
    const gridIndex = Math.round((mouseX - PLB.x) / DW)
    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))
    
    // Update grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach((grid, i) => {
      if (i === clampedIndex) {
        grid.classList.add('selected')
      } else {
        grid.classList.remove('selected')
      }
    })
    
    // Show tooltip
    const tooltipsElement = this.svg.querySelector('.tooltips')
    tooltipsElement.classList.remove('hidden')
    
    // Clear existing tooltip content
    tooltipsElement.innerHTML = ''
    
    // Add background rect
    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
    bgRect.setAttribute('class', 'bg')
    bgRect.setAttribute('x', mouseX)
    bgRect.setAttribute('y', mouseY - 5)
    bgRect.setAttribute('width', '20')
    bgRect.setAttribute('height', datasets.length * 3 + 2)
    bgRect.setAttribute('fill', 'rgba(255, 255, 255, 0.9)')
    bgRect.setAttribute('stroke', '#ccc')
    bgRect.setAttribute('stroke-width', '0.1')
    tooltipsElement.appendChild(bgRect)
    
    // Add tooltip content
    const label = labels[clampedIndex]
    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
    labelText.setAttribute('x', mouseX + 1)
    labelText.setAttribute('y', mouseY - 2)
    labelText.setAttribute('font-size', '1.5')
    labelText.setAttribute('font-weight', 'bold')
    labelText.textContent = label
    tooltipsElement.appendChild(labelText)
    
    datasets.forEach((dataset, i) => {
      const value = dataset.data[clampedIndex]
      const color = col(i)
      
      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      dataText.setAttribute('x', mouseX + 1)
      dataText.setAttribute('y', mouseY + 1 + i * 3)
      dataText.setAttribute('font-size', '1.2')
      dataText.setAttribute('fill', color)
      dataText.textContent = `${dataset.label}: ${value}`
      tooltipsElement.appendChild(dataText)
    })
  }

  hideTooltip() {
    const tooltipsElement = this.svg.querySelector('.tooltips')
    if (tooltipsElement) {
      tooltipsElement.classList.add('hidden')
    }
    
    // Remove grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach(grid => {
      grid.classList.remove('selected')
    })
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { pointStyle } = config.options || {}

    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.8" fill="${c}" />`
          } else if (pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.8}" y="${y - 0.8}" width="1.6" height="1.6" fill="${c}" />`
          }
        }).join('')

        return `<g class="points points-${i}">${pointElements}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 1
          
          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    const { DW, PLB } = this
    const { x, y } = point
    if (x < PLB.x || y < this.PLT.y) return -1

    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))
    const index = Math.floor((indexForHalfDW + 1) / 2)
    // console.log({ x, DW, index })
    return index
  }
}
```
# task-7 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    const datasetsElement = this.svg.querySelector('.datasets')\n    if (datasetsElement) {\n      datasetsElement.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n      datasetsElement.addEventListener('mouseleave', () => this.hideTooltip())\n    }\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const x = ((e.clientX - rect.left) / rect.width) * 100\n    const y = ((e.clientY - rect.top) / rect.height) * 70\n    \n    this.showTooltip(x, y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', mouseX)\n    bgRect.setAttribute('y', mouseY - 5)\n    bgRect.setAttribute('width', '20')\n    bgRect.setAttribute('height', datasets.length * 3 + 2)\n    bgRect.setAttribute('fill', 'rgba(255, 255, 255, 0.9)')\n    bgRect.setAttribute('stroke', '#ccc')\n    bgRect.setAttribute('stroke-width', '0.1')\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', mouseX + 1)\n    labelText.setAttribute('y', mouseY - 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', mouseX + 1)\n      dataText.setAttribute('y', mouseY + 1 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "In `./common/LineChart.js`:\n- append an initially hidden g element (class `tooltips hidden`) inside `svg`\n- when mouse hovers over the `.datasets` area in `svg`, display `.tooltips` near the mouse position\n  - select the `.grid-x` (class `selected`) that is horizontally closest to the mouse \n  - append rect element (class `bg`) inside `.tooltips`\n  - in `.tooltips`, show all data items from the `.dataset` that corresponds to the selected `.grid-x`\n- when mouse not hovers over `.datasets` area in `svg`, hide `.tooltips` (add class `hidden`)\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/LineChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 7\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec \nRunning 45 tests using 6 workers\n  1) [chromium] › test/task-7.spec.js:30:1 › LineChart | tooltips | show ───────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator: locator('.chart .grid-x-2')\n    Expected pattern: /selected/i\n    Received string:  \"grid grid-x grid-x-2\"\n    Timeout: 5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('.chart .grid-x-2')\n        9 × locator resolved to <polyline points=\"54 60, 54 15\" class=\"grid grid-x grid-x-2\"></polyline>\n          - unexpected value \"grid grid-x grid-x-2\"\n      32 |\n      33 |   await page.locator('.chart').hover()\n    > 34 |   await expect(grid2).toHaveClass(/selected/i)\n         |                       ^\n      35 |   await expect(tooltips).not.toHaveClass(/hidden/i)\n      36 | })\n      37 |\n        at ./task-7.spec.js:34:23\n    Error Context: test-results/task-7-LineChart-tooltips-show-chromium/error-context.md\n  2) [chromium] › test/task-7.spec.js:39:1 › LineChart | tooltips | hide ───────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator: locator('.chart .grid-x-2')\n    Expected pattern: /selected/i\n    Received string:  \"grid grid-x grid-x-2\"\n    Timeout: 5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('.chart .grid-x-2')\n        9 × locator resolved to <polyline points=\"54 60, 54 15\" class=\"grid grid-x grid-x-2\"></polyline>\n          - unexpected value \"grid grid-x grid-x-2\"\n      41 |\n      42 |   await page.locator('.chart').hover()\n    > 43 |   await expect(grid2).toHaveClass(/selected/i)\n         |                       ^\n      44 |   await expect(tooltips).not.toHaveClass(/hidden/i)\n      45 |\n      46 |   await page.locator('.chart .legend-0 circle').hover()\n        at ./task-7.spec.js:43:23\n    Error Context: test-results/task-7-LineChart-tooltips-hide-chromium/error-context.md\n  3) [chromium] › test/task-7.spec.js:51:1 › LineChart | tooltips | position ───────────────────────\n    Error: expect(locator).not.toHaveClass(expected) failed\n    Locator: locator('.chart .tooltips')\n    Expected pattern: not /hidden/i\n    Received string: \"tooltips hidden\"\n    Timeout: 5000ms\n    Call log:\n      - Expect \"not toHaveClass\" with timeout 5000ms\n      - waiting for locator('.chart .tooltips')\n        9 × locator resolved to <g class=\"tooltips hidden\"></g>\n          - unexpected value \"tooltips hidden\"\n      52 |   const tooltips = page.locator('.chart .tooltips')\n      53 |   await page.locator('.chart').hover()\n    > 54 |   await expect(tooltips).not.toHaveClass(/hidden/i)\n         |                              ^\n      55 |\n      56 |   const offset = await getOffsetByLocator(page.locator('.chart'))\n      57 |   const offset1 = await getOffsetByLocator(tooltips)\n        at ./task-7.spec.js:54:30\n    Error Context: test-results/task-7-LineChart-tooltips-position-chromium/error-context.md\n  4) [chromium] › test/task-7.spec.js:63:1 › LineChart | tooltips | content ────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.evaluate: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.chart .tooltips .bg')\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at ./task-7.spec.js:65:20\n    Error Context: test-results/task-7-LineChart-tooltips-content-chromium/error-context.md\n  4 failed\n    [chromium] › test/task-7.spec.js:30:1 › LineChart | tooltips | show ────────────────────────────\n    [chromium] › test/task-7.spec.js:39:1 › LineChart | tooltips | hide ────────────────────────────\n    [chromium] › test/task-7.spec.js:51:1 › LineChart | tooltips | position ────────────────────────\n    [chromium] › test/task-7.spec.js:63:1 › LineChart | tooltips | content ─────────────────────────\n  41 passed (33.2s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/Chart.js
import { col, getColor } from './ChartTheme'
import { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'

export class Chart {
  /** @type {SVGElement} */
  svg
  /** @type {ChartConfig} */
  config

  /**
   * @param {ChartConfig} config
   */
  constructor(config) {
    this.config = config

    const svg = document.createElementNS(SVG_NS, 'svg')
    svg.setAttribute('id', config.id)
    svg.setAttribute('class', `chart ${config.type}`)
    svg.setAttribute('viewBox', '0 0 100 70')
    // svg.setAttribute('data-config', JSON.stringify({ ...config }))
    this.svg = svg

    const {
      data: { labels, datasets },
      options,
    } = config
    const values = getMinMaxValue(datasets)
    this.isDatasetsHidden = options?.datasets === false
    this.isLegendsHidden = options?.legends === false
    this.isGridsHidden = options?.grids === false
    this.isAxesHidden = options?.axes === false
    this.isDataLabelsHidden = options?.dataLabels === false

    // utils
    const LEN = (this.LEN = labels.length)
    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)
    const W = (this.W = 100)
    const H = (this.H = 70)
    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })
    if (this.isLegendsHidden) PAD.t = 2
    else PAD.t = 15 // increase top padding for legends
    if (this.isAxesHidden) {
      PAD.l = 2
      PAD.b = 2
    }
    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count
    this.GRID_Y = 5 // vertical grid rects count
    this.MAX_V = values.max
    this.MIN_V = values.min
    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top
    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top
    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom
    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom
    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height
    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width
    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN

    this.HIDDEN = 'hidden'
    this.SELECTED = 'selected'
  }

  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawXAxes()} 
      ${this.drawYAxes()} 
      ${this.drawGrids()} 
      ${this.drawDatasets()}
      ${this.drawPoints()}
      ${this.drawDataLabels()}
    `

    this.onAfterDraw()
  }

  onBeforeDraw() {}

  onAfterDraw() {
    // this.debug()
  }

  drawLegends() {
    if (this.isLegendsHidden) return ''

    const { datasets } = this.config.data
    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 10 + i * 20
        const y = 5
        return `
          <g class="legend legend-${i}">
            <circle cx="${x}" cy="${y}" fill="${c}" />
            <text x="${x + 2}" y="${y + 1}">${dataset.label}</text>
          </g>
        `
      })
      .join('')

    return `<g class="legends">${legendsHtml}</g>`
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = getIndexArray(GRID_X + 1)
      .map((i) => {
        const x = PLB.x + DW * i
        return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
      })
      .join('')

    const gridYs = getIndexArray(GRID_Y + 1)
      .map((i) => {
        const y = PLB.y - DH * i
        return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
      })
      .join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const xLabels = labels
      .map(
        (label, i) =>
          `<text class="label label-${i}" x="${PLB.x + DW * i}" y="${H - PAD.b / 2}" text-anchor="${
            i === LEN - 1 ? 'end' : 'middle'
          }">${label}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawYAxes() {
    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const DV = (MAX_V - MIN_V) / GRID_Y
    const yLabels = getIndexArray(GRID_Y + 1)
      .map(
        (i) =>
          `<text class="label label-${i}" x="${PLB.x - 1}" y="${
            PLB.y - DH * i + (i === 0 ? 0 : 1)
          }" text-anchor="end">${MIN_V + DV * i}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-y">
  <polyline class="axis axis-y" points="${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}" ${arrow} />
  ${yLabels}
</g>`
  }

  drawDatasets() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawPoints() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawDataLabels() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    return -1
  }

  /**
   * @param {number} v
   */
  getY(v) {
    const { PLB } = this
    return PLB.y - this.getHeight(v)
  }

  /**
   * @param {number} v
   */
  getHeight(v) {
    const { H, MAX_V, MIN_V, PAD } = this
    const H1 = H - PAD.t - PAD.b
    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1
  }

  /**
   * @param {ChartConfig} config
   * @returns {Promise<Chart>}
   */
  static async create(config) {
    const { type } = config
    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`
    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]
    return new ChartClass(config)
  }
}
```

```scss
common/Chart.scss
@use './config';

.chart {
  display: block;
  width: 100%;
  height: 100%;

  &:nth-child(4n + 2),
  &:nth-child(4n + 3) {
    background-color: #f6f6f6;
  }

  .hidden {
    display: none;
  }

  .debug {
    fill: #ccc;
    text-anchor: end;
  }

  polyline,
  line {
    stroke: black;
    stroke-width: 0.2;
    fill: none;
    stroke-linecap: round;
    stroke-linejoin: round;
  }

  text {
    font-size: 2px;
  }

  .legends {
    .legend {
      cursor: pointer;

      &:hover {
        opacity: 0.6;
      }

      &.hidden {
        display: block;
        opacity: 0.3;
      }

      circle {
        r: 1;
      }

      text {
        text-anchor: start;
      }
    }
  }

  .grids {
    .grid {
      stroke: #ddd;
      stroke-width: 0.1;
    }

    .grid-x {
      &.selected {
        stroke: #aaa;
        stroke-width: 0.2;
        stroke-dasharray: 0.5 0.5;
      }
    }
  }

  .axes {
    .axis {
      stroke: #ddd;
      stroke-width: 0.4;
    }
  }

  .datasets {
    .dataset {
      stroke-width: 0.4;
      fill: none;
    }
  }

  // .points {
  // }

  .dataLabels {
    text.dataLabel {
      text-anchor: middle;
      stroke-width: 0.1;
    }
  }

  .tooltips {
    pointer-events: none;

    .bg {
      stroke: #ccc;
      stroke-width: 0.1;
      fill: rgba(255, 255, 255, 0.9);
    }

    text {
      font-size: 1.2px;
    }
  }
}
```

```javascript
common/ChartTheme.js
const theme = 'default'

export const themes = {
  default: {
    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],
  },
  dark: {
    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],
  },
}

export function getColor(index) {
  const colors = themes[theme].colors
  return colors[index % colors.length]
}

export const col = getColor
```

```javascript
common/LineChart.js
import { Chart } from './Chart'
import { col } from './ChartTheme'
import { Point } from './util'

export class LineChart extends Chart {
  constructor(config) {
    super(config)
    this.tooltipVisible = false
  }

  draw() {
    super.draw()
    
    // Add tooltips container
    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    tooltipsElement.setAttribute('class', 'tooltips hidden')
    this.svg.appendChild(tooltipsElement)
    
    // Add event listeners for tooltip functionality
    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))
    this.svg.addEventListener('mouseleave', () => this.hideTooltip())
  }

  handleMouseMove(e) {
    const rect = this.svg.getBoundingClientRect()
    const svgPoint = this.svg.createSVGPoint()
    svgPoint.x = e.clientX
    svgPoint.y = e.clientY
    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())
    
    // Check if mouse is over datasets area
    const { PLB, PLT, PRB } = this
    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {
      this.hideTooltip()
      return
    }
    
    this.showTooltip(svgCoords.x, svgCoords.y)
  }

  showTooltip(mouseX, mouseY) {
    const { DW, PLB, config } = this
    const { labels, datasets } = config.data
    
    // Find closest grid-x
    const gridIndex = Math.round((mouseX - PLB.x) / DW)
    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))
    
    // Update grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach((grid, i) => {
      if (i === clampedIndex) {
        grid.classList.add('selected')
      } else {
        grid.classList.remove('selected')
      }
    })
    
    // Show tooltip
    const tooltipsElement = this.svg.querySelector('.tooltips')
    tooltipsElement.classList.remove('hidden')
    
    // Clear existing tooltip content
    tooltipsElement.innerHTML = ''
    
    // Calculate tooltip dimensions
    const tooltipWidth = 20
    const tooltipHeight = datasets.length * 3 + 4
    
    // Position tooltip near mouse but keep it within bounds
    let tooltipX = mouseX + 2
    let tooltipY = mouseY - tooltipHeight / 2
    
    // Keep tooltip within chart bounds
    if (tooltipX + tooltipWidth > this.PRB.x) {
      tooltipX = mouseX - tooltipWidth - 2
    }
    if (tooltipY < this.PLT.y) {
      tooltipY = this.PLT.y
    }
    if (tooltipY + tooltipHeight > this.PLB.y) {
      tooltipY = this.PLB.y - tooltipHeight
    }
    
    // Add background rect
    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
    bgRect.setAttribute('class', 'bg')
    bgRect.setAttribute('x', tooltipX)
    bgRect.setAttribute('y', tooltipY)
    bgRect.setAttribute('width', tooltipWidth)
    bgRect.setAttribute('height', tooltipHeight)
    tooltipsElement.appendChild(bgRect)
    
    // Add tooltip content
    const label = labels[clampedIndex]
    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
    labelText.setAttribute('x', tooltipX + 1)
    labelText.setAttribute('y', tooltipY + 2)
    labelText.setAttribute('font-size', '1.5')
    labelText.setAttribute('font-weight', 'bold')
    labelText.textContent = label
    tooltipsElement.appendChild(labelText)
    
    datasets.forEach((dataset, i) => {
      const value = dataset.data[clampedIndex]
      const color = col(i)
      
      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      dataText.setAttribute('x', tooltipX + 1)
      dataText.setAttribute('y', tooltipY + 4 + i * 3)
      dataText.setAttribute('font-size', '1.2')
      dataText.setAttribute('fill', color)
      dataText.textContent = `${dataset.label}: ${value}`
      tooltipsElement.appendChild(dataText)
    })
  }

  hideTooltip() {
    const tooltipsElement = this.svg.querySelector('.tooltips')
    if (tooltipsElement) {
      tooltipsElement.classList.add('hidden')
    }
    
    // Remove grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach(grid => {
      grid.classList.remove('selected')
    })
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { pointStyle } = config.options || {}

    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.8" fill="${c}" />`
          } else if (pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.8}" y="${y - 0.8}" width="1.6" height="1.6" fill="${c}" />`
          }
        }).join('')

        return `<g class="points points-${i}">${pointElements}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 1
          
          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    const { DW, PLB } = this
    const { x, y } = point
    if (x < PLB.x || y < this.PLT.y) return -1

    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))
    const index = Math.floor((indexForHalfDW + 1) / 2)
    // console.log({ x, DW, index })
    return index
  }
}
```

```scss
common/config.scss
$color: #333;
$bgColor: #f5f5f5;
$primary: #4a90e2;
$border-radius: 4px;
$padding: 20px;

body {
  margin: 0;
  color: $color;
  background-color: $bgColor;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
}

.root {
  display: flex;
  padding: $padding;
  gap: 30px;

  #configs {
    flex:1;
    display: flex;
    flex-direction: column;
    gap: 20px;
    padding: 24px;
    background: white;
    border-radius: $border-radius;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);

    label {
      display: flex;
      flex-direction: column;
      gap: 8px;
      font-weight: 500;

      &:has(input[type='checkbox']) {
        flex-direction: row;
        align-items: center;
        gap: 8px;
      }
    }

    select,
    input[type='checkbox'] {
      padding: 8px;
      border: 1px solid #ddd;
      border-radius: $border-radius;
      width: 100%;

      &:focus {
        outline: none;
        border-color: $primary;
      }

      &[multiple] {
        height: 70px;
      }
    }

    input[type='checkbox'] {
      width: auto;
      margin: 0;
      cursor: pointer;
    }
  }

  #chart {
    width: 70vw;
    height: 49vw;
    background: white;
    border-radius: $border-radius;
    // padding: $padding;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  }
}
```

```javascript
common/util.js
/**
 * @param {string} selector
 * @returns {any}
 */
export function $(selector) {
  return document.querySelector(selector)
}

/**
 * @param {string} selector
 * @returns {any[]}
 */
export function $All(selector) {
  return [...document.querySelectorAll(selector)]
}

export const SVG_NS = 'http://www.w3.org/2000/svg'

export class ChartConfig {
  /** @type {string} */
  id
  /** @type {string} */
  type
  /** @type {ChartData} */
  data
  /** @type {ChartOptions=} */
  options
}

export class ChartData {
  /** @type {string[]} */
  labels
  /** @type {ChartDataset[]} */
  datasets = []
}

export class ChartDataset {
  /** @type {string} */
  label
  /** @type {number[]} */
  data
  /** @type {boolean} */
  hidden
}

export class ChartOptions {
  /** @type {boolean} */
  legends
  /** @type {boolean} */
  grids
  /** @type {boolean} */
  axes
  /** @type {boolean} */
  datasets
  /** @type {boolean} */
  lineSmooth
  /** @type {string} */
  pointStyle
  /** @type {boolean} */
  dataLabels
  /** @type {boolean} */
  tooltips
  /** @type {boolean} */
  axesArrows
  /** @type {number} */
  gridXCount
}

export class Point {
  /** @type {number} */
  x
  /** @type {number} */
  y

  /**
   * @param {Point} point
   * @param {Rect} rect
   */
  static isInRect(point, rect) {
    return (
      point.x >= rect.x &&
      point.x <= rect.x + rect.width &&
      point.y >= rect.y &&
      point.y <= rect.y + rect.height
    )
  }
}

export class Rect {
  /** @type {number} */
  x
  /** @type {number} */
  y
  /** @type {number} */
  width
  /** @type {number} */
  height
}

export function getIndexArray(length) {
  const arr = []
  for (let i = 0; i < length; i++) {
    arr.push(i)
  }
  return arr
  // return new Array(length).fill(0)
}

export const { min, max, abs } = Math

/**
 *
 * @param {ChartDataset[]} datasets
 */
export function getMinMaxValue(datasets) {
  return {
    min: min(...datasets.map((d) => min(...d.data))),
    max: max(...datasets.map((d) => max(...d.data))),
  }
}

export const DENSITY = document.body.clientWidth / 2 / 100
export const RAD = Math.PI / 180
```

```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Chart</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <div id="configs">
        <label
          >Chart Type:<br />
          <select id="type">
            <option value="line">Line Chart</option>
            <option value="smoothLine">SmoothLine Chart</option>
            <option value="scatter">Scatter Chart</option>
            <option value="step">Step Chart</option>
            <option value="area">Area Chart</option>
            <option value="bar">Bar Chart</option>
            <option value="pie">Pie Chart</option>
            <option value="doughnut">Doughnut Chart</option>
          </select>
        </label>

        <label><input type="checkbox" id="axes" checked /> Axes</label>
        <label><input type="checkbox" id="grids" checked /> Grids</label>
        <label><input type="checkbox" id="legends" checked /> Legends</label>
        <label><input type="checkbox" id="dataLabels" /> DataLabels</label>

        <label
          >Select PointStyle<br />
          <select id="pointStyle">
            <option value=""></option>
            <option value="circle">circle</option>
            <option value="rect">rect</option>
          </select>
        </label>

        <label
          >Y Value(s):<br />
          <select id="datasets" multiple>
            <option value="Pass@2" selected>Pass@2</option>
            <option value="Pass@1" selected>Pass@1</option>
            <option value="Error@1" selected>Error@1</option>
          </select>
        </label>
      </div>
      <div id="chart"></div>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```

```javascript
index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', createChart)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  
  await createChart()
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  const legendsElement = document.querySelector('#legends')
  const dataLabelsElement = document.querySelector('#dataLabels')
  const pointStyleElement = document.querySelector('#pointStyle')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  const legends = legendsElement ? legendsElement.checked : true
  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false
  const pointStyle = pointStyleElement ? pointStyleElement.value : ''
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids,
      legends: legends,
      dataLabels: dataLabels,
      pointStyle: pointStyle
    }
  }
  
  const chart = await Chart.create(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```

```scss
index.scss
@use './common/config';
@use './common/Chart';
```
# task-8 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "- In `./common/SmoothLineChart.js`, class `SmoothLineChart` inherits from `LineChart`, `SmoothLineChart`:\n  - replace all polylines with smooth curved lines inside `.datasets`\n- Select the option `SmoothLine Chart` of `#type` to create `SmoothLineChart` instance\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/SmoothLineChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class SmoothLineChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))
        
        if (points.length < 2) {
          return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points.map(p => `${p.x} ${p.y}`).join(',')}" />`
        }

        const pathData = this.createSmoothPath(points)
        return `<path class="dataset dataset-${i}" style="stroke:${c}; fill:none;" title="${d.label}" d="${pathData}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createSmoothPath(points) {
    if (points.length < 2) {
      return `M ${points[0].x} ${points[0].y}`
    }
    
    if (points.length === 2) {
      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`
    }

    let path = `M ${points[0].x} ${points[0].y}`

    for (let i = 1; i < points.length; i++) {
      const prev = points[i - 1]
      const curr = points[i]
      const next = points[i + 1]

      let cp1x, cp1y, cp2x, cp2y

      if (i === 1) {
        // First curve
        const tension = 0.3
        cp1x = prev.x + (curr.x - prev.x) * tension
        cp1y = prev.y + (curr.y - prev.y) * tension
        
        if (next) {
          cp2x = curr.x - (next.x - prev.x) * tension * 0.5
          cp2y = curr.y - (next.y - prev.y) * tension * 0.5
        } else {
          cp2x = curr.x - (curr.x - prev.x) * tension
          cp2y = curr.y - (curr.y - prev.y) * tension
        }
      } else if (i === points.length - 1) {
        // Last curve
        const tension = 0.3
        const prevPrev = points[i - 2]
        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5
        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5
        cp2x = curr.x - (curr.x - prev.x) * tension
        cp2y = curr.y - (curr.y - prev.y) * tension
      } else {
        // Middle curves
        const tension = 0.3
        const prevPrev = points[i - 2]
        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5
        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5
        cp2x = curr.x - (next.x - prev.x) * tension * 0.5
        cp2y = curr.y - (next.y - prev.y) * tension * 0.5
      }

      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`
    }

    return path
  }
}
```
# task-9 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "In `./common/Chart.js`, when click legend:\n- show (remove class `hidden`) or hide (add class `hidden`) `.dataset` lines, dataLabels, points\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/Chart.js
import { col, getColor } from './ChartTheme'
import { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'

export class Chart {
  /** @type {SVGElement} */
  svg
  /** @type {ChartConfig} */
  config

  /**
   * @param {ChartConfig} config
   */
  constructor(config) {
    this.config = config

    const svg = document.createElementNS(SVG_NS, 'svg')
    svg.setAttribute('id', config.id)
    svg.setAttribute('class', `chart ${config.type}`)
    svg.setAttribute('viewBox', '0 0 100 70')
    // svg.setAttribute('data-config', JSON.stringify({ ...config }))
    this.svg = svg

    const {
      data: { labels, datasets },
      options,
    } = config
    const values = getMinMaxValue(datasets)
    this.isDatasetsHidden = options?.datasets === false
    this.isLegendsHidden = options?.legends === false
    this.isGridsHidden = options?.grids === false
    this.isAxesHidden = options?.axes === false
    this.isDataLabelsHidden = options?.dataLabels === false

    // utils
    const LEN = (this.LEN = labels.length)
    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)
    const W = (this.W = 100)
    const H = (this.H = 70)
    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })
    if (this.isLegendsHidden) PAD.t = 2
    else PAD.t = 15 // increase top padding for legends
    if (this.isAxesHidden) {
      PAD.l = 2
      PAD.b = 2
    }
    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count
    this.GRID_Y = 5 // vertical grid rects count
    this.MAX_V = values.max
    this.MIN_V = values.min
    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top
    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top
    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom
    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom
    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height
    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width
    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN

    this.HIDDEN = 'hidden'
    this.SELECTED = 'selected'

    this.hiddenDatasets = new Set()
  }

  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawXAxes()} 
      ${this.drawYAxes()} 
      ${this.drawGrids()} 
      ${this.drawDatasets()}
      ${this.drawPoints()}
      ${this.drawDataLabels()}
    `

    this.onAfterDraw()
  }

  onBeforeDraw() {}

  onAfterDraw() {
    // this.debug()
    this.attachLegendListeners()
  }

  attachLegendListeners() {
    const legends = this.svg.querySelectorAll('.legend')
    legends.forEach((legend, index) => {
      legend.addEventListener('click', () => {
        this.toggleDataset(index)
      })
    })
  }

  toggleDataset(index) {
    const legend = this.svg.querySelector(`.legend-${index}`)
    const dataset = this.svg.querySelector(`.dataset-${index}`)
    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)
    const points = this.svg.querySelector(`.points-${index}`)

    if (this.hiddenDatasets.has(index)) {
      // Show dataset
      this.hiddenDatasets.delete(index)
      legend?.classList.remove(this.HIDDEN)
      dataset?.classList.remove(this.HIDDEN)
      dataLabels?.classList.remove(this.HIDDEN)
      points?.classList.remove(this.HIDDEN)
    } else {
      // Hide dataset
      this.hiddenDatasets.add(index)
      legend?.classList.add(this.HIDDEN)
      dataset?.classList.add(this.HIDDEN)
      dataLabels?.classList.add(this.HIDDEN)
      points?.classList.add(this.HIDDEN)
    }
  }

  drawLegends() {
    if (this.isLegendsHidden) return ''

    const { datasets } = this.config.data
    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 10 + i * 20
        const y = 5
        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''
        return `
          <g class="legend legend-${i} ${hiddenClass}">
            <circle cx="${x}" cy="${y}" fill="${c}" />
            <text x="${x + 2}" y="${y + 1}">${dataset.label}</text>
          </g>
        `
      })
      .join('')

    return `<g class="legends">${legendsHtml}</g>`
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = getIndexArray(GRID_X + 1)
      .map((i) => {
        const x = PLB.x + DW * i
        return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
      })
      .join('')

    const gridYs = getIndexArray(GRID_Y + 1)
      .map((i) => {
        const y = PLB.y - DH * i
        return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
      })
      .join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const xLabels = labels
      .map(
        (label, i) =>
          `<text class="label label-${i}" x="${PLB.x + DW * i}" y="${H - PAD.b / 2}" text-anchor="${
            i === LEN - 1 ? 'end' : 'middle'
          }">${label}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawYAxes() {
    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const DV = (MAX_V - MIN_V) / GRID_Y
    const yLabels = getIndexArray(GRID_Y + 1)
      .map(
        (i) =>
          `<text class="label label-${i}" x="${PLB.x - 1}" y="${
            PLB.y - DH * i + (i === 0 ? 0 : 1)
          }" text-anchor="end">${MIN_V + DV * i}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-y">
  <polyline class="axis axis-y" points="${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}" ${arrow} />
  ${yLabels}
</g>`
  }

  drawDatasets() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawPoints() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawDataLabels() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    return -1
  }

  /**
   * @param {number} v
   */
  getY(v) {
    const { PLB } = this
    return PLB.y - this.getHeight(v)
  }

  /**
   * @param {number} v
   */
  getHeight(v) {
    const { H, MAX_V, MIN_V, PAD } = this
    const H1 = H - PAD.t - PAD.b
    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1
  }

  /**
   * @param {ChartConfig} config
   * @returns {Promise<Chart>}
   */
  static async create(config) {
    const { type } = config
    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`
    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]
    return new ChartClass(config)
  }
}
```
# task-10 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "-In `./common/ScatterChart.js`, class `ScatterChart` inherits from `LineChart`, `ScatterChart`:\n  - options.pointStyle is default circle\n  - options.dataLabels is always true\n  - all `.dataset` lines are hidden\n- Select the option `Scatter Chart` of `#type` to create `ScatterChart` instance, and make `#dataLabels` disabled\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/ScatterChart.js
import { LineChart } from './LineChart.js'

export class ScatterChart extends LineChart {
  constructor(config) {
    // Set default options for scatter chart
    config.options = {
      ...config.options,
      pointStyle: config.options?.pointStyle || 'circle',
      dataLabels: true
    }
    super(config)
  }

  drawDatasets() {
    // Hide all dataset lines for scatter chart
    return ''
  }
}
```

```javascript
index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', createChart)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  
  await createChart()
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  const legendsElement = document.querySelector('#legends')
  const dataLabelsElement = document.querySelector('#dataLabels')
  const pointStyleElement = document.querySelector('#pointStyle')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  const legends = legendsElement ? legendsElement.checked : true
  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false
  const pointStyle = pointStyleElement ? pointStyleElement.value : ''
  
  // Disable dataLabels checkbox for scatter chart
  if (dataLabelsElement) {
    dataLabelsElement.disabled = type === 'scatter'
  }
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids,
      legends: legends,
      dataLabels: dataLabels,
      pointStyle: pointStyle
    }
  }
  
  const chart = await Chart.create(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```
# task-11 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (dataLabelsElement) {\n    dataLabelsElement.disabled = type === 'scatter'\n  }\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "-In `./common/StepChart.js`, class `StepChart` inherits from `LineChart`, `StepChart`:\n  - replace all polylines with step style polylines inside `.datasets`\n  - in each step style polyline:\n    - each `dataset.data` responds to a horizontal line segment whose width is the distance between two near grid-x\n      - the first and the last line segment width is the half\n    - connect all line segments to a step style polyline\n- Select the option `Step Chart` of `#type` to create `StepChart` instance\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/StepChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class StepChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = this.createStepPoints(d.data)

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createStepPoints(data) {
    const { DW, PLB } = this
    const points = []

    data.forEach((v, i) => {
      const centerX = PLB.x + DW * i
      const y = this.getY(v)
      
      if (i === 0) {
        // First segment - half width to the left
        points.push(`${centerX - DW / 2} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      } else if (i === data.length - 1) {
        // Last segment - half width to the right
        points.push(`${centerX} ${this.getY(data[i - 1])}`)
        points.push(`${centerX} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      } else {
        // Middle segments - full width
        points.push(`${centerX} ${this.getY(data[i - 1])}`)
        points.push(`${centerX} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      }
    })

    return points.join(',')
  }
}
```
# task-12 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class StepChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPoints(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPoints(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    data.forEach((v, i) => {\n      const centerX = PLB.x + DW * i\n      const y = this.getY(v)\n      \n      if (i === 0) {\n        // First segment - half width to the left\n        points.push(`${centerX - DW / 2} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else if (i === data.length - 1) {\n        // Last segment - half width to the right\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else {\n        // Middle segments - full width\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      }\n    })\n\n    return points.join(',')\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (dataLabelsElement) {\n    dataLabelsElement.disabled = type === 'scatter'\n  }\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "- In `./common/AreaChart.js`, class `AreaChart` inherits from `LineChart`, `AreaChart`:\n  - append g element (class `areas`) inside `svg`\n  - append polygons (each class `area area-{index}`) inside `.areas` \n  - each `.area` is below the `.dataset` line\n  - each `.area` color is the same as `.dataset` line color, half transparent\n- Select the option `Area Chart` of `#type` to create `AreaChart` instance\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/AreaChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class AreaChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB, PLT } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const areasHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')
        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`

        return `<polygon class="area area-${i}" style="fill:${c}; fill-opacity:0.5;" points="${areaPoints}" />`
      })
      .join('')

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="areas">${areasHtml}</g><g class="datasets">${datasetsHtml}</g>`
  }
}
```
# task-12 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class AreaChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB, PLT } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')\n        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c}; fill-opacity:0.5;\" points=\"${areaPoints}\" />`\n      })\n      .join('')\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g><g class=\"datasets\">${datasetsHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class StepChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPoints(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPoints(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    data.forEach((v, i) => {\n      const centerX = PLB.x + DW * i\n      const y = this.getY(v)\n      \n      if (i === 0) {\n        // First segment - half width to the left\n        points.push(`${centerX - DW / 2} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else if (i === data.length - 1) {\n        // Last segment - half width to the right\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else {\n        // Middle segments - full width\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      }\n    })\n\n    return points.join(',')\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (dataLabelsElement) {\n    dataLabelsElement.disabled = type === 'scatter'\n  }\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "- In `./common/AreaChart.js`, class `AreaChart` inherits from `LineChart`, `AreaChart`:\n  - append g element (class `areas`) inside `svg`\n  - append polygons (each class `area area-{index}`) inside `.areas` \n  - each `.area` is below the `.dataset` line\n  - each `.area` color is the same as `.dataset` line color, half transparent\n- Select the option `Area Chart` of `#type` to create `AreaChart` instance\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/AreaChart.js,common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/LineChart.js,common/ScatterChart.js,common/SmoothLineChart.js,common/StepChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 12\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec \nRunning 63 tests using 6 workers\n  1) [chromium] › test/task-12.spec.js:41:1 › AreaChart | areas color ──────────────────────────────\n    Error: expect(received).toBeLessThan(expected)\n    Expected: < 1\n    Received:   1\n      44 |     const areaStyle = await getComputedStyleByLocator(page.locator(`.chart .areas .area-${i}`))\n      45 |     await expect(areaStyle.fill).toBe(lineStyle.stroke)\n    > 46 |     await expect(parseFloat(areaStyle.opacity)).toBeLessThan(1)\n         |                                                 ^\n      47 |   }\n      48 | })\n      49 |\n        at ./task-12.spec.js:46:49\n    Error Context: test-results/task-12-AreaChart-areas-color-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-12.spec.js:41:1 › AreaChart | areas color ───────────────────────────────\n  62 passed (4.1s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
Looking at the error, the issue is that the area elements need to have an opacity less than 1, but they currently have opacity of 1. The test is checking that `parseFloat(areaStyle.opacity)` is less than 1.

The problem is in the AreaChart implementation - we're setting `fill-opacity:0.5` but we need to set the overall `opacity` property instead.

```javascript
common/AreaChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class AreaChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB, PLT } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const areasHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')
        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`

        return `<polygon class="area area-${i}" style="fill:${c}; opacity:0.5;" points="${areaPoints}" />`
      })
      .join('')

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="areas">${areasHtml}</g><g class="datasets">${datasetsHtml}</g>`
  }
}
```

```javascript
common/Chart.js
import { col, getColor } from './ChartTheme'
import { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'

export class Chart {
  /** @type {SVGElement} */
  svg
  /** @type {ChartConfig} */
  config

  /**
   * @param {ChartConfig} config
   */
  constructor(config) {
    this.config = config

    const svg = document.createElementNS(SVG_NS, 'svg')
    svg.setAttribute('id', config.id)
    svg.setAttribute('class', `chart ${config.type}`)
    svg.setAttribute('viewBox', '0 0 100 70')
    // svg.setAttribute('data-config', JSON.stringify({ ...config }))
    this.svg = svg

    const {
      data: { labels, datasets },
      options,
    } = config
    const values = getMinMaxValue(datasets)
    this.isDatasetsHidden = options?.datasets === false
    this.isLegendsHidden = options?.legends === false
    this.isGridsHidden = options?.grids === false
    this.isAxesHidden = options?.axes === false
    this.isDataLabelsHidden = options?.dataLabels === false

    // utils
    const LEN = (this.LEN = labels.length)
    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)
    const W = (this.W = 100)
    const H = (this.H = 70)
    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })
    if (this.isLegendsHidden) PAD.t = 2
    else PAD.t = 15 // increase top padding for legends
    if (this.isAxesHidden) {
      PAD.l = 2
      PAD.b = 2
    }
    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count
    this.GRID_Y = 5 // vertical grid rects count
    this.MAX_V = values.max
    this.MIN_V = values.min
    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top
    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top
    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom
    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom
    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height
    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width
    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN

    this.HIDDEN = 'hidden'
    this.SELECTED = 'selected'

    this.hiddenDatasets = new Set()
  }

  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawXAxes()} 
      ${this.drawYAxes()} 
      ${this.drawGrids()} 
      ${this.drawDatasets()}
      ${this.drawPoints()}
      ${this.drawDataLabels()}
    `

    this.onAfterDraw()
  }

  onBeforeDraw() {}

  onAfterDraw() {
    // this.debug()
    this.attachLegendListeners()
  }

  attachLegendListeners() {
    const legends = this.svg.querySelectorAll('.legend')
    legends.forEach((legend, index) => {
      legend.addEventListener('click', () => {
        this.toggleDataset(index)
      })
    })
  }

  toggleDataset(index) {
    const legend = this.svg.querySelector(`.legend-${index}`)
    const dataset = this.svg.querySelector(`.dataset-${index}`)
    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)
    const points = this.svg.querySelector(`.points-${index}`)

    if (this.hiddenDatasets.has(index)) {
      // Show dataset
      this.hiddenDatasets.delete(index)
      legend?.classList.remove(this.HIDDEN)
      dataset?.classList.remove(this.HIDDEN)
      dataLabels?.classList.remove(this.HIDDEN)
      points?.classList.remove(this.HIDDEN)
    } else {
      // Hide dataset
      this.hiddenDatasets.add(index)
      legend?.classList.add(this.HIDDEN)
      dataset?.classList.add(this.HIDDEN)
      dataLabels?.classList.add(this.HIDDEN)
      points?.classList.add(this.HIDDEN)
    }
  }

  drawLegends() {
    if (this.isLegendsHidden) return ''

    const { datasets } = this.config.data
    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 10 + i * 20
        const y = 5
        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''
        return `
          <g class="legend legend-${i} ${hiddenClass}">
            <circle cx="${x}" cy="${y}" fill="${c}" />
            <text x="${x + 2}" y="${y + 1}">${dataset.label}</text>
          </g>
        `
      })
      .join('')

    return `<g class="legends">${legendsHtml}</g>`
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = getIndexArray(GRID_X + 1)
      .map((i) => {
        const x = PLB.x + DW * i
        return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
      })
      .join('')

    const gridYs = getIndexArray(GRID_Y + 1)
      .map((i) => {
        const y = PLB.y - DH * i
        return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
      })
      .join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const xLabels = labels
      .map(
        (label, i) =>
          `<text class="label label-${i}" x="${PLB.x + DW * i}" y="${H - PAD.b / 2}" text-anchor="${
            i === LEN - 1 ? 'end' : 'middle'
          }">${label}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawYAxes() {
    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const DV = (MAX_V - MIN_V) / GRID_Y
    const yLabels = getIndexArray(GRID_Y + 1)
      .map(
        (i) =>
          `<text class="label label-${i}" x="${PLB.x - 1}" y="${
            PLB.y - DH * i + (i === 0 ? 0 : 1)
          }" text-anchor="end">${MIN_V + DV * i}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-y">
  <polyline class="axis axis-y" points="${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}" ${arrow} />
  ${yLabels}
</g>`
  }

  drawDatasets() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawPoints() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawDataLabels() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    return -1
  }

  /**
   * @param {number} v
   */
  getY(v) {
    const { PLB } = this
    return PLB.y - this.getHeight(v)
  }

  /**
   * @param {number} v
   */
  getHeight(v) {
    const { H, MAX_V, MIN_V, PAD } = this
    const H1 = H - PAD.t - PAD.b
    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1
  }

  /**
   * @param {ChartConfig} config
   * @returns {Promise<Chart>}
   */
  static async create(config) {
    const { type } = config
    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`
    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]
    return new ChartClass(config)
  }
}
```

```scss
common/Chart.scss
@use './config';

.chart {
  display: block;
  width: 100%;
  height: 100%;

  &:nth-child(4n + 2),
  &:nth-child(4n + 3) {
    background-color: #f6f6f6;
  }

  .hidden {
    display: none;
  }

  .debug {
    fill: #ccc;
    text-anchor: end;
  }

  polyline,
  line {
    stroke: black;
    stroke-width: 0.2;
    fill: none;
    stroke-linecap: round;
    stroke-linejoin: round;
  }

  text {
    font-size: 2px;
  }

  .legends {
    .legend {
      cursor: pointer;

      &:hover {
        opacity: 0.6;
      }

      &.hidden {
        display: block;
        opacity: 0.3;
      }

      circle {
        r: 1;
      }

      text {
        text-anchor: start;
      }
    }
  }

  .grids {
    .grid {
      stroke: #ddd;
      stroke-width: 0.1;
    }

    .grid-x {
      &.selected {
        stroke: #aaa;
        stroke-width: 0.2;
        stroke-dasharray: 0.5 0.5;
      }
    }
  }

  .axes {
    .axis {
      stroke: #ddd;
      stroke-width: 0.4;
    }
  }

  .datasets {
    .dataset {
      stroke-width: 0.4;
      fill: none;
    }
  }

  // .points {
  // }

  .dataLabels {
    text.dataLabel {
      text-anchor: middle;
      stroke-width: 0.1;
    }
  }

  .tooltips {
    pointer-events: none;

    .bg {
      stroke: #ccc;
      stroke-width: 0.1;
      fill: rgba(255, 255, 255, 0.9);
    }

    text {
      font-size: 1.2px;
    }
  }
}
```

```javascript
common/ChartTheme.js
const theme = 'default'

export const themes = {
  default: {
    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],
  },
  dark: {
    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],
  },
}

export function getColor(index) {
  const colors = themes[theme].colors
  return colors[index % colors.length]
}

export const col = getColor
```

```javascript
common/LineChart.js
import { Chart } from './Chart'
import { col } from './ChartTheme'
import { Point } from './util'

export class LineChart extends Chart {
  constructor(config) {
    super(config)
    this.tooltipVisible = false
  }

  draw() {
    super.draw()
    
    // Add tooltips container
    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    tooltipsElement.setAttribute('class', 'tooltips hidden')
    this.svg.appendChild(tooltipsElement)
    
    // Add event listeners for tooltip functionality
    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))
    this.svg.addEventListener('mouseleave', () => this.hideTooltip())
  }

  handleMouseMove(e) {
    const rect = this.svg.getBoundingClientRect()
    const svgPoint = this.svg.createSVGPoint()
    svgPoint.x = e.clientX
    svgPoint.y = e.clientY
    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())
    
    // Check if mouse is over datasets area
    const { PLB, PLT, PRB } = this
    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {
      this.hideTooltip()
      return
    }
    
    this.showTooltip(svgCoords.x, svgCoords.y)
  }

  showTooltip(mouseX, mouseY) {
    const { DW, PLB, config } = this
    const { labels, datasets } = config.data
    
    // Find closest grid-x
    const gridIndex = Math.round((mouseX - PLB.x) / DW)
    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))
    
    // Update grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach((grid, i) => {
      if (i === clampedIndex) {
        grid.classList.add('selected')
      } else {
        grid.classList.remove('selected')
      }
    })
    
    // Show tooltip
    const tooltipsElement = this.svg.querySelector('.tooltips')
    tooltipsElement.classList.remove('hidden')
    
    // Clear existing tooltip content
    tooltipsElement.innerHTML = ''
    
    // Calculate tooltip dimensions
    const tooltipWidth = 20
    const tooltipHeight = datasets.length * 3 + 4
    
    // Position tooltip near mouse but keep it within bounds
    let tooltipX = mouseX + 2
    let tooltipY = mouseY - tooltipHeight / 2
    
    // Keep tooltip within chart bounds
    if (tooltipX + tooltipWidth > this.PRB.x) {
      tooltipX = mouseX - tooltipWidth - 2
    }
    if (tooltipY < this.PLT.y) {
      tooltipY = this.PLT.y
    }
    if (tooltipY + tooltipHeight > this.PLB.y) {
      tooltipY = this.PLB.y - tooltipHeight
    }
    
    // Add background rect
    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
    bgRect.setAttribute('class', 'bg')
    bgRect.setAttribute('x', tooltipX)
    bgRect.setAttribute('y', tooltipY)
    bgRect.setAttribute('width', tooltipWidth)
    bgRect.setAttribute('height', tooltipHeight)
    tooltipsElement.appendChild(bgRect)
    
    // Add tooltip content
    const label = labels[clampedIndex]
    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
    labelText.setAttribute('x', tooltipX + 1)
    labelText.setAttribute('y', tooltipY + 2)
    labelText.setAttribute('font-size', '1.5')
    labelText.setAttribute('font-weight', 'bold')
    labelText.textContent = label
    tooltipsElement.appendChild(labelText)
    
    datasets.forEach((dataset, i) => {
      const value = dataset.data[clampedIndex]
      const color = col(i)
      
      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      dataText.setAttribute('x', tooltipX + 1)
      dataText.setAttribute('y', tooltipY + 4 + i * 3)
      dataText.setAttribute('font-size', '1.2')
      dataText.setAttribute('fill', color)
      dataText.textContent = `${dataset.label}: ${value}`
      tooltipsElement.appendChild(dataText)
    })
  }

  hideTooltip() {
    const tooltipsElement = this.svg.querySelector('.tooltips')
    if (tooltipsElement) {
      tooltipsElement.classList.add('hidden')
    }
    
    // Remove grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach(grid => {
      grid.classList.remove('selected')
    })
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { pointStyle } = config.options || {}

    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.8" fill="${c}" />`
          } else if (pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.8}" y="${y - 0.8}" width="1.6" height="1.6" fill="${c}" />`
          }
        }).join('')

        return `<g class="points points-${i}">${pointElements}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 1
          
          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    const { DW, PLB } = this
    const { x, y } = point
    if (x < PLB.x || y < this.PLT.y) return -1

    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))
    const index = Math.floor((indexForHalfDW + 1) / 2)
    // console.log({ x, DW, index })
    return index
  }
}
```

```javascript
common/ScatterChart.js
import { LineChart } from './LineChart.js'

export class ScatterChart extends LineChart {
  constructor(config) {
    // Set default options for scatter chart
    config.options = {
      ...config.options,
      pointStyle: config.options?.pointStyle || 'circle',
      dataLabels: true
    }
    super(config)
  }

  drawDatasets() {
    // Hide all dataset lines for scatter chart
    return ''
  }
}
```

```javascript
common/SmoothLineChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class SmoothLineChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))
        
        if (points.length < 2) {
          return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points.map(p => `${p.x} ${p.y}`).join(',')}" />`
        }

        const pathData = this.createSmoothPath(points)
        return `<path class="dataset dataset-${i}" style="stroke:${c}; fill:none;" title="${d.label}" d="${pathData}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createSmoothPath(points) {
    if (points.length < 2) {
      return `M ${points[0].x} ${points[0].y}`
    }
    
    if (points.length === 2) {
      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`
    }

    let path = `M ${points[0].x} ${points[0].y}`

    for (let i = 1; i < points.length; i++) {
      const prev = points[i - 1]
      const curr = points[i]
      const next = points[i + 1]

      let cp1x, cp1y, cp2x, cp2y

      if (i === 1) {
        // First curve
        const tension = 0.3
        cp1x = prev.x + (curr.x - prev.x) * tension
        cp1y = prev.y + (curr.y - prev.y) * tension
        
        if (next) {
          cp2x = curr.x - (next.x - prev.x) * tension * 0.5
          cp2y = curr.y - (next.y - prev.y) * tension * 0.5
        } else {
          cp2x = curr.x - (curr.x - prev.x) * tension
          cp2y = curr.y - (curr.y - prev.y) * tension
        }
      } else if (i === points.length - 1) {
        // Last curve
        const tension = 0.3
        const prevPrev = points[i - 2]
        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5
        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5
        cp2x = curr.x - (curr.x - prev.x) * tension
        cp2y = curr.y - (curr.y - prev.y) * tension
      } else {
        // Middle curves
        const tension = 0.3
        const prevPrev = points[i - 2]
        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5
        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5
        cp2x = curr.x - (next.x - prev.x) * tension * 0.5
        cp2y = curr.y - (next.y - prev.y) * tension * 0.5
      }

      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`
    }

    return path
  }
}
```

```javascript
common/StepChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class StepChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = this.createStepPoints(d.data)

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createStepPoints(data) {
    const { DW, PLB } = this
    const points = []

    data.forEach((v, i) => {
      const centerX = PLB.x + DW * i
      const y = this.getY(v)
      
      if (i === 0) {
        // First segment - half width to the left
        points.push(`${centerX - DW / 2} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      } else if (i === data.length - 1) {
        // Last segment - half width to the right
        points.push(`${centerX} ${this.getY(data[i - 1])}`)
        points.push(`${centerX} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      } else {
        // Middle segments - full width
        points.push(`${centerX} ${this.getY(data[i - 1])}`)
        points.push(`${centerX} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      }
    })

    return points.join(',')
  }
}
```

```scss
common/config.scss
$color: #333;
$bgColor: #f5f5f5;
$primary: #4a90e2;
$border-radius: 4px;
$padding: 20px;

body {
  margin: 0;
  color: $color;
  background-color: $bgColor;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
}

.root {
  display: flex;
  padding: $padding;
  gap: 30px;

  #configs {
    flex:1;
    display: flex;
    flex-direction: column;
    gap: 20px;
    padding: 24px;
    background: white;
    border-radius: $border-radius;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);

    label {
      display: flex;
      flex-direction: column;
      gap: 8px;
      font-weight: 500;

      &:has(input[type='checkbox']) {
        flex-direction: row;
        align-items: center;
        gap: 8px;
      }
    }

    select,
    input[type='checkbox'] {
      padding: 8px;
      border: 1px solid #ddd;
      border-radius: $border-radius;
      width: 100%;

      &:focus {
        outline: none;
        border-color: $primary;
      }

      &[multiple] {
        height: 70px;
      }
    }

    input[type='checkbox'] {
      width: auto;
      margin: 0;
      cursor: pointer;
    }
  }

  #chart {
    width: 70vw;
    height: 49vw;
    background: white;
    border-radius: $border-radius;
    // padding: $padding;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  }
}
```

```javascript
common/util.js
/**
 * @param {string} selector
 * @returns {any}
 */
export function $(selector) {
  return document.querySelector(selector)
}

/**
 * @param {string} selector
 * @returns {any[]}
 */
export function $All(selector) {
  return [...document.querySelectorAll(selector)]
}

export const SVG_NS = 'http://www.w3.org/2000/svg'

export class ChartConfig {
  /** @type {string} */
  id
  /** @type {string} */
  type
  /** @type {ChartData} */
  data
  /** @type {ChartOptions=} */
  options
}

export class ChartData {
  /** @type {string[]} */
  labels
  /** @type {ChartDataset[]} */
  datasets = []
}

export class ChartDataset {
  /** @type {string} */
  label
  /** @type {number[]} */
  data
  /** @type {boolean} */
  hidden
}

export class ChartOptions {
  /** @type {boolean} */
  legends
  /** @type {boolean} */
  grids
  /** @type {boolean} */
  axes
  /** @type {boolean} */
  datasets
  /** @type {boolean} */
  lineSmooth
  /** @type {string} */
  pointStyle
  /** @type {boolean} */
  dataLabels
  /** @type {boolean} */
  tooltips
  /** @type {boolean} */
  axesArrows
  /** @type {number} */
  gridXCount
}

export class Point {
  /** @type {number} */
  x
  /** @type {number} */
  y

  /**
   * @param {Point} point
   * @param {Rect} rect
   */
  static isInRect(point, rect) {
    return (
      point.x >= rect.x &&
      point.x <= rect.x + rect.width &&
      point.y >= rect.y &&
      point.y <= rect.y + rect.height
    )
  }
}

export class Rect {
  /** @type {number} */
  x
  /** @type {number} */
  y
  /** @type {number} */
  width
  /** @type {number} */
  height
}

export function getIndexArray(length) {
  const arr = []
  for (let i = 0; i < length; i++) {
    arr.push(i)
  }
  return arr
  // return new Array(length).fill(0)
}

export const { min, max, abs } = Math

/**
 *
 * @param {ChartDataset[]} datasets
 */
export function getMinMaxValue(datasets) {
  return {
    min: min(...datasets.map((d) => min(...d.data))),
    max: max(...datasets.map((d) => max(...d.data))),
  }
}

export const DENSITY = document.body.clientWidth / 2 / 100
export const RAD = Math.PI / 180
```

```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Chart</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <div id="configs">
        <label
          >Chart Type:<br />
          <select id="type">
            <option value="line">Line Chart</option>
            <option value="smoothLine">SmoothLine Chart</option>
            <option value="scatter">Scatter Chart</option>
            <option value="step">Step Chart</option>
            <option value="area">Area Chart</option>
            <option value="bar">Bar Chart</option>
            <option value="pie">Pie Chart</option>
            <option value="doughnut">Doughnut Chart</option>
          </select>
        </label>

        <label><input type="checkbox" id="axes" checked /> Axes</label>
        <label><input type="checkbox" id="grids" checked /> Grids</label>
        <label><input type="checkbox" id="legends" checked /> Legends</label>
        <label><input type="checkbox" id="dataLabels" /> DataLabels</label>

        <label
          >Select PointStyle<br />
          <select id="pointStyle">
            <option value=""></option>
            <option value="circle">circle</option>
            <option value="rect">rect</option>
          </select>
        </label>

        <label
          >Y Value(s):<br />
          <select id="datasets" multiple>
            <option value="Pass@2" selected>Pass@2</option>
            <option value="Pass@1" selected>Pass@1</option>
            <option value="Error@1" selected>Error@1</option>
          </select>
        </label>
      </div>
      <div id="chart"></div>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```

```javascript
index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', createChart)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  
  await createChart()
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  const legendsElement = document.querySelector('#legends')
  const dataLabelsElement = document.querySelector('#dataLabels')
  const pointStyleElement = document.querySelector('#pointStyle')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  const legends = legendsElement ? legendsElement.checked : true
  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false
  const pointStyle = pointStyleElement ? pointStyleElement.value : ''
  
  // Disable dataLabels checkbox for scatter chart
  if (dataLabelsElement) {
    dataLabelsElement.disabled = type === 'scatter'
  }
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids,
      legends: legends,
      dataLabels: dataLabels,
      pointStyle: pointStyle
    }
  }
  
  const chart = await Chart.create(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```

```scss
index.scss
@use './common/config';
@use './common/Chart';
```
# task-13 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class AreaChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB, PLT } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')\n        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c}; opacity:0.5;\" points=\"${areaPoints}\" />`\n      })\n      .join('')\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g><g class=\"datasets\">${datasetsHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class StepChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPoints(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPoints(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    data.forEach((v, i) => {\n      const centerX = PLB.x + DW * i\n      const y = this.getY(v)\n      \n      if (i === 0) {\n        // First segment - half width to the left\n        points.push(`${centerX - DW / 2} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else if (i === data.length - 1) {\n        // Last segment - half width to the right\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else {\n        // Middle segments - full width\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      }\n    })\n\n    return points.join(',')\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (dataLabelsElement) {\n    dataLabelsElement.disabled = type === 'scatter'\n  }\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "- In `./common/BarChart.js`, class `BarChart` inherits from `Chart`, `BarChart`:\n  - there is 1 more grid-x line than LineChart, all the grid-x lines are evenly distributed in `.grids`\n  - axis-x labels are placed between 2 adjacent grids below the `.axis-x`\n  - append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)\n  - append g element (class `dataset dataset-${index}`) inside `.datasets` for each `datasets` item\n  - append bars (rect elements, class `bar bar-{index}`) with the same color inside `.dataset` for each `dataset.data` item\n    - bars are distributed within each column enclosed by 2 adjacent grid-x lines  \n    - bars in different `.dataset` have unique colors\n    - bars in the same column are evenly distributed\n- Select the option `Bar Chart` of `#type` to create `BarChart` instance\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/BarChart.js
import { Chart } from './Chart.js'
import { col } from './ChartTheme'

export class BarChart extends Chart {
  constructor(config) {
    super(config)
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    // For bar chart, we need one more grid line
    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {
      const x = PLB.x + DW * i
      return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
    }).join('')

    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {
      const y = PLB.y - DH * i
      return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
    }).join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    // For bar chart, labels are placed between grid lines
    const xLabels = labels
      .map((label, i) => {
        const x = PLB.x + DW * i + DW / 2
        return `<text class="label label-${i}" x="${x}" y="${H - PAD.b / 2}" text-anchor="middle">${label}</text>`
      })
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawDatasets() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (this.isDatasetsHidden) return ''

    const datasetsCount = datasets.length
    const barWidth = DW / datasetsCount * 0.8 // 80% of available width
    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)

    const datasetsHtml = datasets
      .map((dataset, datasetIndex) => {
        const c = col(datasetIndex)
        const barsHtml = dataset.data
          .map((value, valueIndex) => {
            const barHeight = this.getHeight(value)
            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex
            const y = PLB.y - barHeight

            return `<rect class="bar bar-${valueIndex}" x="${x}" y="${y}" width="${barWidth}" height="${barHeight}" fill="${c}" />`
          })
          .join('')

        return `<g class="dataset dataset-${datasetIndex}">${barsHtml}</g>`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }
}
```
# task-14 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class AreaChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB, PLT } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')\n        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c}; opacity:0.5;\" points=\"${areaPoints}\" />`\n      })\n      .join('')\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g><g class=\"datasets\">${datasetsHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    // For bar chart, we need one more grid line\n    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    // For bar chart, labels are placed between grid lines\n    const xLabels = labels\n      .map((label, i) => {\n        const x = PLB.x + DW * i + DW / 2\n        return `<text class=\"label label-${i}\" x=\"${x}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      })\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8 // 80% of available width\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const datasetsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = dataset.data\n          .map((value, valueIndex) => {\n            const barHeight = this.getHeight(value)\n            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex\n            const y = PLB.y - barHeight\n\n            return `<rect class=\"bar bar-${valueIndex}\" x=\"${x}\" y=\"${y}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n          })\n          .join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class StepChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPoints(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPoints(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    data.forEach((v, i) => {\n      const centerX = PLB.x + DW * i\n      const y = this.getY(v)\n      \n      if (i === 0) {\n        // First segment - half width to the left\n        points.push(`${centerX - DW / 2} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else if (i === data.length - 1) {\n        // Last segment - half width to the right\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else {\n        // Middle segments - full width\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      }\n    })\n\n    return points.join(',')\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (dataLabelsElement) {\n    dataLabelsElement.disabled = type === 'scatter'\n  }\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "In `./common/BarChart.js`, when `options.dataLabels` is true:\n- append g element (class `dataLabels dataLabels-{index}`) inside `svg` for each `dataset`\n- append data labels (each class `dataLabel dataLabel-{index}`) inside `.dataLabels` for each `dataset.data` item\n- each dataLabel is above the `.dataset` bars, distributes from left to right\n- each dataLabel color is the same as `.dataset` bars color\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/BarChart.js
import { Chart } from './Chart.js'
import { col } from './ChartTheme'

export class BarChart extends Chart {
  constructor(config) {
    super(config)
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    // For bar chart, we need one more grid line
    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {
      const x = PLB.x + DW * i
      return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
    }).join('')

    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {
      const y = PLB.y - DH * i
      return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
    }).join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    // For bar chart, labels are placed between grid lines
    const xLabels = labels
      .map((label, i) => {
        const x = PLB.x + DW * i + DW / 2
        return `<text class="label label-${i}" x="${x}" y="${H - PAD.b / 2}" text-anchor="middle">${label}</text>`
      })
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawDatasets() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (this.isDatasetsHidden) return ''

    const datasetsCount = datasets.length
    const barWidth = DW / datasetsCount * 0.8 // 80% of available width
    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)

    const datasetsHtml = datasets
      .map((dataset, datasetIndex) => {
        const c = col(datasetIndex)
        const barsHtml = dataset.data
          .map((value, valueIndex) => {
            const barHeight = this.getHeight(value)
            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex
            const y = PLB.y - barHeight

            return `<rect class="bar bar-${valueIndex}" x="${x}" y="${y}" width="${barWidth}" height="${barHeight}" fill="${c}" />`
          })
          .join('')

        return `<g class="dataset dataset-${datasetIndex}">${barsHtml}</g>`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const datasetsCount = datasets.length
    const barWidth = DW / datasetsCount * 0.8
    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)

    const dataLabelsHtml = datasets
      .map((dataset, datasetIndex) => {
        const c = col(datasetIndex)
        const labelElements = dataset.data.map((value, valueIndex) => {
          const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex + barWidth / 2
          const barHeight = this.getHeight(value)
          const y = PLB.y - barHeight - 1
          
          return `<text class="dataLabel dataLabel-${valueIndex}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${value}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${datasetIndex}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }
}
```
# task-15 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class AreaChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB, PLT } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')\n        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c}; opacity:0.5;\" points=\"${areaPoints}\" />`\n      })\n      .join('')\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g><g class=\"datasets\">${datasetsHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    // For bar chart, we need one more grid line\n    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    // For bar chart, labels are placed between grid lines\n    const xLabels = labels\n      .map((label, i) => {\n        const x = PLB.x + DW * i + DW / 2\n        return `<text class=\"label label-${i}\" x=\"${x}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      })\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8 // 80% of available width\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const datasetsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = dataset.data\n          .map((value, valueIndex) => {\n            const barHeight = this.getHeight(value)\n            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex\n            const y = PLB.y - barHeight\n\n            return `<rect class=\"bar bar-${valueIndex}\" x=\"${x}\" y=\"${y}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n          })\n          .join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const dataLabelsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const labelElements = dataset.data.map((value, valueIndex) => {\n          const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex + barWidth / 2\n          const barHeight = this.getHeight(value)\n          const y = PLB.y - barHeight - 1\n          \n          return `<text class=\"dataLabel dataLabel-${valueIndex}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${value}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${datasetIndex}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class StepChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPoints(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPoints(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    data.forEach((v, i) => {\n      const centerX = PLB.x + DW * i\n      const y = this.getY(v)\n      \n      if (i === 0) {\n        // First segment - half width to the left\n        points.push(`${centerX - DW / 2} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else if (i === data.length - 1) {\n        // Last segment - half width to the right\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else {\n        // Middle segments - full width\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      }\n    })\n\n    return points.join(',')\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (dataLabelsElement) {\n    dataLabelsElement.disabled = type === 'scatter'\n  }\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "In `./common/BarChart.js`:\n- append an initially hidden g element (class `tooltips hidden`) inside `svg`\n- when mouse hovers over the `.datasets` area in `svg`, display `.tooltips` near the mouse position\n  - select the `.grid-x` (class `selected`) that is horizontally closest to the mouse \n  - in `.tooltips`, show all data from the `.dataset` that corresponds to the area enclosed by the selected `.grid-x` and next adjacent `.grid-x`\n- when mouse not hovers over `.datasets` area, hide `.tooltips` (add class `hidden`)\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/BarChart.js
import { Chart } from './Chart.js'
import { col } from './ChartTheme'

export class BarChart extends Chart {
  constructor(config) {
    super(config)
    this.tooltipVisible = false
  }

  draw() {
    super.draw()
    
    // Add tooltips container
    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    tooltipsElement.setAttribute('class', 'tooltips hidden')
    this.svg.appendChild(tooltipsElement)
    
    // Add event listeners for tooltip functionality
    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))
    this.svg.addEventListener('mouseleave', () => this.hideTooltip())
  }

  handleMouseMove(e) {
    const rect = this.svg.getBoundingClientRect()
    const svgPoint = this.svg.createSVGPoint()
    svgPoint.x = e.clientX
    svgPoint.y = e.clientY
    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())
    
    // Check if mouse is over datasets area
    const { PLB, PLT, PRB } = this
    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {
      this.hideTooltip()
      return
    }
    
    this.showTooltip(svgCoords.x, svgCoords.y)
  }

  showTooltip(mouseX, mouseY) {
    const { DW, PLB, config } = this
    const { labels, datasets } = config.data
    
    // Find closest grid-x
    const gridIndex = Math.round((mouseX - PLB.x) / DW)
    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length))
    
    // Update grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach((grid, i) => {
      if (i === clampedIndex) {
        grid.classList.add('selected')
      } else {
        grid.classList.remove('selected')
      }
    })
    
    // Show tooltip
    const tooltipsElement = this.svg.querySelector('.tooltips')
    tooltipsElement.classList.remove('hidden')
    
    // Clear existing tooltip content
    tooltipsElement.innerHTML = ''
    
    // Calculate tooltip dimensions
    const tooltipWidth = 20
    const tooltipHeight = datasets.length * 3 + 4
    
    // Position tooltip near mouse but keep it within bounds
    let tooltipX = mouseX + 2
    let tooltipY = mouseY - tooltipHeight / 2
    
    // Keep tooltip within chart bounds
    if (tooltipX + tooltipWidth > this.PRB.x) {
      tooltipX = mouseX - tooltipWidth - 2
    }
    if (tooltipY < this.PLT.y) {
      tooltipY = this.PLT.y
    }
    if (tooltipY + tooltipHeight > this.PLB.y) {
      tooltipY = this.PLB.y - tooltipHeight
    }
    
    // Add background rect
    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
    bgRect.setAttribute('class', 'bg')
    bgRect.setAttribute('x', tooltipX)
    bgRect.setAttribute('y', tooltipY)
    bgRect.setAttribute('width', tooltipWidth)
    bgRect.setAttribute('height', tooltipHeight)
    tooltipsElement.appendChild(bgRect)
    
    // Add tooltip content for the bar group
    const barGroupIndex = Math.floor((mouseX - PLB.x) / DW)
    const validBarIndex = Math.max(0, Math.min(barGroupIndex, labels.length - 1))
    
    const label = labels[validBarIndex]
    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
    labelText.setAttribute('x', tooltipX + 1)
    labelText.setAttribute('y', tooltipY + 2)
    labelText.setAttribute('font-size', '1.5')
    labelText.setAttribute('font-weight', 'bold')
    labelText.textContent = label
    tooltipsElement.appendChild(labelText)
    
    datasets.forEach((dataset, i) => {
      const value = dataset.data[validBarIndex]
      const color = col(i)
      
      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      dataText.setAttribute('x', tooltipX + 1)
      dataText.setAttribute('y', tooltipY + 4 + i * 3)
      dataText.setAttribute('font-size', '1.2')
      dataText.setAttribute('fill', color)
      dataText.textContent = `${dataset.label}: ${value}`
      tooltipsElement.appendChild(dataText)
    })
  }

  hideTooltip() {
    const tooltipsElement = this.svg.querySelector('.tooltips')
    if (tooltipsElement) {
      tooltipsElement.classList.add('hidden')
    }
    
    // Remove grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach(grid => {
      grid.classList.remove('selected')
    })
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    // For bar chart, we need one more grid line
    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {
      const x = PLB.x + DW * i
      return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
    }).join('')

    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {
      const y = PLB.y - DH * i
      return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
    }).join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    // For bar chart, labels are placed between grid lines
    const xLabels = labels
      .map((label, i) => {
        const x = PLB.x + DW * i + DW / 2
        return `<text class="label label-${i}" x="${x}" y="${H - PAD.b / 2}" text-anchor="middle">${label}</text>`
      })
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawDatasets() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (this.isDatasetsHidden) return ''

    const datasetsCount = datasets.length
    const barWidth = DW / datasetsCount * 0.8 // 80% of available width
    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)

    const datasetsHtml = datasets
      .map((dataset, datasetIndex) => {
        const c = col(datasetIndex)
        const barsHtml = dataset.data
          .map((value, valueIndex) => {
            const barHeight = this.getHeight(value)
            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex
            const y = PLB.y - barHeight

            return `<rect class="bar bar-${valueIndex}" x="${x}" y="${y}" width="${barWidth}" height="${barHeight}" fill="${c}" />`
          })
          .join('')

        return `<g class="dataset dataset-${datasetIndex}">${barsHtml}</g>`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const datasetsCount = datasets.length
    const barWidth = DW / datasetsCount * 0.8
    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)

    const dataLabelsHtml = datasets
      .map((dataset, datasetIndex) => {
        const c = col(datasetIndex)
        const labelElements = dataset.data.map((value, valueIndex) => {
          const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex + barWidth / 2
          const barHeight = this.getHeight(value)
          const y = PLB.y - barHeight - 1
          
          return `<text class="dataLabel dataLabel-${valueIndex}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${value}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${datasetIndex}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }
}
```
# task-16 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class AreaChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB, PLT } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')\n        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c}; opacity:0.5;\" points=\"${areaPoints}\" />`\n      })\n      .join('')\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g><g class=\"datasets\">${datasetsHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content for the bar group\n    const barGroupIndex = Math.floor((mouseX - PLB.x) / DW)\n    const validBarIndex = Math.max(0, Math.min(barGroupIndex, labels.length - 1))\n    \n    const label = labels[validBarIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[validBarIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    // For bar chart, we need one more grid line\n    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    // For bar chart, labels are placed between grid lines\n    const xLabels = labels\n      .map((label, i) => {\n        const x = PLB.x + DW * i + DW / 2\n        return `<text class=\"label label-${i}\" x=\"${x}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      })\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8 // 80% of available width\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const datasetsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = dataset.data\n          .map((value, valueIndex) => {\n            const barHeight = this.getHeight(value)\n            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex\n            const y = PLB.y - barHeight\n\n            return `<rect class=\"bar bar-${valueIndex}\" x=\"${x}\" y=\"${y}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n          })\n          .join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const dataLabelsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const labelElements = dataset.data.map((value, valueIndex) => {\n          const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex + barWidth / 2\n          const barHeight = this.getHeight(value)\n          const y = PLB.y - barHeight - 1\n          \n          return `<text class=\"dataLabel dataLabel-${valueIndex}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${value}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${datasetIndex}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class StepChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPoints(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPoints(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    data.forEach((v, i) => {\n      const centerX = PLB.x + DW * i\n      const y = this.getY(v)\n      \n      if (i === 0) {\n        // First segment - half width to the left\n        points.push(`${centerX - DW / 2} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else if (i === data.length - 1) {\n        // Last segment - half width to the right\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else {\n        // Middle segments - full width\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      }\n    })\n\n    return points.join(',')\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (dataLabelsElement) {\n    dataLabelsElement.disabled = type === 'scatter'\n  }\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "- In `./common/PieChart.js`, class `PieChart` inherits from `Chart`, `PieChart`:\n  - append g element (class `datasets`) inside `svg` and make it fill the most area of `svg`\n  - append g element (class `dataset dataset-0`) inside `.datasets` for the first `datasets` item\n  - append sectors (path elements, each class `sector sector-{index}`) with the unique color inside `.dataset` for each `dataset.data` item\n  - all the sectors form a large circle\n  - the area of each sector is related to its proportion of the data\n- Select the option `Pie Chart` of `#type` to create `PieChart` instance, make `#axes`, `#grids`, `#pointStyle` disabled, and make `#datasets` single selection mode\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/PieChart.js
import { Chart } from './Chart.js'
import { col } from './ChartTheme'

export class PieChart extends Chart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { datasets } = this.config.data

    if (this.isDatasetsHidden || !datasets.length) return ''

    // Use the first dataset for pie chart
    const dataset = datasets[0]
    const data = dataset.data
    const total = data.reduce((sum, value) => sum + value, 0)
    
    // Calculate center and radius
    const centerX = this.W / 2
    const centerY = this.H / 2
    const radius = Math.min(this.W, this.H) / 2 - Math.max(this.PAD.l, this.PAD.r, this.PAD.t, this.PAD.b) - 5

    let currentAngle = 0
    const sectorsHtml = data.map((value, index) => {
      const angle = (value / total) * 2 * Math.PI
      const startAngle = currentAngle
      const endAngle = currentAngle + angle
      
      const x1 = centerX + radius * Math.cos(startAngle)
      const y1 = centerY + radius * Math.sin(startAngle)
      const x2 = centerX + radius * Math.cos(endAngle)
      const y2 = centerY + radius * Math.sin(endAngle)
      
      const largeArcFlag = angle > Math.PI ? 1 : 0
      
      const pathData = [
        `M ${centerX} ${centerY}`,
        `L ${x1} ${y1}`,
        `A ${radius} ${radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,
        'Z'
      ].join(' ')
      
      currentAngle = endAngle
      
      const color = col(index)
      return `<path class="sector sector-${index}" d="${pathData}" fill="${color}" />`
    }).join('')

    return `<g class="datasets"><g class="dataset dataset-0">${sectorsHtml}</g></g>`
  }
}
```

```javascript
index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', createChart)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  
  await createChart()
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  const legendsElement = document.querySelector('#legends')
  const dataLabelsElement = document.querySelector('#dataLabels')
  const pointStyleElement = document.querySelector('#pointStyle')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  const legends = legendsElement ? legendsElement.checked : true
  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false
  const pointStyle = pointStyleElement ? pointStyleElement.value : ''
  
  // Disable/enable elements based on chart type
  if (axesElement) {
    axesElement.disabled = (type === 'pie' || type === 'doughnut')
  }
  if (gridsElement) {
    gridsElement.disabled = (type === 'pie' || type === 'doughnut')
  }
  if (pointStyleElement) {
    pointStyleElement.disabled = (type === 'pie' || type === 'doughnut')
  }
  if (dataLabelsElement) {
    dataLabelsElement.disabled = type === 'scatter'
  }
  
  // Set datasets selection mode
  if (datasetsElement) {
    if (type === 'pie' || type === 'doughnut') {
      datasetsElement.removeAttribute('multiple')
      // Select only the first option if multiple are selected
      const selectedOptions = Array.from(datasetsElement.selectedOptions)
      if (selectedOptions.length > 1) {
        datasetsElement.value = selectedOptions[0].value
      }
    } else {
      datasetsElement.setAttribute('multiple', 'multiple')
    }
  }
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids,
      legends: legends,
      dataLabels: dataLabels,
      pointStyle: pointStyle
    }
  }
  
  const chart = await Chart.create(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```
# task-16 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class AreaChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB, PLT } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')\n        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c}; opacity:0.5;\" points=\"${areaPoints}\" />`\n      })\n      .join('')\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g><g class=\"datasets\">${datasetsHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content for the bar group\n    const barGroupIndex = Math.floor((mouseX - PLB.x) / DW)\n    const validBarIndex = Math.max(0, Math.min(barGroupIndex, labels.length - 1))\n    \n    const label = labels[validBarIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[validBarIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    // For bar chart, we need one more grid line\n    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    // For bar chart, labels are placed between grid lines\n    const xLabels = labels\n      .map((label, i) => {\n        const x = PLB.x + DW * i + DW / 2\n        return `<text class=\"label label-${i}\" x=\"${x}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      })\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8 // 80% of available width\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const datasetsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = dataset.data\n          .map((value, valueIndex) => {\n            const barHeight = this.getHeight(value)\n            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex\n            const y = PLB.y - barHeight\n\n            return `<rect class=\"bar bar-${valueIndex}\" x=\"${x}\" y=\"${y}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n          })\n          .join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const dataLabelsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const labelElements = dataset.data.map((value, valueIndex) => {\n          const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex + barWidth / 2\n          const barHeight = this.getHeight(value)\n          const y = PLB.y - barHeight - 1\n          \n          return `<text class=\"dataLabel dataLabel-${valueIndex}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${value}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${datasetIndex}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/PieChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme'\n\nexport class PieChart extends Chart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden || !datasets.length) return ''\n\n    // Use the first dataset for pie chart\n    const dataset = datasets[0]\n    const data = dataset.data\n    const total = data.reduce((sum, value) => sum + value, 0)\n    \n    // Calculate center and radius\n    const centerX = this.W / 2\n    const centerY = this.H / 2\n    const radius = Math.min(this.W, this.H) / 2 - Math.max(this.PAD.l, this.PAD.r, this.PAD.t, this.PAD.b) - 5\n\n    let currentAngle = 0\n    const sectorsHtml = data.map((value, index) => {\n      const angle = (value / total) * 2 * Math.PI\n      const startAngle = currentAngle\n      const endAngle = currentAngle + angle\n      \n      const x1 = centerX + radius * Math.cos(startAngle)\n      const y1 = centerY + radius * Math.sin(startAngle)\n      const x2 = centerX + radius * Math.cos(endAngle)\n      const y2 = centerY + radius * Math.sin(endAngle)\n      \n      const largeArcFlag = angle > Math.PI ? 1 : 0\n      \n      const pathData = [\n        `M ${centerX} ${centerY}`,\n        `L ${x1} ${y1}`,\n        `A ${radius} ${radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,\n        'Z'\n      ].join(' ')\n      \n      currentAngle = endAngle\n      \n      const color = col(index)\n      return `<path class=\"sector sector-${index}\" d=\"${pathData}\" fill=\"${color}\" />`\n    }).join('')\n\n    return `<g class=\"datasets\"><g class=\"dataset dataset-0\">${sectorsHtml}</g></g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class StepChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPoints(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPoints(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    data.forEach((v, i) => {\n      const centerX = PLB.x + DW * i\n      const y = this.getY(v)\n      \n      if (i === 0) {\n        // First segment - half width to the left\n        points.push(`${centerX - DW / 2} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else if (i === data.length - 1) {\n        // Last segment - half width to the right\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else {\n        // Middle segments - full width\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      }\n    })\n\n    return points.join(',')\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  // Disable/enable elements based on chart type\n  if (axesElement) {\n    axesElement.disabled = (type === 'pie' || type === 'doughnut')\n  }\n  if (gridsElement) {\n    gridsElement.disabled = (type === 'pie' || type === 'doughnut')\n  }\n  if (pointStyleElement) {\n    pointStyleElement.disabled = (type === 'pie' || type === 'doughnut')\n  }\n  if (dataLabelsElement) {\n    dataLabelsElement.disabled = type === 'scatter'\n  }\n  \n  // Set datasets selection mode\n  if (datasetsElement) {\n    if (type === 'pie' || type === 'doughnut') {\n      datasetsElement.removeAttribute('multiple')\n      // Select only the first option if multiple are selected\n      const selectedOptions = Array.from(datasetsElement.selectedOptions)\n      if (selectedOptions.length > 1) {\n        datasetsElement.value = selectedOptions[0].value\n      }\n    } else {\n      datasetsElement.setAttribute('multiple', 'multiple')\n    }\n  }\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "- In `./common/PieChart.js`, class `PieChart` inherits from `Chart`, `PieChart`:\n  - append g element (class `datasets`) inside `svg` and make it fill the most area of `svg`\n  - append g element (class `dataset dataset-0`) inside `.datasets` for the first `datasets` item\n  - append sectors (path elements, each class `sector sector-{index}`) with the unique color inside `.dataset` for each `dataset.data` item\n  - all the sectors form a large circle\n  - the area of each sector is related to its proportion of the data\n- Select the option `Pie Chart` of `#type` to create `PieChart` instance, make `#axes`, `#grids`, `#pointStyle` disabled, and make `#datasets` single selection mode\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/AreaChart.js,common/BarChart.js,common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/LineChart.js,common/PieChart.js,common/ScatterChart.js,common/SmoothLineChart.js,common/StepChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 16\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec test/task-15.spec test/task-16.spec \nRunning 81 tests using 6 workers\n  1) [chromium] › test/task-16.spec.js:28:1 › PieChart | pies ──────────────────────────────────────\n    Error: expect(locator).toBeHidden() failed\n    Locator:  locator('.chart .grids')\n    Expected: hidden\n    Received: visible\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toBeHidden\" with timeout 5000ms\n      - waiting for locator('.chart .grids')\n        9 × locator resolved to <g class=\"grids\">…</g>\n          - unexpected value \"visible\"\n      33 |   await expect(page.locator('.chart .dataset-0 path.sector')).toHaveCount(5)\n      34 |\n    > 35 |   await expect(page.locator('.chart .grids')).toBeHidden()\n         |                                               ^\n      36 |   await expect(page.locator('.chart .axes')).toBeHidden()\n      37 | })\n      38 |\n        at ./task-16.spec.js:35:47\n    Error Context: test-results/task-16-PieChart-pies-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-16.spec.js:28:1 › PieChart | pies ───────────────────────────────────────\n  80 passed (7.9s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```common/AreaChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class AreaChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB, PLT } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const areasHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')
        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`

        return `<polygon class="area area-${i}" style="fill:${c}; opacity:0.5;" points="${areaPoints}" />`
      })
      .join('')

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="areas">${areasHtml}</g><g class="datasets">${datasetsHtml}</g>`
  }
}
```

```common/BarChart.js
import { Chart } from './Chart.js'
import { col } from './ChartTheme'

export class BarChart extends Chart {
  constructor(config) {
    super(config)
    this.tooltipVisible = false
  }

  draw() {
    super.draw()
    
    // Add tooltips container
    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    tooltipsElement.setAttribute('class', 'tooltips hidden')
    this.svg.appendChild(tooltipsElement)
    
    // Add event listeners for tooltip functionality
    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))
    this.svg.addEventListener('mouseleave', () => this.hideTooltip())
  }

  handleMouseMove(e) {
    const rect = this.svg.getBoundingClientRect()
    const svgPoint = this.svg.createSVGPoint()
    svgPoint.x = e.clientX
    svgPoint.y = e.clientY
    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())
    
    // Check if mouse is over datasets area
    const { PLB, PLT, PRB } = this
    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {
      this.hideTooltip()
      return
    }
    
    this.showTooltip(svgCoords.x, svgCoords.y)
  }

  showTooltip(mouseX, mouseY) {
    const { DW, PLB, config } = this
    const { labels, datasets } = config.data
    
    // Find closest grid-x
    const gridIndex = Math.round((mouseX - PLB.x) / DW)
    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length))
    
    // Update grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach((grid, i) => {
      if (i === clampedIndex) {
        grid.classList.add('selected')
      } else {
        grid.classList.remove('selected')
      }
    })
    
    // Show tooltip
    const tooltipsElement = this.svg.querySelector('.tooltips')
    tooltipsElement.classList.remove('hidden')
    
    // Clear existing tooltip content
    tooltipsElement.innerHTML = ''
    
    // Calculate tooltip dimensions
    const tooltipWidth = 20
    const tooltipHeight = datasets.length * 3 + 4
    
    // Position tooltip near mouse but keep it within bounds
    let tooltipX = mouseX + 2
    let tooltipY = mouseY - tooltipHeight / 2
    
    // Keep tooltip within chart bounds
    if (tooltipX + tooltipWidth > this.PRB.x) {
      tooltipX = mouseX - tooltipWidth - 2
    }
    if (tooltipY < this.PLT.y) {
      tooltipY = this.PLT.y
    }
    if (tooltipY + tooltipHeight > this.PLB.y) {
      tooltipY = this.PLB.y - tooltipHeight
    }
    
    // Add background rect
    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
    bgRect.setAttribute('class', 'bg')
    bgRect.setAttribute('x', tooltipX)
    bgRect.setAttribute('y', tooltipY)
    bgRect.setAttribute('width', tooltipWidth)
    bgRect.setAttribute('height', tooltipHeight)
    tooltipsElement.appendChild(bgRect)
    
    // Add tooltip content for the bar group
    const barGroupIndex = Math.floor((mouseX - PLB.x) / DW)
    const validBarIndex = Math.max(0, Math.min(barGroupIndex, labels.length - 1))
    
    const label = labels[validBarIndex]
    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
    labelText.setAttribute('x', tooltipX + 1)
    labelText.setAttribute('y', tooltipY + 2)
    labelText.setAttribute('font-size', '1.5')
    labelText.setAttribute('font-weight', 'bold')
    labelText.textContent = label
    tooltipsElement.appendChild(labelText)
    
    datasets.forEach((dataset, i) => {
      const value = dataset.data[validBarIndex]
      const color = col(i)
      
      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      dataText.setAttribute('x', tooltipX + 1)
      dataText.setAttribute('y', tooltipY + 4 + i * 3)
      dataText.setAttribute('font-size', '1.2')
      dataText.setAttribute('fill', color)
      dataText.textContent = `${dataset.label}: ${value}`
      tooltipsElement.appendChild(dataText)
    })
  }

  hideTooltip() {
    const tooltipsElement = this.svg.querySelector('.tooltips')
    if (tooltipsElement) {
      tooltipsElement.classList.add('hidden')
    }
    
    // Remove grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach(grid => {
      grid.classList.remove('selected')
    })
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    // For bar chart, we need one more grid line
    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {
      const x = PLB.x + DW * i
      return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
    }).join('')

    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {
      const y = PLB.y - DH * i
      return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
    }).join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    // For bar chart, labels are placed between grid lines
    const xLabels = labels
      .map((label, i) => {
        const x = PLB.x + DW * i + DW / 2
        return `<text class="label label-${i}" x="${x}" y="${H - PAD.b / 2}" text-anchor="middle">${label}</text>`
      })
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawDatasets() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (this.isDatasetsHidden) return ''

    const datasetsCount = datasets.length
    const barWidth = DW / datasetsCount * 0.8 // 80% of available width
    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)

    const datasetsHtml = datasets
      .map((dataset, datasetIndex) => {
        const c = col(datasetIndex)
        const barsHtml = dataset.data
          .map((value, valueIndex) => {
            const barHeight = this.getHeight(value)
            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex
            const y = PLB.y - barHeight

            return `<rect class="bar bar-${valueIndex}" x="${x}" y="${y}" width="${barWidth}" height="${barHeight}" fill="${c}" />`
          })
          .join('')

        return `<g class="dataset dataset-${datasetIndex}">${barsHtml}</g>`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const datasetsCount = datasets.length
    const barWidth = DW / datasetsCount * 0.8
    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)

    const dataLabelsHtml = datasets
      .map((dataset, datasetIndex) => {
        const c = col(datasetIndex)
        const labelElements = dataset.data.map((value, valueIndex) => {
          const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex + barWidth / 2
          const barHeight = this.getHeight(value)
          const y = PLB.y - barHeight - 1
          
          return `<text class="dataLabel dataLabel-${valueIndex}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${value}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${datasetIndex}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }
}
```

```common/Chart.js
import { col, getColor } from './ChartTheme'
import { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'

export class Chart {
  /** @type {SVGElement} */
  svg
  /** @type {ChartConfig} */
  config

  /**
   * @param {ChartConfig} config
   */
  constructor(config) {
    this.config = config

    const svg = document.createElementNS(SVG_NS, 'svg')
    svg.setAttribute('id', config.id)
    svg.setAttribute('class', `chart ${config.type}`)
    svg.setAttribute('viewBox', '0 0 100 70')
    // svg.setAttribute('data-config', JSON.stringify({ ...config }))
    this.svg = svg

    const {
      data: { labels, datasets },
      options,
    } = config
    const values = getMinMaxValue(datasets)
    this.isDatasetsHidden = options?.datasets === false
    this.isLegendsHidden = options?.legends === false
    this.isGridsHidden = options?.grids === false
    this.isAxesHidden = options?.axes === false
    this.isDataLabelsHidden = options?.dataLabels === false

    // utils
    const LEN = (this.LEN = labels.length)
    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)
    const W = (this.W = 100)
    const H = (this.H = 70)
    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })
    if (this.isLegendsHidden) PAD.t = 2
    else PAD.t = 15 // increase top padding for legends
    if (this.isAxesHidden) {
      PAD.l = 2
      PAD.b = 2
    }
    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count
    this.GRID_Y = 5 // vertical grid rects count
    this.MAX_V = values.max
    this.MIN_V = values.min
    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top
    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top
    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom
    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom
    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height
    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width
    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN

    this.HIDDEN = 'hidden'
    this.SELECTED = 'selected'

    this.hiddenDatasets = new Set()
  }

  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawXAxes()} 
      ${this.drawYAxes()} 
      ${this.drawGrids()} 
      ${this.drawDatasets()}
      ${this.drawPoints()}
      ${this.drawDataLabels()}
    `

    this.onAfterDraw()
  }

  onBeforeDraw() {}

  onAfterDraw() {
    // this.debug()
    this.attachLegendListeners()
  }

  attachLegendListeners() {
    const legends = this.svg.querySelectorAll('.legend')
    legends.forEach((legend, index) => {
      legend.addEventListener('click', () => {
        this.toggleDataset(index)
      })
    })
  }

  toggleDataset(index) {
    const legend = this.svg.querySelector(`.legend-${index}`)
    const dataset = this.svg.querySelector(`.dataset-${index}`)
    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)
    const points = this.svg.querySelector(`.points-${index}`)

    if (this.hiddenDatasets.has(index)) {
      // Show dataset
      this.hiddenDatasets.delete(index)
      legend?.classList.remove(this.HIDDEN)
      dataset?.classList.remove(this.HIDDEN)
      dataLabels?.classList.remove(this.HIDDEN)
      points?.classList.remove(this.HIDDEN)
    } else {
      // Hide dataset
      this.hiddenDatasets.add(index)
      legend?.classList.add(this.HIDDEN)
      dataset?.classList.add(this.HIDDEN)
      dataLabels?.classList.add(this.HIDDEN)
      points?.classList.add(this.HIDDEN)
    }
  }

  drawLegends() {
    if (this.isLegendsHidden) return ''

    const { datasets } = this.config.data
    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 10 + i * 20
        const y = 5
        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''
        return `
          <g class="legend legend-${i} ${hiddenClass}">
            <circle cx="${x}" cy="${y}" fill="${c}" />
            <text x="${x + 2}" y="${y + 1}">${dataset.label}</text>
          </g>
        `
      })
      .join('')

    return `<g class="legends">${legendsHtml}</g>`
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = getIndexArray(GRID_X + 1)
      .map((i) => {
        const x = PLB.x + DW * i
        return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
      })
      .join('')

    const gridYs = getIndexArray(GRID_Y + 1)
      .map((i) => {
        const y = PLB.y - DH * i
        return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
      })
      .join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const xLabels = labels
      .map(
        (label, i) =>
          `<text class="label label-${i}" x="${PLB.x + DW * i}" y="${H - PAD.b / 2}" text-anchor="${
            i === LEN - 1 ? 'end' : 'middle'
          }">${label}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawYAxes() {
    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const DV = (MAX_V - MIN_V) / GRID_Y
    const yLabels = getIndexArray(GRID_Y + 1)
      .map(
        (i) =>
          `<text class="label label-${i}" x="${PLB.x - 1}" y="${
            PLB.y - DH * i + (i === 0 ? 0 : 1)
          }" text-anchor="end">${MIN_V + DV * i}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-y">
  <polyline class="axis axis-y" points="${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}" ${arrow} />
  ${yLabels}
</g>`
  }

  drawDatasets() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawPoints() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawDataLabels() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    return -1
  }

  /**
   * @param {number} v
   */
  getY(v) {
    const { PLB } = this
    return PLB.y - this.getHeight(v)
  }

  /**
   * @param {number} v
   */
  getHeight(v) {
    const { H, MAX_V, MIN_V, PAD } = this
    const H1 = H - PAD.t - PAD.b
    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1
  }

  /**
   * @param {ChartConfig} config
   * @returns {Promise<Chart>}
   */
  static async create(config) {
    const { type } = config
    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`
    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]
    return new ChartClass(config)
  }
}
```

```common/Chart.scss
@use './config';

.chart {
  display: block;
  width: 100%;
  height: 100%;

  &:nth-child(4n + 2),
  &:nth-child(4n + 3) {
    background-color: #f6f6f6;
  }

  .hidden {
    display: none;
  }

  .debug {
    fill: #ccc;
    text-anchor: end;
  }

  polyline,
  line {
    stroke: black;
    stroke-width: 0.2;
    fill: none;
    stroke-linecap: round;
    stroke-linejoin: round;
  }

  text {
    font-size: 2px;
  }

  .legends {
    .legend {
      cursor: pointer;

      &:hover {
        opacity: 0.6;
      }

      &.hidden {
        display: block;
        opacity: 0.3;
      }

      circle {
        r: 1;
      }

      text {
        text-anchor: start;
      }
    }
  }

  .grids {
    .grid {
      stroke: #ddd;
      stroke-width: 0.1;
    }

    .grid-x {
      &.selected {
        stroke: #aaa;
        stroke-width: 0.2;
        stroke-dasharray: 0.5 0.5;
      }
    }
  }

  .axes {
    .axis {
      stroke: #ddd;
      stroke-width: 0.4;
    }
  }

  .datasets {
    .dataset {
      stroke-width: 0.4;
      fill: none;
    }
  }

  // .points {
  // }

  .dataLabels {
    text.dataLabel {
      text-anchor: middle;
      stroke-width: 0.1;
    }
  }

  .tooltips {
    pointer-events: none;

    .bg {
      stroke: #ccc;
      stroke-width: 0.1;
      fill: rgba(255, 255, 255, 0.9);
    }

    text {
      font-size: 1.2px;
    }
  }
}
```

```common/ChartTheme.js
const theme = 'default'

export const themes = {
  default: {
    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],
  },
  dark: {
    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],
  },
}

export function getColor(index) {
  const colors = themes[theme].colors
  return colors[index % colors.length]
}

export const col = getColor
```

```common/LineChart.js
import { Chart } from './Chart'
import { col } from './ChartTheme'
import { Point } from './util'

export class LineChart extends Chart {
  constructor(config) {
    super(config)
    this.tooltipVisible = false
  }

  draw() {
    super.draw()
    
    // Add tooltips container
    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    tooltipsElement.setAttribute('class', 'tooltips hidden')
    this.svg.appendChild(tooltipsElement)
    
    // Add event listeners for tooltip functionality
    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))
    this.svg.addEventListener('mouseleave', () => this.hideTooltip())
  }

  handleMouseMove(e) {
    const rect = this.svg.getBoundingClientRect()
    const svgPoint = this.svg.createSVGPoint()
    svgPoint.x = e.clientX
    svgPoint.y = e.clientY
    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())
    
    // Check if mouse is over datasets area
    const { PLB, PLT, PRB } = this
    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {
      this.hideTooltip()
      return
    }
    
    this.showTooltip(svgCoords.x, svgCoords.y)
  }

  showTooltip(mouseX, mouseY) {
    const { DW, PLB, config } = this
    const { labels, datasets } = config.data
    
    // Find closest grid-x
    const gridIndex = Math.round((mouseX - PLB.x) / DW)
    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))
    
    // Update grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach((grid, i) => {
      if (i === clampedIndex) {
        grid.classList.add('selected')
      } else {
        grid.classList.remove('selected')
      }
    })
    
    // Show tooltip
    const tooltipsElement = this.svg.querySelector('.tooltips')
    tooltipsElement.classList.remove('hidden')
    
    // Clear existing tooltip content
    tooltipsElement.innerHTML = ''
    
    // Calculate tooltip dimensions
    const tooltipWidth = 20
    const tooltipHeight = datasets.length * 3 + 4
    
    // Position tooltip near mouse but keep it within bounds
    let tooltipX = mouseX + 2
    let tooltipY = mouseY - tooltipHeight / 2
    
    // Keep tooltip within chart bounds
    if (tooltipX + tooltipWidth > this.PRB.x) {
      tooltipX = mouseX - tooltipWidth - 2
    }
    if (tooltipY < this.PLT.y) {
      tooltipY = this.PLT.y
    }
    if (tooltipY + tooltipHeight > this.PLB.y) {
      tooltipY = this.PLB.y - tooltipHeight
    }
    
    // Add background rect
    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
    bgRect.setAttribute('class', 'bg')
    bgRect.setAttribute('x', tooltipX)
    bgRect.setAttribute('y', tooltipY)
    bgRect.setAttribute('width', tooltipWidth)
    bgRect.setAttribute('height', tooltipHeight)
    tooltipsElement.appendChild(bgRect)
    
    // Add tooltip content
    const label = labels[clampedIndex]
    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
    labelText.setAttribute('x', tooltipX + 1)
    labelText.setAttribute('y', tooltipY + 2)
    labelText.setAttribute('font-size', '1.5')
    labelText.setAttribute('font-weight', 'bold')
    labelText.textContent = label
    tooltipsElement.appendChild(labelText)
    
    datasets.forEach((dataset, i) => {
      const value = dataset.data[clampedIndex]
      const color = col(i)
      
      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      dataText.setAttribute('x', tooltipX + 1)
      dataText.setAttribute('y', tooltipY + 4 + i * 3)
      dataText.setAttribute('font-size', '1.2')
      dataText.setAttribute('fill', color)
      dataText.textContent = `${dataset.label}: ${value}`
      tooltipsElement.appendChild(dataText)
    })
  }

  hideTooltip() {
    const tooltipsElement = this.svg.querySelector('.tooltips')
    if (tooltipsElement) {
      tooltipsElement.classList.add('hidden')
    }
    
    // Remove grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach(grid => {
      grid.classList.remove('selected')
    })
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { pointStyle } = config.options || {}

    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.8" fill="${c}" />`
          } else if (pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.8}" y="${y - 0.8}" width="1.6" height="1.6" fill="${c}" />`
          }
        }).join('')

        return `<g class="points points-${i}">${pointElements}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 1
          
          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    const { DW, PLB } = this
    const { x, y } = point
    if (x < PLB.x || y < this.PLT.y) return -1

    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))
    const index = Math.floor((indexForHalfDW + 1) / 2)
    // console.log({ x, DW, index })
    return index
  }
}
```

```common/PieChart.js
import { Chart } from './Chart.js'
import { col } from './ChartTheme'

export class PieChart extends Chart {
  constructor(config) {
    super(config)
    // For pie charts, hide grids and axes by default
    this.isGridsHidden = true
    this.isAxesHidden = true
  }

  drawDatasets() {
    const { datasets } = this.config.data

    if (this.isDatasetsHidden || !datasets.length) return ''

    // Use the first dataset for pie chart
    const dataset = datasets[0]
    const data = dataset.data
    const total = data.reduce((sum, value) => sum + value, 0)
    
    // Calculate center and radius
    const centerX = this.W / 2
    const centerY = this.H / 2
    const radius = Math.min(this.W, this.H) / 2 - Math.max(this.PAD.l, this.PAD.r, this.PAD.t, this.PAD.b) - 5

    let currentAngle = 0
    const sectorsHtml = data.map((value, index) => {
      const angle = (value / total) * 2 * Math.PI
      const startAngle = currentAngle
      const endAngle = currentAngle + angle
      
      const x1 = centerX + radius * Math.cos(startAngle)
      const y1 = centerY + radius * Math.sin(startAngle)
      const x2 = centerX + radius * Math.cos(endAngle)
      const y2 = centerY + radius * Math.sin(endAngle)
      
      const largeArcFlag = angle > Math.PI ? 1 : 0
      
      const pathData = [
        `M ${centerX} ${centerY}`,
        `L ${x1} ${y1}`,
        `A ${radius} ${radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,
        'Z'
      ].join(' ')
      
      currentAngle = endAngle
      
      const color = col(index)
      return `<path class="sector sector-${index}" d="${pathData}" fill="${color}" />`
    }).join('')

    return `<g class="datasets"><g class="dataset dataset-0">${sectorsHtml}</g></g>`
  }
}
```

```common/ScatterChart.js
import { LineChart } from './LineChart.js'

export class ScatterChart extends LineChart {
  constructor(config) {
    // Set default options for scatter chart
    config.options = {
      ...config.options,
      pointStyle: config.options?.pointStyle || 'circle',
      dataLabels: true
    }
    super(config)
  }

  drawDatasets() {
    // Hide all dataset lines for scatter chart
    return ''
  }
}
```

```common/SmoothLineChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class SmoothLineChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))
        
        if (points.length < 2) {
          return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points.map(p => `${p.x} ${p.y}`).join(',')}" />`
        }

        const pathData = this.createSmoothPath(points)
        return `<path class="dataset dataset-${i}" style="stroke:${c}; fill:none;" title="${d.label}" d="${pathData}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createSmoothPath(points) {
    if (points.length < 2) {
      return `M ${points[0].x} ${points[0].y}`
    }
    
    if (points.length === 2) {
      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`
    }

    let path = `M ${points[0].x} ${points[0].y}`

    for (let i = 1; i < points.length; i++) {
      const prev = points[i - 1]
      const curr = points[i]
      const next = points[i + 1]

      let cp1x, cp1y, cp2x, cp2y

      if (i === 1) {
        // First curve
        const tension = 0.3
        cp1x = prev.x + (curr.x - prev.x) * tension
        cp1y = prev.y + (curr.y - prev.y) * tension
        
        if (next) {
          cp2x = curr.x - (next.x - prev.x) * tension * 0.5
          cp2y = curr.y - (next.y - prev.y) * tension * 0.5
        } else {
          cp2x = curr.x - (curr.x - prev.x) * tension
          cp2y = curr.y - (curr.y - prev.y) * tension
        }
      } else if (i === points.length - 1) {
        // Last curve
        const tension = 0.3
        const prevPrev = points[i - 2]
        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5
        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5
        cp2x = curr.x - (curr.x - prev.x) * tension
        cp2y = curr.y - (curr.y - prev.y) * tension
      } else {
        // Middle curves
        const tension = 0.3
        const prevPrev = points[i - 2]
        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5
        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5
        cp2x = curr.x - (next.x - prev.x) * tension * 0.5
        cp2y = curr.y - (next.y - prev.y) * tension * 0.5
      }

      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`
    }

    return path
  }
}
```

```common/StepChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class StepChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = this.createStepPoints(d.data)

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createStepPoints(data) {
    const { DW, PLB } = this
    const points = []

    data.forEach((v, i) => {
      const centerX = PLB.x + DW * i
      const y = this.getY(v)
      
      if (i === 0) {
        // First segment - half width to the left
        points.push(`${centerX - DW / 2} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      } else if (i === data.length - 1) {
        // Last segment - half width to the right
        points.push(`${centerX} ${this.getY(data[i - 1])}`)
        points.push(`${centerX} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      } else {
        // Middle segments - full width
        points.push(`${centerX} ${this.getY(data[i - 1])}`)
        points.push(`${centerX} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      }
    })

    return points.join(',')
  }
}
```

```common/config.scss
$color: #333;
$bgColor: #f5f5f5;
$primary: #4a90e2;
$border-radius: 4px;
$padding: 20px;

body {
  margin: 0;
  color: $color;
  background-color: $bgColor;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
}

.root {
  display: flex;
  padding: $padding;
  gap: 30px;

  #configs {
    flex:1;
    display: flex;
    flex-direction: column;
    gap: 20px;
    padding: 24px;
    background: white;
    border-radius: $border-radius;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);

    label {
      display: flex;
      flex-direction: column;
      gap: 8px;
      font-weight: 500;

      &:has(input[type='checkbox']) {
        flex-direction: row;
        align-items: center;
        gap: 8px;
      }
    }

    select,
    input[type='checkbox'] {
      padding: 8px;
      border: 1px solid #ddd;
      border-radius: $border-radius;
      width: 100%;

      &:focus {
        outline: none;
        border-color: $primary;
      }

      &[multiple] {
        height: 70px;
      }
    }

    input[type='checkbox'] {
      width: auto;
      margin: 0;
      cursor: pointer;
    }
  }

  #chart {
    width: 70vw;
    height: 49vw;
    background: white;
    border-radius: $border-radius;
    // padding: $padding;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  }
}
```

```common/util.js
/**
 * @param {string} selector
 * @returns {any}
 */
export function $(selector) {
  return document.querySelector(selector)
}

/**
 * @param {string} selector
 * @returns {any[]}
 */
export function $All(selector) {
  return [...document.querySelectorAll(selector)]
}

export const SVG_NS = 'http://www.w3.org/2000/svg'

export class ChartConfig {
  /** @type {string} */
  id
  /** @type {string} */
  type
  /** @type {ChartData} */
  data
  /** @type {ChartOptions=} */
  options
}

export class ChartData {
  /** @type {string[]} */
  labels
  /** @type {ChartDataset[]} */
  datasets = []
}

export class ChartDataset {
  /** @type {string} */
  label
  /** @type {number[]} */
  data
  /** @type {boolean} */
  hidden
}

export class ChartOptions {
  /** @type {boolean} */
  legends
  /** @type {boolean} */
  grids
  /** @type {boolean} */
  axes
  /** @type {boolean} */
  datasets
  /** @type {boolean} */
  lineSmooth
  /** @type {string} */
  pointStyle
  /** @type {boolean} */
  dataLabels
  /** @type {boolean} */
  tooltips
  /** @type {boolean} */
  axesArrows
  /** @type {number} */
  gridXCount
}

export class Point {
  /** @type {number} */
  x
  /** @type {number} */
  y

  /**
   * @param {Point} point
   * @param {Rect} rect
   */
  static isInRect(point, rect) {
    return (
      point.x >= rect.x &&
      point.x <= rect.x + rect.width &&
      point.y >= rect.y &&
      point.y <= rect.y + rect.height
    )
  }
}

export class Rect {
  /** @type {number} */
  x
  /** @type {number} */
  y
  /** @type {number} */
  width
  /** @type {number} */
  height
}

export function getIndexArray(length) {
  const arr = []
  for (let i = 0; i < length; i++) {
    arr.push(i)
  }
  return arr
  // return new Array(length).fill(0)
}

export const { min, max, abs } = Math

/**
 *
 * @param {ChartDataset[]} datasets
 */
export function getMinMaxValue(datasets) {
  return {
    min: min(...datasets.map((d) => min(...d.data))),
    max: max(...datasets.map((d) => max(...d.data))),
  }
}

export const DENSITY = document.body.clientWidth / 2 / 100
export const RAD = Math.PI / 180
```

```index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Chart</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <div id="configs">
        <label
          >Chart Type:<br />
          <select id="type">
            <option value="line">Line Chart</option>
            <option value="smoothLine">SmoothLine Chart</option>
            <option value="scatter">Scatter Chart</option>
            <option value="step">Step Chart</option>
            <option value="area">Area Chart</option>
            <option value="bar">Bar Chart</option>
            <option value="pie">Pie Chart</option>
            <option value="doughnut">Doughnut Chart</option>
          </select>
        </label>

        <label><input type="checkbox" id="axes" checked /> Axes</label>
        <label><input type="checkbox" id="grids" checked /> Grids</label>
        <label><input type="checkbox" id="legends" checked /> Legends</label>
        <label><input type="checkbox" id="dataLabels" /> DataLabels</label>

        <label
          >Select PointStyle<br />
          <select id="pointStyle">
            <option value=""></option>
            <option value="circle">circle</option>
            <option value="rect">rect</option>
          </select>
        </label>

        <label
          >Y Value(s):<br />
          <select id="datasets" multiple>
            <option value="Pass@2" selected>Pass@2</option>
            <option value="Pass@1" selected>Pass@1</option>
            <option value="Error@1" selected>Error@1</option>
          </select>
        </label>
      </div>
      <div id="chart"></div>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```

```index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', createChart)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  
  await createChart()
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  const legendsElement = document.querySelector('#legends')
  const dataLabelsElement = document.querySelector('#dataLabels')
  const pointStyleElement = document.querySelector('#pointStyle')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  const legends = legendsElement ? legendsElement.checked : true
  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false
  const pointStyle = pointStyleElement ? pointStyleElement.value : ''
  
  // Disable/enable elements based on chart type
  if (axesElement) {
    axesElement.disabled = (type === 'pie' || type === 'doughnut')
  }
  if (gridsElement) {
    gridsElement.disabled = (type === 'pie' || type === 'doughnut')
  }
  if (pointStyleElement) {
    pointStyleElement.disabled = (type === 'pie' || type === 'doughnut')
  }
  if (dataLabelsElement) {
    dataLabelsElement.disabled = type === 'scatter'
  }
  
  // Set datasets selection mode
  if (datasetsElement) {
    if (type === 'pie' || type === 'doughnut') {
      datasetsElement.removeAttribute('multiple')
      // Select only the first option if multiple are selected
      const selectedOptions = Array.from(datasetsElement.selectedOptions)
      if (selectedOptions.length > 1) {
        datasetsElement.value = selectedOptions[0].value
      }
    } else {
      datasetsElement.setAttribute('multiple', 'multiple')
    }
  }
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids,
      legends: legends,
      dataLabels: dataLabels,
      pointStyle: pointStyle
    }
  }
  
  const chart = await Chart.create(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```

```index.scss
@use './common/config';
@use './common/Chart';
```
# task-17 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class AreaChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB, PLT } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')\n        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c}; opacity:0.5;\" points=\"${areaPoints}\" />`\n      })\n      .join('')\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g><g class=\"datasets\">${datasetsHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content for the bar group\n    const barGroupIndex = Math.floor((mouseX - PLB.x) / DW)\n    const validBarIndex = Math.max(0, Math.min(barGroupIndex, labels.length - 1))\n    \n    const label = labels[validBarIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[validBarIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    // For bar chart, we need one more grid line\n    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    // For bar chart, labels are placed between grid lines\n    const xLabels = labels\n      .map((label, i) => {\n        const x = PLB.x + DW * i + DW / 2\n        return `<text class=\"label label-${i}\" x=\"${x}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      })\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8 // 80% of available width\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const datasetsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = dataset.data\n          .map((value, valueIndex) => {\n            const barHeight = this.getHeight(value)\n            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex\n            const y = PLB.y - barHeight\n\n            return `<rect class=\"bar bar-${valueIndex}\" x=\"${x}\" y=\"${y}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n          })\n          .join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const dataLabelsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const labelElements = dataset.data.map((value, valueIndex) => {\n          const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex + barWidth / 2\n          const barHeight = this.getHeight(value)\n          const y = PLB.y - barHeight - 1\n          \n          return `<text class=\"dataLabel dataLabel-${valueIndex}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${value}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${datasetIndex}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/PieChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme'\n\nexport class PieChart extends Chart {\n  constructor(config) {\n    super(config)\n    // For pie charts, hide grids and axes by default\n    this.isGridsHidden = true\n    this.isAxesHidden = true\n  }\n\n  drawDatasets() {\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden || !datasets.length) return ''\n\n    // Use the first dataset for pie chart\n    const dataset = datasets[0]\n    const data = dataset.data\n    const total = data.reduce((sum, value) => sum + value, 0)\n    \n    // Calculate center and radius\n    const centerX = this.W / 2\n    const centerY = this.H / 2\n    const radius = Math.min(this.W, this.H) / 2 - Math.max(this.PAD.l, this.PAD.r, this.PAD.t, this.PAD.b) - 5\n\n    let currentAngle = 0\n    const sectorsHtml = data.map((value, index) => {\n      const angle = (value / total) * 2 * Math.PI\n      const startAngle = currentAngle\n      const endAngle = currentAngle + angle\n      \n      const x1 = centerX + radius * Math.cos(startAngle)\n      const y1 = centerY + radius * Math.sin(startAngle)\n      const x2 = centerX + radius * Math.cos(endAngle)\n      const y2 = centerY + radius * Math.sin(endAngle)\n      \n      const largeArcFlag = angle > Math.PI ? 1 : 0\n      \n      const pathData = [\n        `M ${centerX} ${centerY}`,\n        `L ${x1} ${y1}`,\n        `A ${radius} ${radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,\n        'Z'\n      ].join(' ')\n      \n      currentAngle = endAngle\n      \n      const color = col(index)\n      return `<path class=\"sector sector-${index}\" d=\"${pathData}\" fill=\"${color}\" />`\n    }).join('')\n\n    return `<g class=\"datasets\"><g class=\"dataset dataset-0\">${sectorsHtml}</g></g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class StepChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPoints(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPoints(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    data.forEach((v, i) => {\n      const centerX = PLB.x + DW * i\n      const y = this.getY(v)\n      \n      if (i === 0) {\n        // First segment - half width to the left\n        points.push(`${centerX - DW / 2} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else if (i === data.length - 1) {\n        // Last segment - half width to the right\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else {\n        // Middle segments - full width\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      }\n    })\n\n    return points.join(',')\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  // Disable/enable elements based on chart type\n  if (axesElement) {\n    axesElement.disabled = (type === 'pie' || type === 'doughnut')\n  }\n  if (gridsElement) {\n    gridsElement.disabled = (type === 'pie' || type === 'doughnut')\n  }\n  if (pointStyleElement) {\n    pointStyleElement.disabled = (type === 'pie' || type === 'doughnut')\n  }\n  if (dataLabelsElement) {\n    dataLabelsElement.disabled = type === 'scatter'\n  }\n  \n  // Set datasets selection mode\n  if (datasetsElement) {\n    if (type === 'pie' || type === 'doughnut') {\n      datasetsElement.removeAttribute('multiple')\n      // Select only the first option if multiple are selected\n      const selectedOptions = Array.from(datasetsElement.selectedOptions)\n      if (selectedOptions.length > 1) {\n        datasetsElement.value = selectedOptions[0].value\n      }\n    } else {\n      datasetsElement.setAttribute('multiple', 'multiple')\n    }\n  }\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "- In `./common/DoughnutChart.js`, class `DoughnutChart` inherits from `PieChart`, `DoughnutChart`:\n  - cover the central circle area with `#circleMask` from `assets/res.svg`\n- Select the option `Doughnut Chart` of `#type` to create `DoughnutChart` instance\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/DoughnutChart.js
import { PieChart } from './PieChart.js'

export class DoughnutChart extends PieChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const pieDatasets = super.drawDatasets()
    
    if (!pieDatasets || this.isDatasetsHidden) return ''
    
    // Calculate center and inner radius for the hole
    const centerX = this.W / 2
    const centerY = this.H / 2
    const outerRadius = Math.min(this.W, this.H) / 2 - Math.max(this.PAD.l, this.PAD.r, this.PAD.t, this.PAD.b) - 5
    const innerRadius = outerRadius * 0.5 // 50% of outer radius for the hole
    
    // Add the central circle mask
    const centralCircle = `<circle cx="${centerX}" cy="${centerY}" r="${innerRadius}" fill="white" stroke="#ddd" stroke-width="0.2" />`
    
    return `${pieDatasets}${centralCircle}`
  }
}
```
# task-17 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class AreaChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB, PLT } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')\n        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c}; opacity:0.5;\" points=\"${areaPoints}\" />`\n      })\n      .join('')\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g><g class=\"datasets\">${datasetsHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content for the bar group\n    const barGroupIndex = Math.floor((mouseX - PLB.x) / DW)\n    const validBarIndex = Math.max(0, Math.min(barGroupIndex, labels.length - 1))\n    \n    const label = labels[validBarIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[validBarIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    // For bar chart, we need one more grid line\n    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    // For bar chart, labels are placed between grid lines\n    const xLabels = labels\n      .map((label, i) => {\n        const x = PLB.x + DW * i + DW / 2\n        return `<text class=\"label label-${i}\" x=\"${x}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      })\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8 // 80% of available width\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const datasetsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = dataset.data\n          .map((value, valueIndex) => {\n            const barHeight = this.getHeight(value)\n            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex\n            const y = PLB.y - barHeight\n\n            return `<rect class=\"bar bar-${valueIndex}\" x=\"${x}\" y=\"${y}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n          })\n          .join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const datasetsCount = datasets.length\n    const barWidth = DW / datasetsCount * 0.8\n    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)\n\n    const dataLabelsHtml = datasets\n      .map((dataset, datasetIndex) => {\n        const c = col(datasetIndex)\n        const labelElements = dataset.data.map((value, valueIndex) => {\n          const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex + barWidth / 2\n          const barHeight = this.getHeight(value)\n          const y = PLB.y - barHeight - 1\n          \n          return `<text class=\"dataLabel dataLabel-${valueIndex}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${value}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${datasetIndex}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    else PAD.t = 15 // increase top padding for legends\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n\n    this.hiddenDatasets = new Set()\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n    this.attachLegendListeners()\n  }\n\n  attachLegendListeners() {\n    const legends = this.svg.querySelectorAll('.legend')\n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        this.toggleDataset(index)\n      })\n    })\n  }\n\n  toggleDataset(index) {\n    const legend = this.svg.querySelector(`.legend-${index}`)\n    const dataset = this.svg.querySelector(`.dataset-${index}`)\n    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n    const points = this.svg.querySelector(`.points-${index}`)\n\n    if (this.hiddenDatasets.has(index)) {\n      // Show dataset\n      this.hiddenDatasets.delete(index)\n      legend?.classList.remove(this.HIDDEN)\n      dataset?.classList.remove(this.HIDDEN)\n      dataLabels?.classList.remove(this.HIDDEN)\n      points?.classList.remove(this.HIDDEN)\n    } else {\n      // Hide dataset\n      this.hiddenDatasets.add(index)\n      legend?.classList.add(this.HIDDEN)\n      dataset?.classList.add(this.HIDDEN)\n      dataLabels?.classList.add(this.HIDDEN)\n      points?.classList.add(this.HIDDEN)\n    }\n  }\n\n  drawLegends() {\n    if (this.isLegendsHidden) return ''\n\n    const { datasets } = this.config.data\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 10 + i * 20\n        const y = 5\n        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''\n        return `\n          <g class=\"legend legend-${i} ${hiddenClass}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    pointer-events: none;\n\n    .bg {\n      stroke: #ccc;\n      stroke-width: 0.1;\n      fill: rgba(255, 255, 255, 0.9);\n    }\n\n    text {\n      font-size: 1.2px;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/DoughnutChart.js\nimport { PieChart } from './PieChart.js'\n\nexport class DoughnutChart extends PieChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const pieDatasets = super.drawDatasets()\n    \n    if (!pieDatasets || this.isDatasetsHidden) return ''\n    \n    // Calculate center and inner radius for the hole\n    const centerX = this.W / 2\n    const centerY = this.H / 2\n    const outerRadius = Math.min(this.W, this.H) / 2 - Math.max(this.PAD.l, this.PAD.r, this.PAD.t, this.PAD.b) - 5\n    const innerRadius = outerRadius * 0.5 // 50% of outer radius for the hole\n    \n    // Add the central circle mask\n    const centralCircle = `<circle cx=\"${centerX}\" cy=\"${centerY}\" r=\"${innerRadius}\" fill=\"white\" stroke=\"#ddd\" stroke-width=\"0.2\" />`\n    \n    return `${pieDatasets}${centralCircle}`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n    this.tooltipVisible = false\n  }\n\n  draw() {\n    super.draw()\n    \n    // Add tooltips container\n    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltipsElement.setAttribute('class', 'tooltips hidden')\n    this.svg.appendChild(tooltipsElement)\n    \n    // Add event listeners for tooltip functionality\n    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))\n    this.svg.addEventListener('mouseleave', () => this.hideTooltip())\n  }\n\n  handleMouseMove(e) {\n    const rect = this.svg.getBoundingClientRect()\n    const svgPoint = this.svg.createSVGPoint()\n    svgPoint.x = e.clientX\n    svgPoint.y = e.clientY\n    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n    \n    // Check if mouse is over datasets area\n    const { PLB, PLT, PRB } = this\n    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {\n      this.hideTooltip()\n      return\n    }\n    \n    this.showTooltip(svgCoords.x, svgCoords.y)\n  }\n\n  showTooltip(mouseX, mouseY) {\n    const { DW, PLB, config } = this\n    const { labels, datasets } = config.data\n    \n    // Find closest grid-x\n    const gridIndex = Math.round((mouseX - PLB.x) / DW)\n    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))\n    \n    // Update grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach((grid, i) => {\n      if (i === clampedIndex) {\n        grid.classList.add('selected')\n      } else {\n        grid.classList.remove('selected')\n      }\n    })\n    \n    // Show tooltip\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    tooltipsElement.classList.remove('hidden')\n    \n    // Clear existing tooltip content\n    tooltipsElement.innerHTML = ''\n    \n    // Calculate tooltip dimensions\n    const tooltipWidth = 20\n    const tooltipHeight = datasets.length * 3 + 4\n    \n    // Position tooltip near mouse but keep it within bounds\n    let tooltipX = mouseX + 2\n    let tooltipY = mouseY - tooltipHeight / 2\n    \n    // Keep tooltip within chart bounds\n    if (tooltipX + tooltipWidth > this.PRB.x) {\n      tooltipX = mouseX - tooltipWidth - 2\n    }\n    if (tooltipY < this.PLT.y) {\n      tooltipY = this.PLT.y\n    }\n    if (tooltipY + tooltipHeight > this.PLB.y) {\n      tooltipY = this.PLB.y - tooltipHeight\n    }\n    \n    // Add background rect\n    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n    bgRect.setAttribute('class', 'bg')\n    bgRect.setAttribute('x', tooltipX)\n    bgRect.setAttribute('y', tooltipY)\n    bgRect.setAttribute('width', tooltipWidth)\n    bgRect.setAttribute('height', tooltipHeight)\n    tooltipsElement.appendChild(bgRect)\n    \n    // Add tooltip content\n    const label = labels[clampedIndex]\n    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n    labelText.setAttribute('x', tooltipX + 1)\n    labelText.setAttribute('y', tooltipY + 2)\n    labelText.setAttribute('font-size', '1.5')\n    labelText.setAttribute('font-weight', 'bold')\n    labelText.textContent = label\n    tooltipsElement.appendChild(labelText)\n    \n    datasets.forEach((dataset, i) => {\n      const value = dataset.data[clampedIndex]\n      const color = col(i)\n      \n      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      dataText.setAttribute('x', tooltipX + 1)\n      dataText.setAttribute('y', tooltipY + 4 + i * 3)\n      dataText.setAttribute('font-size', '1.2')\n      dataText.setAttribute('fill', color)\n      dataText.textContent = `${dataset.label}: ${value}`\n      tooltipsElement.appendChild(dataText)\n    })\n  }\n\n  hideTooltip() {\n    const tooltipsElement = this.svg.querySelector('.tooltips')\n    if (tooltipsElement) {\n      tooltipsElement.classList.add('hidden')\n    }\n    \n    // Remove grid selection\n    const allGridX = this.svg.querySelectorAll('.grid-x')\n    allGridX.forEach(grid => {\n      grid.classList.remove('selected')\n    })\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { pointStyle } = config.options || {}\n\n    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.8\" fill=\"${c}\" />`\n          } else if (pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.8}\" y=\"${y - 0.8}\" width=\"1.6\" height=\"1.6\" fill=\"${c}\" />`\n          }\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointElements}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n\n    if (!config.options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelElements = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 1\n          \n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelElements}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/PieChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme'\n\nexport class PieChart extends Chart {\n  constructor(config) {\n    super(config)\n    // For pie charts, hide grids and axes by default\n    this.isGridsHidden = true\n    this.isAxesHidden = true\n  }\n\n  drawDatasets() {\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden || !datasets.length) return ''\n\n    // Use the first dataset for pie chart\n    const dataset = datasets[0]\n    const data = dataset.data\n    const total = data.reduce((sum, value) => sum + value, 0)\n    \n    // Calculate center and radius\n    const centerX = this.W / 2\n    const centerY = this.H / 2\n    const radius = Math.min(this.W, this.H) / 2 - Math.max(this.PAD.l, this.PAD.r, this.PAD.t, this.PAD.b) - 5\n\n    let currentAngle = 0\n    const sectorsHtml = data.map((value, index) => {\n      const angle = (value / total) * 2 * Math.PI\n      const startAngle = currentAngle\n      const endAngle = currentAngle + angle\n      \n      const x1 = centerX + radius * Math.cos(startAngle)\n      const y1 = centerY + radius * Math.sin(startAngle)\n      const x2 = centerX + radius * Math.cos(endAngle)\n      const y2 = centerY + radius * Math.sin(endAngle)\n      \n      const largeArcFlag = angle > Math.PI ? 1 : 0\n      \n      const pathData = [\n        `M ${centerX} ${centerY}`,\n        `L ${x1} ${y1}`,\n        `A ${radius} ${radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,\n        'Z'\n      ].join(' ')\n      \n      currentAngle = endAngle\n      \n      const color = col(index)\n      return `<path class=\"sector sector-${index}\" d=\"${pathData}\" fill=\"${color}\" />`\n    }).join('')\n\n    return `<g class=\"datasets\"><g class=\"dataset dataset-0\">${sectorsHtml}</g></g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class SmoothLineChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))\n        \n        if (points.length < 2) {\n          return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points.map(p => `${p.x} ${p.y}`).join(',')}\" />`\n        }\n\n        const pathData = this.createSmoothPath(points)\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c}; fill:none;\" title=\"${d.label}\" d=\"${pathData}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) {\n      return `M ${points[0].x} ${points[0].y}`\n    }\n    \n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1]\n\n      let cp1x, cp1y, cp2x, cp2y\n\n      if (i === 1) {\n        // First curve\n        const tension = 0.3\n        cp1x = prev.x + (curr.x - prev.x) * tension\n        cp1y = prev.y + (curr.y - prev.y) * tension\n        \n        if (next) {\n          cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n          cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n        } else {\n          cp2x = curr.x - (curr.x - prev.x) * tension\n          cp2y = curr.y - (curr.y - prev.y) * tension\n        }\n      } else if (i === points.length - 1) {\n        // Last curve\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (curr.x - prev.x) * tension\n        cp2y = curr.y - (curr.y - prev.y) * tension\n      } else {\n        // Middle curves\n        const tension = 0.3\n        const prevPrev = points[i - 2]\n        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5\n        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5\n        cp2x = curr.x - (next.x - prev.x) * tension * 0.5\n        cp2y = curr.y - (next.y - prev.y) * tension * 0.5\n      }\n\n      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme'\n\nexport class StepChart extends LineChart {\n  constructor(config) {\n    super(config)\n  }\n\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPoints(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPoints(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    data.forEach((v, i) => {\n      const centerX = PLB.x + DW * i\n      const y = this.getY(v)\n      \n      if (i === 0) {\n        // First segment - half width to the left\n        points.push(`${centerX - DW / 2} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else if (i === data.length - 1) {\n        // Last segment - half width to the right\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      } else {\n        // Middle segments - full width\n        points.push(`${centerX} ${this.getY(data[i - 1])}`)\n        points.push(`${centerX} ${y}`)\n        points.push(`${centerX + DW / 2} ${y}`)\n      }\n    })\n\n    return points.join(',')\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  \n  await createChart()\n})\n\nasync function createChart() {\n  const typeElement = document.querySelector('#type')\n  const axesElement = document.querySelector('#axes')\n  const gridsElement = document.querySelector('#grids')\n  const datasetsElement = document.querySelector('#datasets')\n  const legendsElement = document.querySelector('#legends')\n  const dataLabelsElement = document.querySelector('#dataLabels')\n  const pointStyleElement = document.querySelector('#pointStyle')\n  \n  const type = typeElement ? typeElement.value : 'line'\n  const axes = axesElement ? axesElement.checked : true\n  const grids = gridsElement ? gridsElement.checked : true\n  const legends = legendsElement ? legendsElement.checked : true\n  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false\n  const pointStyle = pointStyleElement ? pointStyleElement.value : ''\n  \n  // Disable/enable elements based on chart type\n  if (axesElement) {\n    axesElement.disabled = (type === 'pie' || type === 'doughnut')\n  }\n  if (gridsElement) {\n    gridsElement.disabled = (type === 'pie' || type === 'doughnut')\n  }\n  if (pointStyleElement) {\n    pointStyleElement.disabled = (type === 'pie' || type === 'doughnut')\n  }\n  if (dataLabelsElement) {\n    dataLabelsElement.disabled = type === 'scatter'\n  }\n  \n  // Set datasets selection mode\n  if (datasetsElement) {\n    if (type === 'pie' || type === 'doughnut') {\n      datasetsElement.removeAttribute('multiple')\n      // Select only the first option if multiple are selected\n      const selectedOptions = Array.from(datasetsElement.selectedOptions)\n      if (selectedOptions.length > 1) {\n        datasetsElement.value = selectedOptions[0].value\n      }\n    } else {\n      datasetsElement.setAttribute('multiple', 'multiple')\n    }\n  }\n  \n  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n```"
        },
        {
          "type": "text",
          "text": "- In `./common/DoughnutChart.js`, class `DoughnutChart` inherits from `PieChart`, `DoughnutChart`:\n  - cover the central circle area with `#circleMask` from `assets/res.svg`\n- Select the option `Doughnut Chart` of `#type` to create `DoughnutChart` instance\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/AreaChart.js,common/BarChart.js,common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/DoughnutChart.js,common/LineChart.js,common/PieChart.js,common/ScatterChart.js,common/SmoothLineChart.js,common/StepChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 17\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec test/task-15.spec test/task-16.spec test/task-17.spec \nRunning 86 tests using 6 workers\n  1) [chromium] › test/task-17.spec.js:48:1 › DoughnutChart | central hole ─────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator: locator('.chart .dataset-0 .sector-0')\n    Expected pattern: /url\\(/\n    Received string:  \"\"\n    Timeout: 5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.chart .dataset-0 .sector-0')\n        9 × locator resolved to <path fill=\"#6083E7\" class=\"sector sector-0\" d=\"M 50 35 L 65 35 A 15 15 0 0 1 60.3345037861353 45.8718918084368 Z\"></path>\n          - unexpected value \"null\"\n      55 |       await expect(page.locator('.chart .dataset-0')).toHaveAttribute('mask', /url\\(/)\n      56 |     } catch (error) {\n    > 57 |       await expect(page.locator('.chart .dataset-0 .sector-0')).toHaveAttribute('mask', /url\\(/)\n         |                                                                 ^\n      58 |     }\n      59 |   }\n      60 | })\n        at ./task-17.spec.js:57:65\n    Error Context: test-results/task-17-DoughnutChart-central-hole-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-17.spec.js:48:1 › DoughnutChart | central hole ──────────────────────────\n  85 passed (18.1s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
Looking at the error, I need to modify the `DoughnutChart` to use a mask for the central hole instead of just drawing a circle on top. The test expects a `mask` attribute on the sectors.

```javascript
common/AreaChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class AreaChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB, PLT } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const areasHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j},${this.getY(v)}`).join(' ')
        const areaPoints = `${PLB.x},${PLB.y} ${points} ${PLB.x + DW * (d.data.length - 1)},${PLB.y}`

        return `<polygon class="area area-${i}" style="fill:${c}; opacity:0.5;" points="${areaPoints}" />`
      })
      .join('')

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="areas">${areasHtml}</g><g class="datasets">${datasetsHtml}</g>`
  }
}
```

```javascript
common/BarChart.js
import { Chart } from './Chart.js'
import { col } from './ChartTheme'

export class BarChart extends Chart {
  constructor(config) {
    super(config)
    this.tooltipVisible = false
  }

  draw() {
    super.draw()
    
    // Add tooltips container
    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    tooltipsElement.setAttribute('class', 'tooltips hidden')
    this.svg.appendChild(tooltipsElement)
    
    // Add event listeners for tooltip functionality
    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))
    this.svg.addEventListener('mouseleave', () => this.hideTooltip())
  }

  handleMouseMove(e) {
    const rect = this.svg.getBoundingClientRect()
    const svgPoint = this.svg.createSVGPoint()
    svgPoint.x = e.clientX
    svgPoint.y = e.clientY
    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())
    
    // Check if mouse is over datasets area
    const { PLB, PLT, PRB } = this
    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {
      this.hideTooltip()
      return
    }
    
    this.showTooltip(svgCoords.x, svgCoords.y)
  }

  showTooltip(mouseX, mouseY) {
    const { DW, PLB, config } = this
    const { labels, datasets } = config.data
    
    // Find closest grid-x
    const gridIndex = Math.round((mouseX - PLB.x) / DW)
    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length))
    
    // Update grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach((grid, i) => {
      if (i === clampedIndex) {
        grid.classList.add('selected')
      } else {
        grid.classList.remove('selected')
      }
    })
    
    // Show tooltip
    const tooltipsElement = this.svg.querySelector('.tooltips')
    tooltipsElement.classList.remove('hidden')
    
    // Clear existing tooltip content
    tooltipsElement.innerHTML = ''
    
    // Calculate tooltip dimensions
    const tooltipWidth = 20
    const tooltipHeight = datasets.length * 3 + 4
    
    // Position tooltip near mouse but keep it within bounds
    let tooltipX = mouseX + 2
    let tooltipY = mouseY - tooltipHeight / 2
    
    // Keep tooltip within chart bounds
    if (tooltipX + tooltipWidth > this.PRB.x) {
      tooltipX = mouseX - tooltipWidth - 2
    }
    if (tooltipY < this.PLT.y) {
      tooltipY = this.PLT.y
    }
    if (tooltipY + tooltipHeight > this.PLB.y) {
      tooltipY = this.PLB.y - tooltipHeight
    }
    
    // Add background rect
    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
    bgRect.setAttribute('class', 'bg')
    bgRect.setAttribute('x', tooltipX)
    bgRect.setAttribute('y', tooltipY)
    bgRect.setAttribute('width', tooltipWidth)
    bgRect.setAttribute('height', tooltipHeight)
    tooltipsElement.appendChild(bgRect)
    
    // Add tooltip content for the bar group
    const barGroupIndex = Math.floor((mouseX - PLB.x) / DW)
    const validBarIndex = Math.max(0, Math.min(barGroupIndex, labels.length - 1))
    
    const label = labels[validBarIndex]
    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
    labelText.setAttribute('x', tooltipX + 1)
    labelText.setAttribute('y', tooltipY + 2)
    labelText.setAttribute('font-size', '1.5')
    labelText.setAttribute('font-weight', 'bold')
    labelText.textContent = label
    tooltipsElement.appendChild(labelText)
    
    datasets.forEach((dataset, i) => {
      const value = dataset.data[validBarIndex]
      const color = col(i)
      
      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      dataText.setAttribute('x', tooltipX + 1)
      dataText.setAttribute('y', tooltipY + 4 + i * 3)
      dataText.setAttribute('font-size', '1.2')
      dataText.setAttribute('fill', color)
      dataText.textContent = `${dataset.label}: ${value}`
      tooltipsElement.appendChild(dataText)
    })
  }

  hideTooltip() {
    const tooltipsElement = this.svg.querySelector('.tooltips')
    if (tooltipsElement) {
      tooltipsElement.classList.add('hidden')
    }
    
    // Remove grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach(grid => {
      grid.classList.remove('selected')
    })
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    // For bar chart, we need one more grid line
    const gridXs = Array.from({ length: GRID_X + 2 }, (_, i) => {
      const x = PLB.x + DW * i
      return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
    }).join('')

    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {
      const y = PLB.y - DH * i
      return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
    }).join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    // For bar chart, labels are placed between grid lines
    const xLabels = labels
      .map((label, i) => {
        const x = PLB.x + DW * i + DW / 2
        return `<text class="label label-${i}" x="${x}" y="${H - PAD.b / 2}" text-anchor="middle">${label}</text>`
      })
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawDatasets() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (this.isDatasetsHidden) return ''

    const datasetsCount = datasets.length
    const barWidth = DW / datasetsCount * 0.8 // 80% of available width
    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)

    const datasetsHtml = datasets
      .map((dataset, datasetIndex) => {
        const c = col(datasetIndex)
        const barsHtml = dataset.data
          .map((value, valueIndex) => {
            const barHeight = this.getHeight(value)
            const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex
            const y = PLB.y - barHeight

            return `<rect class="bar bar-${valueIndex}" x="${x}" y="${y}" width="${barWidth}" height="${barHeight}" fill="${c}" />`
          })
          .join('')

        return `<g class="dataset dataset-${datasetIndex}">${barsHtml}</g>`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const datasetsCount = datasets.length
    const barWidth = DW / datasetsCount * 0.8
    const barSpacing = DW / datasetsCount * 0.2 / (datasetsCount + 1)

    const dataLabelsHtml = datasets
      .map((dataset, datasetIndex) => {
        const c = col(datasetIndex)
        const labelElements = dataset.data.map((value, valueIndex) => {
          const x = PLB.x + DW * valueIndex + barSpacing + (barSpacing + barWidth) * datasetIndex + barWidth / 2
          const barHeight = this.getHeight(value)
          const y = PLB.y - barHeight - 1
          
          return `<text class="dataLabel dataLabel-${valueIndex}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${value}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${datasetIndex}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }
}
```

```javascript
common/Chart.js
import { col, getColor } from './ChartTheme'
import { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'

export class Chart {
  /** @type {SVGElement} */
  svg
  /** @type {ChartConfig} */
  config

  /**
   * @param {ChartConfig} config
   */
  constructor(config) {
    this.config = config

    const svg = document.createElementNS(SVG_NS, 'svg')
    svg.setAttribute('id', config.id)
    svg.setAttribute('class', `chart ${config.type}`)
    svg.setAttribute('viewBox', '0 0 100 70')
    // svg.setAttribute('data-config', JSON.stringify({ ...config }))
    this.svg = svg

    const {
      data: { labels, datasets },
      options,
    } = config
    const values = getMinMaxValue(datasets)
    this.isDatasetsHidden = options?.datasets === false
    this.isLegendsHidden = options?.legends === false
    this.isGridsHidden = options?.grids === false
    this.isAxesHidden = options?.axes === false
    this.isDataLabelsHidden = options?.dataLabels === false

    // utils
    const LEN = (this.LEN = labels.length)
    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)
    const W = (this.W = 100)
    const H = (this.H = 70)
    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })
    if (this.isLegendsHidden) PAD.t = 2
    else PAD.t = 15 // increase top padding for legends
    if (this.isAxesHidden) {
      PAD.l = 2
      PAD.b = 2
    }
    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count
    this.GRID_Y = 5 // vertical grid rects count
    this.MAX_V = values.max
    this.MIN_V = values.min
    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top
    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top
    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom
    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom
    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height
    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width
    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN

    this.HIDDEN = 'hidden'
    this.SELECTED = 'selected'

    this.hiddenDatasets = new Set()
  }

  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawDefs()}
      ${this.drawLegends()} 
      ${this.drawXAxes()} 
      ${this.drawYAxes()} 
      ${this.drawGrids()} 
      ${this.drawDatasets()}
      ${this.drawPoints()}
      ${this.drawDataLabels()}
    `

    this.onAfterDraw()
  }

  onBeforeDraw() {}

  onAfterDraw() {
    // this.debug()
    this.attachLegendListeners()
  }

  attachLegendListeners() {
    const legends = this.svg.querySelectorAll('.legend')
    legends.forEach((legend, index) => {
      legend.addEventListener('click', () => {
        this.toggleDataset(index)
      })
    })
  }

  toggleDataset(index) {
    const legend = this.svg.querySelector(`.legend-${index}`)
    const dataset = this.svg.querySelector(`.dataset-${index}`)
    const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)
    const points = this.svg.querySelector(`.points-${index}`)

    if (this.hiddenDatasets.has(index)) {
      // Show dataset
      this.hiddenDatasets.delete(index)
      legend?.classList.remove(this.HIDDEN)
      dataset?.classList.remove(this.HIDDEN)
      dataLabels?.classList.remove(this.HIDDEN)
      points?.classList.remove(this.HIDDEN)
    } else {
      // Hide dataset
      this.hiddenDatasets.add(index)
      legend?.classList.add(this.HIDDEN)
      dataset?.classList.add(this.HIDDEN)
      dataLabels?.classList.add(this.HIDDEN)
      points?.classList.add(this.HIDDEN)
    }
  }

  drawDefs() {
    return ''
  }

  drawLegends() {
    if (this.isLegendsHidden) return ''

    const { datasets } = this.config.data
    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 10 + i * 20
        const y = 5
        const hiddenClass = this.hiddenDatasets.has(i) ? this.HIDDEN : ''
        return `
          <g class="legend legend-${i} ${hiddenClass}">
            <circle cx="${x}" cy="${y}" fill="${c}" />
            <text x="${x + 2}" y="${y + 1}">${dataset.label}</text>
          </g>
        `
      })
      .join('')

    return `<g class="legends">${legendsHtml}</g>`
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = getIndexArray(GRID_X + 1)
      .map((i) => {
        const x = PLB.x + DW * i
        return `<polyline class="grid grid-x grid-x-${i}" points="${x} ${PLB.y}, ${x} ${PLT.y}" />`
      })
      .join('')

    const gridYs = getIndexArray(GRID_Y + 1)
      .map((i) => {
        const y = PLB.y - DH * i
        return `<polyline class="grid grid-y grid-y-${i}" points="${PLB.x} ${y}, ${PRB.x} ${y}" />`
      })
      .join('')

    return `<g class="grids">${gridXs} ${gridYs}</g>`
  }

  drawXAxes() {
    const { LEN, H, DW, PAD, PLB, PRB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const xLabels = labels
      .map(
        (label, i) =>
          `<text class="label label-${i}" x="${PLB.x + DW * i}" y="${H - PAD.b / 2}" text-anchor="${
            i === LEN - 1 ? 'end' : 'middle'
          }">${label}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-x">
  <polyline class="axis axis-x" points="${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}" ${arrow} />
  ${xLabels}
</g>`
  }

  drawYAxes() {
    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this
    const { labels } = config.data

    if (this.isAxesHidden) return ''

    const DV = (MAX_V - MIN_V) / GRID_Y
    const yLabels = getIndexArray(GRID_Y + 1)
      .map(
        (i) =>
          `<text class="label label-${i}" x="${PLB.x - 1}" y="${
            PLB.y - DH * i + (i === 0 ? 0 : 1)
          }" text-anchor="end">${MIN_V + DV * i}</text>`
      )
      .join('')

    const arrow = config.options?.axesArrows ? `marker-end="url(assets/res.svg#arrow)"` : ''
    return `
<g class="axes axes-y">
  <polyline class="axis axis-y" points="${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}" ${arrow} />
  ${yLabels}
</g>`
  }

  drawDatasets() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawPoints() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  drawDataLabels() {
    return ''
    // throw new Error('NOT IMPLEMENTED!')
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    return -1
  }

  /**
   * @param {number} v
   */
  getY(v) {
    const { PLB } = this
    return PLB.y - this.getHeight(v)
  }

  /**
   * @param {number} v
   */
  getHeight(v) {
    const { H, MAX_V, MIN_V, PAD } = this
    const H1 = H - PAD.t - PAD.b
    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1
  }

  /**
   * @param {ChartConfig} config
   * @returns {Promise<Chart>}
   */
  static async create(config) {
    const { type } = config
    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`
    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]
    return new ChartClass(config)
  }
}
```

```scss
common/Chart.scss
@use './config';

.chart {
  display: block;
  width: 100%;
  height: 100%;

  &:nth-child(4n + 2),
  &:nth-child(4n + 3) {
    background-color: #f6f6f6;
  }

  .hidden {
    display: none;
  }

  .debug {
    fill: #ccc;
    text-anchor: end;
  }

  polyline,
  line {
    stroke: black;
    stroke-width: 0.2;
    fill: none;
    stroke-linecap: round;
    stroke-linejoin: round;
  }

  text {
    font-size: 2px;
  }

  .legends {
    .legend {
      cursor: pointer;

      &:hover {
        opacity: 0.6;
      }

      &.hidden {
        display: block;
        opacity: 0.3;
      }

      circle {
        r: 1;
      }

      text {
        text-anchor: start;
      }
    }
  }

  .grids {
    .grid {
      stroke: #ddd;
      stroke-width: 0.1;
    }

    .grid-x {
      &.selected {
        stroke: #aaa;
        stroke-width: 0.2;
        stroke-dasharray: 0.5 0.5;
      }
    }
  }

  .axes {
    .axis {
      stroke: #ddd;
      stroke-width: 0.4;
    }
  }

  .datasets {
    .dataset {
      stroke-width: 0.4;
      fill: none;
    }
  }

  // .points {
  // }

  .dataLabels {
    text.dataLabel {
      text-anchor: middle;
      stroke-width: 0.1;
    }
  }

  .tooltips {
    pointer-events: none;

    .bg {
      stroke: #ccc;
      stroke-width: 0.1;
      fill: rgba(255, 255, 255, 0.9);
    }

    text {
      font-size: 1.2px;
    }
  }
}
```

```javascript
common/ChartTheme.js
const theme = 'default'

export const themes = {
  default: {
    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],
  },
  dark: {
    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],
  },
}

export function getColor(index) {
  const colors = themes[theme].colors
  return colors[index % colors.length]
}

export const col = getColor
```

```javascript
common/DoughnutChart.js
import { PieChart } from './PieChart.js'

export class DoughnutChart extends PieChart {
  constructor(config) {
    super(config)
  }

  drawDefs() {
    // Calculate center and inner radius for the hole
    const centerX = this.W / 2
    const centerY = this.H / 2
    const outerRadius = Math.min(this.W, this.H) / 2 - Math.max(this.PAD.l, this.PAD.r, this.PAD.t, this.PAD.b) - 5
    const innerRadius = outerRadius * 0.5 // 50% of outer radius for the hole
    
    return `
      <defs>
        <mask id="circleMask">
          <rect width="100%" height="100%" fill="white" />
          <circle cx="${centerX}" cy="${centerY}" r="${innerRadius}" fill="black" />
        </mask>
      </defs>
    `
  }

  drawDatasets() {
    const { datasets } = this.config.data

    if (this.isDatasetsHidden || !datasets.length) return ''

    // Use the first dataset for pie chart
    const dataset = datasets[0]
    const data = dataset.data
    const total = data.reduce((sum, value) => sum + value, 0)
    
    // Calculate center and radius
    const centerX = this.W / 2
    const centerY = this.H / 2
    const radius = Math.min(this.W, this.H) / 2 - Math.max(this.PAD.l, this.PAD.r, this.PAD.t, this.PAD.b) - 5

    let currentAngle = 0
    const sectorsHtml = data.map((value, index) => {
      const angle = (value / total) * 2 * Math.PI
      const startAngle = currentAngle
      const endAngle = currentAngle + angle
      
      const x1 = centerX + radius * Math.cos(startAngle)
      const y1 = centerY + radius * Math.sin(startAngle)
      const x2 = centerX + radius * Math.cos(endAngle)
      const y2 = centerY + radius * Math.sin(endAngle)
      
      const largeArcFlag = angle > Math.PI ? 1 : 0
      
      const pathData = [
        `M ${centerX} ${centerY}`,
        `L ${x1} ${y1}`,
        `A ${radius} ${radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,
        'Z'
      ].join(' ')
      
      currentAngle = endAngle
      
      const color = col(index)
      return `<path class="sector sector-${index}" d="${pathData}" fill="${color}" mask="url(#circleMask)" />`
    }).join('')

    return `<g class="datasets"><g class="dataset dataset-0">${sectorsHtml}</g></g>`
  }
}
```

```javascript
common/LineChart.js
import { Chart } from './Chart'
import { col } from './ChartTheme'
import { Point } from './util'

export class LineChart extends Chart {
  constructor(config) {
    super(config)
    this.tooltipVisible = false
  }

  draw() {
    super.draw()
    
    // Add tooltips container
    const tooltipsElement = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    tooltipsElement.setAttribute('class', 'tooltips hidden')
    this.svg.appendChild(tooltipsElement)
    
    // Add event listeners for tooltip functionality
    this.svg.addEventListener('mousemove', (e) => this.handleMouseMove(e))
    this.svg.addEventListener('mouseleave', () => this.hideTooltip())
  }

  handleMouseMove(e) {
    const rect = this.svg.getBoundingClientRect()
    const svgPoint = this.svg.createSVGPoint()
    svgPoint.x = e.clientX
    svgPoint.y = e.clientY
    const svgCoords = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())
    
    // Check if mouse is over datasets area
    const { PLB, PLT, PRB } = this
    if (svgCoords.x < PLB.x || svgCoords.x > PRB.x || svgCoords.y < PLT.y || svgCoords.y > PLB.y) {
      this.hideTooltip()
      return
    }
    
    this.showTooltip(svgCoords.x, svgCoords.y)
  }

  showTooltip(mouseX, mouseY) {
    const { DW, PLB, config } = this
    const { labels, datasets } = config.data
    
    // Find closest grid-x
    const gridIndex = Math.round((mouseX - PLB.x) / DW)
    const clampedIndex = Math.max(0, Math.min(gridIndex, labels.length - 1))
    
    // Update grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach((grid, i) => {
      if (i === clampedIndex) {
        grid.classList.add('selected')
      } else {
        grid.classList.remove('selected')
      }
    })
    
    // Show tooltip
    const tooltipsElement = this.svg.querySelector('.tooltips')
    tooltipsElement.classList.remove('hidden')
    
    // Clear existing tooltip content
    tooltipsElement.innerHTML = ''
    
    // Calculate tooltip dimensions
    const tooltipWidth = 20
    const tooltipHeight = datasets.length * 3 + 4
    
    // Position tooltip near mouse but keep it within bounds
    let tooltipX = mouseX + 2
    let tooltipY = mouseY - tooltipHeight / 2
    
    // Keep tooltip within chart bounds
    if (tooltipX + tooltipWidth > this.PRB.x) {
      tooltipX = mouseX - tooltipWidth - 2
    }
    if (tooltipY < this.PLT.y) {
      tooltipY = this.PLT.y
    }
    if (tooltipY + tooltipHeight > this.PLB.y) {
      tooltipY = this.PLB.y - tooltipHeight
    }
    
    // Add background rect
    const bgRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
    bgRect.setAttribute('class', 'bg')
    bgRect.setAttribute('x', tooltipX)
    bgRect.setAttribute('y', tooltipY)
    bgRect.setAttribute('width', tooltipWidth)
    bgRect.setAttribute('height', tooltipHeight)
    tooltipsElement.appendChild(bgRect)
    
    // Add tooltip content
    const label = labels[clampedIndex]
    const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
    labelText.setAttribute('x', tooltipX + 1)
    labelText.setAttribute('y', tooltipY + 2)
    labelText.setAttribute('font-size', '1.5')
    labelText.setAttribute('font-weight', 'bold')
    labelText.textContent = label
    tooltipsElement.appendChild(labelText)
    
    datasets.forEach((dataset, i) => {
      const value = dataset.data[clampedIndex]
      const color = col(i)
      
      const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      dataText.setAttribute('x', tooltipX + 1)
      dataText.setAttribute('y', tooltipY + 4 + i * 3)
      dataText.setAttribute('font-size', '1.2')
      dataText.setAttribute('fill', color)
      dataText.textContent = `${dataset.label}: ${value}`
      tooltipsElement.appendChild(dataText)
    })
  }

  hideTooltip() {
    const tooltipsElement = this.svg.querySelector('.tooltips')
    if (tooltipsElement) {
      tooltipsElement.classList.add('hidden')
    }
    
    // Remove grid selection
    const allGridX = this.svg.querySelectorAll('.grid-x')
    allGridX.forEach(grid => {
      grid.classList.remove('selected')
    })
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { pointStyle } = config.options || {}

    if (!pointStyle || (pointStyle !== 'circle' && pointStyle !== 'rect')) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.8" fill="${c}" />`
          } else if (pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.8}" y="${y - 0.8}" width="1.6" height="1.6" fill="${c}" />`
          }
        }).join('')

        return `<g class="points points-${i}">${pointElements}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data

    if (!config.options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelElements = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 1
          
          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelElements}</g>`
      })
      .join('')

    return dataLabelsHtml
  }

  /**
   * @param {Point} point
   * @returns {number}
   */
  getDataIndex(point) {
    const { DW, PLB } = this
    const { x, y } = point
    if (x < PLB.x || y < this.PLT.y) return -1

    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))
    const index = Math.floor((indexForHalfDW + 1) / 2)
    // console.log({ x, DW, index })
    return index
  }
}
```

```javascript
common/PieChart.js
import { Chart } from './Chart.js'
import { col } from './ChartTheme'

export class PieChart extends Chart {
  constructor(config) {
    super(config)
    // For pie charts, hide grids and axes by default
    this.isGridsHidden = true
    this.isAxesHidden = true
  }

  drawDatasets() {
    const { datasets } = this.config.data

    if (this.isDatasetsHidden || !datasets.length) return ''

    // Use the first dataset for pie chart
    const dataset = datasets[0]
    const data = dataset.data
    const total = data.reduce((sum, value) => sum + value, 0)
    
    // Calculate center and radius
    const centerX = this.W / 2
    const centerY = this.H / 2
    const radius = Math.min(this.W, this.H) / 2 - Math.max(this.PAD.l, this.PAD.r, this.PAD.t, this.PAD.b) - 5

    let currentAngle = 0
    const sectorsHtml = data.map((value, index) => {
      const angle = (value / total) * 2 * Math.PI
      const startAngle = currentAngle
      const endAngle = currentAngle + angle
      
      const x1 = centerX + radius * Math.cos(startAngle)
      const y1 = centerY + radius * Math.sin(startAngle)
      const x2 = centerX + radius * Math.cos(endAngle)
      const y2 = centerY + radius * Math.sin(endAngle)
      
      const largeArcFlag = angle > Math.PI ? 1 : 0
      
      const pathData = [
        `M ${centerX} ${centerY}`,
        `L ${x1} ${y1}`,
        `A ${radius} ${radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,
        'Z'
      ].join(' ')
      
      currentAngle = endAngle
      
      const color = col(index)
      return `<path class="sector sector-${index}" d="${pathData}" fill="${color}" />`
    }).join('')

    return `<g class="datasets"><g class="dataset dataset-0">${sectorsHtml}</g></g>`
  }
}
```

```javascript
common/ScatterChart.js
import { LineChart } from './LineChart.js'

export class ScatterChart extends LineChart {
  constructor(config) {
    // Set default options for scatter chart
    config.options = {
      ...config.options,
      pointStyle: config.options?.pointStyle || 'circle',
      dataLabels: true
    }
    super(config)
  }

  drawDatasets() {
    // Hide all dataset lines for scatter chart
    return ''
  }
}
```

```javascript
common/SmoothLineChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class SmoothLineChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => ({ x: PLB.x + DW * j, y: this.getY(v) }))
        
        if (points.length < 2) {
          return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points.map(p => `${p.x} ${p.y}`).join(',')}" />`
        }

        const pathData = this.createSmoothPath(points)
        return `<path class="dataset dataset-${i}" style="stroke:${c}; fill:none;" title="${d.label}" d="${pathData}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createSmoothPath(points) {
    if (points.length < 2) {
      return `M ${points[0].x} ${points[0].y}`
    }
    
    if (points.length === 2) {
      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`
    }

    let path = `M ${points[0].x} ${points[0].y}`

    for (let i = 1; i < points.length; i++) {
      const prev = points[i - 1]
      const curr = points[i]
      const next = points[i + 1]

      let cp1x, cp1y, cp2x, cp2y

      if (i === 1) {
        // First curve
        const tension = 0.3
        cp1x = prev.x + (curr.x - prev.x) * tension
        cp1y = prev.y + (curr.y - prev.y) * tension
        
        if (next) {
          cp2x = curr.x - (next.x - prev.x) * tension * 0.5
          cp2y = curr.y - (next.y - prev.y) * tension * 0.5
        } else {
          cp2x = curr.x - (curr.x - prev.x) * tension
          cp2y = curr.y - (curr.y - prev.y) * tension
        }
      } else if (i === points.length - 1) {
        // Last curve
        const tension = 0.3
        const prevPrev = points[i - 2]
        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5
        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5
        cp2x = curr.x - (curr.x - prev.x) * tension
        cp2y = curr.y - (curr.y - prev.y) * tension
      } else {
        // Middle curves
        const tension = 0.3
        const prevPrev = points[i - 2]
        cp1x = prev.x + (curr.x - prevPrev.x) * tension * 0.5
        cp1y = prev.y + (curr.y - prevPrev.y) * tension * 0.5
        cp2x = curr.x - (next.x - prev.x) * tension * 0.5
        cp2y = curr.y - (next.y - prev.y) * tension * 0.5
      }

      path += ` C ${cp1x} ${cp1y}, ${cp2x} ${cp2y}, ${curr.x} ${curr.y}`
    }

    return path
  }
}
```

```javascript
common/StepChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme'

export class StepChart extends LineChart {
  constructor(config) {
    super(config)
  }

  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = this.createStepPoints(d.data)

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createStepPoints(data) {
    const { DW, PLB } = this
    const points = []

    data.forEach((v, i) => {
      const centerX = PLB.x + DW * i
      const y = this.getY(v)
      
      if (i === 0) {
        // First segment - half width to the left
        points.push(`${centerX - DW / 2} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      } else if (i === data.length - 1) {
        // Last segment - half width to the right
        points.push(`${centerX} ${this.getY(data[i - 1])}`)
        points.push(`${centerX} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      } else {
        // Middle segments - full width
        points.push(`${centerX} ${this.getY(data[i - 1])}`)
        points.push(`${centerX} ${y}`)
        points.push(`${centerX + DW / 2} ${y}`)
      }
    })

    return points.join(',')
  }
}
```

```scss
common/config.scss
$color: #333;
$bgColor: #f5f5f5;
$primary: #4a90e2;
$border-radius: 4px;
$padding: 20px;

body {
  margin: 0;
  color: $color;
  background-color: $bgColor;
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
}

.root {
  display: flex;
  padding: $padding;
  gap: 30px;

  #configs {
    flex:1;
    display: flex;
    flex-direction: column;
    gap: 20px;
    padding: 24px;
    background: white;
    border-radius: $border-radius;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);

    label {
      display: flex;
      flex-direction: column;
      gap: 8px;
      font-weight: 500;

      &:has(input[type='checkbox']) {
        flex-direction: row;
        align-items: center;
        gap: 8px;
      }
    }

    select,
    input[type='checkbox'] {
      padding: 8px;
      border: 1px solid #ddd;
      border-radius: $border-radius;
      width: 100%;

      &:focus {
        outline: none;
        border-color: $primary;
      }

      &[multiple] {
        height: 70px;
      }
    }

    input[type='checkbox'] {
      width: auto;
      margin: 0;
      cursor: pointer;
    }
  }

  #chart {
    width: 70vw;
    height: 49vw;
    background: white;
    border-radius: $border-radius;
    // padding: $padding;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  }
}
```

```javascript
common/util.js
/**
 * @param {string} selector
 * @returns {any}
 */
export function $(selector) {
  return document.querySelector(selector)
}

/**
 * @param {string} selector
 * @returns {any[]}
 */
export function $All(selector) {
  return [...document.querySelectorAll(selector)]
}

export const SVG_NS = 'http://www.w3.org/2000/svg'

export class ChartConfig {
  /** @type {string} */
  id
  /** @type {string} */
  type
  /** @type {ChartData} */
  data
  /** @type {ChartOptions=} */
  options
}

export class ChartData {
  /** @type {string[]} */
  labels
  /** @type {ChartDataset[]} */
  datasets = []
}

export class ChartDataset {
  /** @type {string} */
  label
  /** @type {number[]} */
  data
  /** @type {boolean} */
  hidden
}

export class ChartOptions {
  /** @type {boolean} */
  legends
  /** @type {boolean} */
  grids
  /** @type {boolean} */
  axes
  /** @type {boolean} */
  datasets
  /** @type {boolean} */
  lineSmooth
  /** @type {string} */
  pointStyle
  /** @type {boolean} */
  dataLabels
  /** @type {boolean} */
  tooltips
  /** @type {boolean} */
  axesArrows
  /** @type {number} */
  gridXCount
}

export class Point {
  /** @type {number} */
  x
  /** @type {number} */
  y

  /**
   * @param {Point} point
   * @param {Rect} rect
   */
  static isInRect(point, rect) {
    return (
      point.x >= rect.x &&
      point.x <= rect.x + rect.width &&
      point.y >= rect.y &&
      point.y <= rect.y + rect.height
    )
  }
}

export class Rect {
  /** @type {number} */
  x
  /** @type {number} */
  y
  /** @type {number} */
  width
  /** @type {number} */
  height
}

export function getIndexArray(length) {
  const arr = []
  for (let i = 0; i < length; i++) {
    arr.push(i)
  }
  return arr
  // return new Array(length).fill(0)
}

export const { min, max, abs } = Math

/**
 *
 * @param {ChartDataset[]} datasets
 */
export function getMinMaxValue(datasets) {
  return {
    min: min(...datasets.map((d) => min(...d.data))),
    max: max(...datasets.map((d) => max(...d.data))),
  }
}

export const DENSITY = document.body.clientWidth / 2 / 100
export const RAD = Math.PI / 180
```

```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Chart</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <div id="configs">
        <label
          >Chart Type:<br />
          <select id="type">
            <option value="line">Line Chart</option>
            <option value="smoothLine">SmoothLine Chart</option>
            <option value="scatter">Scatter Chart</option>
            <option value="step">Step Chart</option>
            <option value="area">Area Chart</option>
            <option value="bar">Bar Chart</option>
            <option value="pie">Pie Chart</option>
            <option value="doughnut">Doughnut Chart</option>
          </select>
        </label>

        <label><input type="checkbox" id="axes" checked /> Axes</label>
        <label><input type="checkbox" id="grids" checked /> Grids</label>
        <label><input type="checkbox" id="legends" checked /> Legends</label>
        <label><input type="checkbox" id="dataLabels" /> DataLabels</label>

        <label
          >Select PointStyle<br />
          <select id="pointStyle">
            <option value=""></option>
            <option value="circle">circle</option>
            <option value="rect">rect</option>
          </select>
        </label>

        <label
          >Y Value(s):<br />
          <select id="datasets" multiple>
            <option value="Pass@2" selected>Pass@2</option>
            <option value="Pass@1" selected>Pass@1</option>
            <option value="Error@1" selected>Error@1</option>
          </select>
        </label>
      </div>
      <div id="chart"></div>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```

```javascript
index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', createChart)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  
  await createChart()
})

async function createChart() {
  const typeElement = document.querySelector('#type')
  const axesElement = document.querySelector('#axes')
  const gridsElement = document.querySelector('#grids')
  const datasetsElement = document.querySelector('#datasets')
  const legendsElement = document.querySelector('#legends')
  const dataLabelsElement = document.querySelector('#dataLabels')
  const pointStyleElement = document.querySelector('#pointStyle')
  
  const type = typeElement ? typeElement.value : 'line'
  const axes = axesElement ? axesElement.checked : true
  const grids = gridsElement ? gridsElement.checked : true
  const legends = legendsElement ? legendsElement.checked : true
  const dataLabels = dataLabelsElement ? dataLabelsElement.checked : false
  const pointStyle = pointStyleElement ? pointStyleElement.value : ''
  
  // Disable/enable elements based on chart type
  if (axesElement) {
    axesElement.disabled = (type === 'pie' || type === 'doughnut')
  }
  if (gridsElement) {
    gridsElement.disabled = (type === 'pie' || type === 'doughnut')
  }
  if (pointStyleElement) {
    pointStyleElement.disabled = (type === 'pie' || type === 'doughnut')
  }
  if (dataLabelsElement) {
    dataLabelsElement.disabled = type === 'scatter'
  }
  
  // Set datasets selection mode
  if (datasetsElement) {
    if (type === 'pie' || type === 'doughnut') {
      datasetsElement.removeAttribute('multiple')
      // Select only the first option if multiple are selected
      const selectedOptions = Array.from(datasetsElement.selectedOptions)
      if (selectedOptions.length > 1) {
        datasetsElement.value = selectedOptions[0].value
      }
    } else {
      datasetsElement.setAttribute('multiple', 'multiple')
    }
  }
  
  const selectedDatasets = datasetsElement ? Array.from(datasetsElement.selectedOptions).map(option => option.value) : []
  
  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets
    },
    options: {
      axes: axes,
      grids: grids,
      legends: legends,
      dataLabels: dataLabels,
      pointStyle: pointStyle
    }
  }
  
  const chart = await Chart.create(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
}
```

```scss
index.scss
@use './common/config';
@use './common/Chart';
```
