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
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: data,
    options: {
      axes: axes
    }
  }
  
  const chart = await Chart.create(config)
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: data,\n    options: {\n      axes: axes\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  
  const config = {
    type: type,
    id: `${type}Chart`,
    data: data,
    options: {
      axes: axes,
      grids: grids
    }
  }
  
  const chart = await Chart.create(config)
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: data,\n    options: {\n      axes: axes,\n      grids: grids\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
  
  const chart = await Chart.create(config)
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
```javascript
index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', createChart)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  const legends = document.querySelector('#legends').checked
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
  
  const chart = await Chart.create(config)
  chart.draw()
  
  const chartContainer = document.querySelector('#chart')
  chartContainer.innerHTML = ''
  chartContainer.appendChild(chart.svg)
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

    // utils
    const LEN = (this.LEN = labels.length)
    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)
    const W = (this.W = 100)
    const H = (this.H = 70)
    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })
    if (this.isLegendsHidden) PAD.t = 2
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
    const { config } = this
    const { datasets } = config.data

    if (this.isLegendsHidden) return ''

    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 2 + i * 20
        const y = 4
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', createChart)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  const legends = document.querySelector('#legends').checked
  const dataLabels = document.querySelector('#dataLabels').checked
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
      dataLabels: dataLabels
    }
  }
  
  const chart = await Chart.create(config)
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
    const { options } = config

    if (this.isDatasetsHidden || !options?.pointStyle) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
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
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/LineChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 5\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 34 tests using 6 workers\n  1) [chromium] › test/task-5.spec.js:37:1 › LineChart | dataLabels ────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.chart .dataLabels')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.chart .dataLabels')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      38 |\n      39 | test('LineChart | dataLabels', async ({ page }) => {\n    > 40 |   await expect(page.locator('.chart .dataLabels')).toHaveCount(3)\n         |                                                    ^\n      41 |   await expect(page.locator('.chart .dataLabels-0 .dataLabel')).toHaveCount(5)\n      42 |   await expect(page.locator('.chart .dataLabels-0 .dataLabel-0')).toBeVisible()\n      43 |   await expect(page.locator('.chart .dataLabels-0 .dataLabel-4')).toBeVisible()\n        at ./task-5.spec.js:40:52\n    Error Context: test-results/task-5-LineChart-dataLabels-chromium/error-context.md\n  2) [chromium] › test/task-5.spec.js:31:1 › LineChart | check #dataLabels ─────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.chart .dataLabels')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.chart .dataLabels')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      34 | test('LineChart | check #dataLabels', async ({ page }) => {\n      35 |   await page.locator('#dataLabels').check()\n    > 36 |   await expect(page.locator('.chart .dataLabels')).toHaveCount(3)\n         |                                                    ^\n      37 | })\n      38 |\n      39 | test('LineChart | dataLabels', async ({ page }) => {\n        at ./task-5.spec.js:36:52\n    Error Context: test-results/task-5-LineChart-check-dataLabels-chromium/error-context.md\n  3) [chromium] › test/task-5.spec.js:46:1 › LineChart | dataLabels color ──────────────────────────\n    Error: expect(locator).toHaveCSS(expected) failed\n    Locator: locator('.chart .dataLabels-0 .dataLabel-0')\n    Expected: \"rgb(96, 131, 231)\"\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toHaveCSS\" with timeout 5000ms\n      - waiting for locator('.chart .dataLabels-0 .dataLabel-0')\n      53 |     for await (const [j, item] of Object.entries(dataset.data)) {\n      54 |       const dataLabel = page.locator(`.chart .dataLabels-${i} .dataLabel-${j}`)\n    > 55 |       await expect(dataLabel).toHaveCSS('fill', lineStyle.stroke)\n         |                               ^\n      56 |     }\n      57 |   }\n      58 | })\n        at ./task-5.spec.js:55:31\n    Error Context: test-results/task-5-LineChart-dataLabels-color-chromium/error-context.md\n  4) [chromium] › test/task-5.spec.js:59:1 › LineChart | dataLabels layout ─────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.evaluate: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.chart .dataLabels-0')\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at ./task-5.spec.js:62:34\n    Error Context: test-results/task-5-LineChart-dataLabels-layout-chromium/error-context.md\n  4 failed\n    [chromium] › test/task-5.spec.js:31:1 › LineChart | check #dataLabels ──────────────────────────\n    [chromium] › test/task-5.spec.js:37:1 › LineChart | dataLabels ─────────────────────────────────\n    [chromium] › test/task-5.spec.js:46:1 › LineChart | dataLabels color ───────────────────────────\n    [chromium] › test/task-5.spec.js:59:1 › LineChart | dataLabels layout ──────────────────────────\n  30 passed (33.2s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
Looking at the test failures, I need to implement data labels functionality in the LineChart. The tests are expecting `.dataLabels` elements with specific structure. Let me implement the missing functionality:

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
    const { config } = this
    const { datasets } = config.data

    if (this.isLegendsHidden) return ''

    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 2 + i * 20
        const y = 4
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
    const { options } = config

    if (this.isDatasetsHidden || !options?.pointStyle) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 2 // Position slightly above the point

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelsItems}</g>`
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
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  const legends = document.querySelector('#legends').checked
  const dataLabels = document.querySelector('#dataLabels').checked
  const pointStyle = document.querySelector('#pointStyle').value
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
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
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
```javascript
index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', createChart)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  const legends = document.querySelector('#legends').checked
  const dataLabels = document.querySelector('#dataLabels').checked
  const pointStyle = document.querySelector('#pointStyle').value
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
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
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
    const { options } = config

    if (this.isDatasetsHidden || !options?.pointStyle) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 2 // Position slightly above the point

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelsItems}</g>`
      })
      .join('')

    return dataLabelsHtml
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
      <g class="tooltips hidden">
        <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" />
      </g>
    `

    this.onAfterDraw()
  }

  onAfterDraw() {
    super.onAfterDraw()
    this.setupTooltips()
  }

  setupTooltips() {
    const datasetsGroup = this.svg.querySelector('.datasets')
    const tooltipsGroup = this.svg.querySelector('.tooltips')
    const grids = this.svg.querySelectorAll('.grid-x')
    
    if (!datasetsGroup || !tooltipsGroup) return

    datasetsGroup.addEventListener('mousemove', (e) => {
      const rect = this.svg.getBoundingClientRect()
      const x = ((e.clientX - rect.left) / rect.width) * 100
      const y = ((e.clientY - rect.top) / rect.height) * 70

      // Find closest grid-x
      let closestGrid = null
      let minDistance = Infinity
      let closestIndex = -1

      grids.forEach((grid, index) => {
        grid.classList.remove('selected')
        const gridX = this.PLB.x + this.DW * index
        const distance = Math.abs(x - gridX)
        if (distance < minDistance) {
          minDistance = distance
          closestGrid = grid
          closestIndex = index
        }
      })

      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {
        closestGrid.classList.add('selected')
        
        // Show tooltip
        tooltipsGroup.classList.remove('hidden')
        
        // Generate tooltip content
        const label = this.config.data.labels[closestIndex]
        const datasets = this.config.data.datasets
        
        let tooltipContent = `<text x="0" y="0" class="tooltip-label" font-weight="bold">${label}</text>`
        datasets.forEach((dataset, i) => {
          const color = col(i)
          const value = dataset.data[closestIndex]
          tooltipContent += `<text x="0" y="${(i + 1) * 3}" fill="${color}" class="tooltip-item">${dataset.label}: ${value}</text>`
        })

        // Position tooltip
        const tooltipX = Math.min(x + 2, 85)
        const tooltipY = Math.max(y - 5, 5)
        
        // Update tooltip background size
        const bgRect = tooltipsGroup.querySelector('.bg')
        bgRect.setAttribute('x', tooltipX - 1)
        bgRect.setAttribute('y', tooltipY - 2)
        bgRect.setAttribute('width', 15)
        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)

        // Update tooltip content
        tooltipsGroup.innerHTML = `
          <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" 
                x="${tooltipX - 1}" y="${tooltipY - 2}" 
                width="15" height="${(datasets.length + 1) * 3 + 2}" />
          <g transform="translate(${tooltipX}, ${tooltipY})">
            ${tooltipContent}
          </g>
        `
      }
    })

    datasetsGroup.addEventListener('mouseleave', () => {
      tooltipsGroup.classList.add('hidden')
      grids.forEach(grid => grid.classList.remove('selected'))
    })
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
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
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const datasetsGroup = this.svg.querySelector('.datasets')\n    const tooltipsGroup = this.svg.querySelector('.tooltips')\n    const grids = this.svg.querySelectorAll('.grid-x')\n    \n    if (!datasetsGroup || !tooltipsGroup) return\n\n    datasetsGroup.addEventListener('mousemove', (e) => {\n      const rect = this.svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    datasetsGroup.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/LineChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 7\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec \nRunning 45 tests using 6 workers\n  1) [chromium] › test/task-7.spec.js:30:1 › LineChart | tooltips | show ───────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator: locator('.chart .grid-x-2')\n    Expected pattern: /selected/i\n    Received string:  \"grid grid-x grid-x-2\"\n    Timeout: 5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('.chart .grid-x-2')\n        9 × locator resolved to <polyline points=\"54 60, 54 10\" class=\"grid grid-x grid-x-2\"></polyline>\n          - unexpected value \"grid grid-x grid-x-2\"\n      32 |\n      33 |   await page.locator('.chart').hover()\n    > 34 |   await expect(grid2).toHaveClass(/selected/i)\n         |                       ^\n      35 |   await expect(tooltips).not.toHaveClass(/hidden/i)\n      36 | })\n      37 |\n        at ./task-7.spec.js:34:23\n    Error Context: test-results/task-7-LineChart-tooltips-show-chromium/error-context.md\n  2) [chromium] › test/task-7.spec.js:39:1 › LineChart | tooltips | hide ───────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator: locator('.chart .grid-x-2')\n    Expected pattern: /selected/i\n    Received string:  \"grid grid-x grid-x-2\"\n    Timeout: 5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('.chart .grid-x-2')\n        9 × locator resolved to <polyline points=\"54 60, 54 10\" class=\"grid grid-x grid-x-2\"></polyline>\n          - unexpected value \"grid grid-x grid-x-2\"\n      41 |\n      42 |   await page.locator('.chart').hover()\n    > 43 |   await expect(grid2).toHaveClass(/selected/i)\n         |                       ^\n      44 |   await expect(tooltips).not.toHaveClass(/hidden/i)\n      45 |\n      46 |   await page.locator('.chart .legend-0 circle').hover()\n        at ./task-7.spec.js:43:23\n    Error Context: test-results/task-7-LineChart-tooltips-hide-chromium/error-context.md\n  3) [chromium] › test/task-7.spec.js:51:1 › LineChart | tooltips | position ───────────────────────\n    Error: expect(locator).not.toHaveClass(expected) failed\n    Locator: locator('.chart .tooltips')\n    Expected pattern: not /hidden/i\n    Received string: \"tooltips hidden\"\n    Timeout: 5000ms\n    Call log:\n      - Expect \"not toHaveClass\" with timeout 5000ms\n      - waiting for locator('.chart .tooltips')\n        9 × locator resolved to <g class=\"tooltips hidden\">…</g>\n          - unexpected value \"tooltips hidden\"\n      52 |   const tooltips = page.locator('.chart .tooltips')\n      53 |   await page.locator('.chart').hover()\n    > 54 |   await expect(tooltips).not.toHaveClass(/hidden/i)\n         |                              ^\n      55 |\n      56 |   const offset = await getOffsetByLocator(page.locator('.chart'))\n      57 |   const offset1 = await getOffsetByLocator(tooltips)\n        at ./task-7.spec.js:54:30\n    Error Context: test-results/task-7-LineChart-tooltips-position-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-7.spec.js:30:1 › LineChart | tooltips | show ────────────────────────────\n    [chromium] › test/task-7.spec.js:39:1 › LineChart | tooltips | hide ────────────────────────────\n    [chromium] › test/task-7.spec.js:51:1 › LineChart | tooltips | position ────────────────────────\n  42 passed (8.4s)"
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
    const { config } = this
    const { datasets } = config.data

    if (this.isLegendsHidden) return ''

    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 2 + i * 20
        const y = 4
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
    .bg {
      fill: white;
      stroke: #ccc;
      stroke-width: 0.2;
    }

    text {
      font-size: 2px;
    }

    .tooltip-label {
      font-weight: bold;
    }

    .tooltip-item {
      font-size: 1.8px;
    }

    &.hidden {
      display: none;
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
    const { options } = config

    if (this.isDatasetsHidden || !options?.pointStyle) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 2 // Position slightly above the point

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelsItems}</g>`
      })
      .join('')

    return dataLabelsHtml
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
      <g class="tooltips hidden">
        <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" />
      </g>
    `

    this.onAfterDraw()
  }

  onAfterDraw() {
    super.onAfterDraw()
    this.setupTooltips()
  }

  setupTooltips() {
    const svg = this.svg
    const tooltipsGroup = svg.querySelector('.tooltips')
    const grids = svg.querySelectorAll('.grid-x')
    
    if (!tooltipsGroup) return

    svg.addEventListener('mousemove', (e) => {
      const rect = svg.getBoundingClientRect()
      const x = ((e.clientX - rect.left) / rect.width) * 100
      const y = ((e.clientY - rect.top) / rect.height) * 70

      // Check if mouse is in datasets area
      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {
        tooltipsGroup.classList.add('hidden')
        grids.forEach(grid => grid.classList.remove('selected'))
        return
      }

      // Find closest grid-x
      let closestGrid = null
      let minDistance = Infinity
      let closestIndex = -1

      grids.forEach((grid, index) => {
        grid.classList.remove('selected')
        const gridX = this.PLB.x + this.DW * index
        const distance = Math.abs(x - gridX)
        if (distance < minDistance) {
          minDistance = distance
          closestGrid = grid
          closestIndex = index
        }
      })

      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {
        closestGrid.classList.add('selected')
        
        // Show tooltip
        tooltipsGroup.classList.remove('hidden')
        
        // Generate tooltip content
        const label = this.config.data.labels[closestIndex]
        const datasets = this.config.data.datasets
        
        let tooltipContent = `<text x="0" y="0" class="tooltip-label" font-weight="bold">${label}</text>`
        datasets.forEach((dataset, i) => {
          const color = col(i)
          const value = dataset.data[closestIndex]
          tooltipContent += `<text x="0" y="${(i + 1) * 3}" fill="${color}" class="tooltip-item">${dataset.label}: ${value}</text>`
        })

        // Position tooltip
        const tooltipX = Math.min(x + 2, 85)
        const tooltipY = Math.max(y - 5, 5)
        
        // Update tooltip background size
        const bgRect = tooltipsGroup.querySelector('.bg')
        bgRect.setAttribute('x', tooltipX - 1)
        bgRect.setAttribute('y', tooltipY - 2)
        bgRect.setAttribute('width', 15)
        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)

        // Update tooltip content
        tooltipsGroup.innerHTML = `
          <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" 
                x="${tooltipX - 1}" y="${tooltipY - 2}" 
                width="15" height="${(datasets.length + 1) * 3 + 2}" />
          <g transform="translate(${tooltipX}, ${tooltipY})">
            ${tooltipContent}
          </g>
        `
      }
    })

    svg.addEventListener('mouseleave', () => {
      tooltipsGroup.classList.add('hidden')
      grids.forEach(grid => grid.classList.remove('selected'))
    })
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
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  const legends = document.querySelector('#legends').checked
  const dataLabels = document.querySelector('#dataLabels').checked
  const pointStyle = document.querySelector('#pointStyle').value
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
import { col } from './ChartTheme.js'

export class SmoothLineChart extends LineChart {
  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => ({
          x: PLB.x + DW * j,
          y: this.getY(v)
        }))

        const path = this.createSmoothPath(points)

        return `<path class="dataset dataset-${i}" style="stroke:${c};fill:none;" title="${d.label}" d="${path}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createSmoothPath(points) {
    if (points.length < 2) return ''
    if (points.length === 2) {
      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`
    }

    let path = `M ${points[0].x} ${points[0].y}`

    for (let i = 1; i < points.length; i++) {
      const prev = points[i - 1]
      const curr = points[i]
      const next = points[i + 1] || curr

      // Calculate control points for smooth curve
      const tension = 0.3
      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension
      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension
      const cp2x = curr.x - (next.x - prev.x) * tension
      const cp2y = curr.y - (next.y - prev.y) * tension

      if (i === 1) {
        // First curve, use quadratic
        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`
      } else {
        // Use cubic bezier for smooth curves
        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`
      }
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
    this.setupLegendInteractions()
    // this.debug()
  }

  setupLegendInteractions() {
    const legends = this.svg.querySelectorAll('.legend')
    
    legends.forEach((legend, index) => {
      legend.addEventListener('click', () => {
        const isHidden = legend.classList.contains(this.HIDDEN)
        
        if (isHidden) {
          legend.classList.remove(this.HIDDEN)
        } else {
          legend.classList.add(this.HIDDEN)
        }
        
        // Toggle corresponding dataset elements
        const dataset = this.svg.querySelector(`.dataset-${index}`)
        const points = this.svg.querySelector(`.points-${index}`)
        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)
        
        if (dataset) {
          if (isHidden) {
            dataset.classList.remove(this.HIDDEN)
          } else {
            dataset.classList.add(this.HIDDEN)
          }
        }
        
        if (points) {
          if (isHidden) {
            points.classList.remove(this.HIDDEN)
          } else {
            points.classList.add(this.HIDDEN)
          }
        }
        
        if (dataLabels) {
          if (isHidden) {
            dataLabels.classList.remove(this.HIDDEN)
          } else {
            dataLabels.classList.add(this.HIDDEN)
          }
        }
      })
    })
  }

  drawLegends() {
    const { config } = this
    const { datasets } = config.data

    if (this.isLegendsHidden) return ''

    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 2 + i * 20
        const y = 4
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', createChart)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDatasetsHidden) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
      })
      .join('')

    return pointsHtml
  }
}
```

```javascript
index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', onConfigChange)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  await createChart()
})

async function onConfigChange() {
  const type = document.querySelector('#type').value
  const dataLabelsCheckbox = document.querySelector('#dataLabels')
  
  // Disable dataLabels checkbox for scatter chart
  if (type === 'scatter') {
    dataLabelsCheckbox.disabled = true
    dataLabelsCheckbox.checked = true
  } else {
    dataLabelsCheckbox.disabled = false
  }
  
  await createChart()
}

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  const legends = document.querySelector('#legends').checked
  const dataLabels = document.querySelector('#dataLabels').checked
  const pointStyle = document.querySelector('#pointStyle').value
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    \n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', onConfigChange)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function onConfigChange() {\n  const type = document.querySelector('#type').value\n  const dataLabelsCheckbox = document.querySelector('#dataLabels')\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (type === 'scatter') {\n    dataLabelsCheckbox.disabled = true\n    dataLabelsCheckbox.checked = true\n  } else {\n    dataLabelsCheckbox.disabled = false\n  }\n  \n  await createChart()\n}\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/LineChart.js,common/ScatterChart.js,common/SmoothLineChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 10\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec \nRunning 56 tests using 6 workers\n  1) [chromium] › test/task-10.spec.js:26:1 › ScatterChart | datasets hidden ───────────────────────\n    Error: expect(locator).toBeHidden() failed\n    Locator:  locator('.chart .dataset-0')\n    Expected: hidden\n    Received: visible\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toBeHidden\" with timeout 5000ms\n      - waiting for locator('.chart .dataset-0')\n        9 × locator resolved to <polyline title=\"Pass@2\" class=\"dataset dataset-0\" points=\"10 37.77777777777778,32 23.888888888888893,54 16.944444444444443,76 23.888888888888893,98 10\"></polyline>\n          - unexpected value \"visible\"\n      27 |\n      28 | test('ScatterChart | datasets hidden', async ({ page }) => {\n    > 29 |   await expect(page.locator('.chart .dataset-0')).toBeHidden()\n         |                                                   ^\n      30 |   await expect(page.locator('.chart .dataset-1')).toBeHidden()\n      31 |   await expect(page.locator('.chart .dataset-2')).toBeHidden()\n      32 | })\n        at ./task-10.spec.js:29:51\n    Error Context: test-results/task-10-ScatterChart-datasets-hidden-chromium/error-context.md\n  2) [chromium] › test/task-10.spec.js:33:1 › ScatterChart | dataLabels ────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.chart .dataLabels')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.chart .dataLabels')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      33 |\n      34 | test('ScatterChart | dataLabels', async ({ page }) => {\n    > 35 |   await expect(page.locator('.chart .dataLabels')).toHaveCount(3)\n         |                                                    ^\n      36 |   await expect(page.locator('.chart .dataLabels-0 .dataLabel')).toHaveCount(5)\n      37 |   await expect(page.locator('.chart .dataLabels-0 .dataLabel-0')).toBeVisible()\n      38 |   await expect(page.locator('.chart .dataLabels-0 .dataLabel-4')).toBeVisible()\n        at ./task-10.spec.js:35:52\n    Error Context: test-results/task-10-ScatterChart-dataLabels-chromium/error-context.md\n  3) [chromium] › test/task-10.spec.js:42:1 › ScatterChart | points ────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.chart .points')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.chart .points')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      42 |\n      43 | test('ScatterChart | points', async ({ page }) => {\n    > 44 |   await expect(page.locator('.chart .points')).toHaveCount(3)\n         |                                                ^\n      45 |   await expect(page.locator('.chart .points-0 circle.point')).toHaveCount(5)\n      46 |   await expect(page.locator('.chart .points-0 circle.point-0')).toBeVisible()\n      47 |   await expect(page.locator('.chart .points-0 circle.point-4')).toBeVisible()\n        at ./task-10.spec.js:44:48\n    Error Context: test-results/task-10-ScatterChart-points-chromium/error-context.md\n  4) [chromium] › test/task-10.spec.js:50:1 › ScatterChart | pointStyle ────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.chart .points')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.chart .points')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      50 | test('ScatterChart | pointStyle', async ({ page }) => {\n      51 |   await page.locator('#pointStyle').selectOption({ value: 'rect' })\n    > 52 |   await expect(page.locator('.chart .points')).toHaveCount(3)\n         |                                                ^\n      53 |   await expect(page.locator('.chart .points-0 rect.point')).toHaveCount(5)\n      54 |   await expect(page.locator('.chart .points-0 rect.point-0')).toBeVisible()\n      55 |   await expect(page.locator('.chart .points-0 rect.point-4')).toBeVisible()\n        at ./task-10.spec.js:52:48\n    Error Context: test-results/task-10-ScatterChart-pointStyle-chromium/error-context.md\n  5) [chromium] › test/task-10.spec.js:70:1 › ScatterChart | dataLabels & points layout ────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.evaluate: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.chart .points-0')\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at ./task-10.spec.js:67:30\n    Error Context: test-results/task-10-ScatterChart-dataLabels-points-layout-chromium/error-context.md\n  5 failed\n    [chromium] › test/task-10.spec.js:26:1 › ScatterChart | datasets hidden ────────────────────────\n    [chromium] › test/task-10.spec.js:33:1 › ScatterChart | dataLabels ─────────────────────────────\n    [chromium] › test/task-10.spec.js:42:1 › ScatterChart | points ─────────────────────────────────\n    [chromium] › test/task-10.spec.js:50:1 › ScatterChart | pointStyle ─────────────────────────────\n    [chromium] › test/task-10.spec.js:70:1 › ScatterChart | dataLabels & points layout ─────────────\n  51 passed (32.3s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
Looking at the test errors, the main issues with the ScatterChart are:

1. Dataset lines are still visible (should be hidden)
2. Points are not being rendered
3. Data labels are not being rendered
4. Missing import for `col` function in ScatterChart

Let me fix these issues:

```javascript
common/ScatterChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme.js'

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

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDatasetsHidden) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 2 // Position slightly above the point

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelsItems}</g>`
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
    this.setupLegendInteractions()
    // this.debug()
  }

  setupLegendInteractions() {
    const legends = this.svg.querySelectorAll('.legend')
    
    legends.forEach((legend, index) => {
      legend.addEventListener('click', () => {
        const isHidden = legend.classList.contains(this.HIDDEN)
        
        if (isHidden) {
          legend.classList.remove(this.HIDDEN)
        } else {
          legend.classList.add(this.HIDDEN)
        }
        
        // Toggle corresponding dataset elements
        const dataset = this.svg.querySelector(`.dataset-${index}`)
        const points = this.svg.querySelector(`.points-${index}`)
        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)
        
        if (dataset) {
          if (isHidden) {
            dataset.classList.remove(this.HIDDEN)
          } else {
            dataset.classList.add(this.HIDDEN)
          }
        }
        
        if (points) {
          if (isHidden) {
            points.classList.remove(this.HIDDEN)
          } else {
            points.classList.add(this.HIDDEN)
          }
        }
        
        if (dataLabels) {
          if (isHidden) {
            dataLabels.classList.remove(this.HIDDEN)
          } else {
            dataLabels.classList.add(this.HIDDEN)
          }
        }
      })
    })
  }

  drawLegends() {
    const { config } = this
    const { datasets } = config.data

    if (this.isLegendsHidden) return ''

    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 2 + i * 20
        const y = 4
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
    .bg {
      fill: white;
      stroke: #ccc;
      stroke-width: 0.2;
    }

    text {
      font-size: 2px;
    }

    .tooltip-label {
      font-weight: bold;
    }

    .tooltip-item {
      font-size: 1.8px;
    }

    &.hidden {
      display: none;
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
    const { options } = config

    if (this.isDatasetsHidden || !options?.pointStyle) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 2 // Position slightly above the point

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelsItems}</g>`
      })
      .join('')

    return dataLabelsHtml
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
      <g class="tooltips hidden">
        <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" />
      </g>
    `

    this.onAfterDraw()
  }

  onAfterDraw() {
    super.onAfterDraw()
    this.setupTooltips()
  }

  setupTooltips() {
    const svg = this.svg
    const tooltipsGroup = svg.querySelector('.tooltips')
    const grids = svg.querySelectorAll('.grid-x')
    
    if (!tooltipsGroup) return

    svg.addEventListener('mousemove', (e) => {
      const rect = svg.getBoundingClientRect()
      const x = ((e.clientX - rect.left) / rect.width) * 100
      const y = ((e.clientY - rect.top) / rect.height) * 70

      // Check if mouse is in datasets area
      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {
        tooltipsGroup.classList.add('hidden')
        grids.forEach(grid => grid.classList.remove('selected'))
        return
      }

      // Find closest grid-x
      let closestGrid = null
      let minDistance = Infinity
      let closestIndex = -1

      grids.forEach((grid, index) => {
        grid.classList.remove('selected')
        const gridX = this.PLB.x + this.DW * index
        const distance = Math.abs(x - gridX)
        if (distance < minDistance) {
          minDistance = distance
          closestGrid = grid
          closestIndex = index
        }
      })

      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {
        closestGrid.classList.add('selected')
        
        // Show tooltip
        tooltipsGroup.classList.remove('hidden')
        
        // Generate tooltip content
        const label = this.config.data.labels[closestIndex]
        const datasets = this.config.data.datasets
        
        let tooltipContent = `<text x="0" y="0" class="tooltip-label" font-weight="bold">${label}</text>`
        datasets.forEach((dataset, i) => {
          const color = col(i)
          const value = dataset.data[closestIndex]
          tooltipContent += `<text x="0" y="${(i + 1) * 3}" fill="${color}" class="tooltip-item">${dataset.label}: ${value}</text>`
        })

        // Position tooltip
        const tooltipX = Math.min(x + 2, 85)
        const tooltipY = Math.max(y - 5, 5)
        
        // Update tooltip background size
        const bgRect = tooltipsGroup.querySelector('.bg')
        bgRect.setAttribute('x', tooltipX - 1)
        bgRect.setAttribute('y', tooltipY - 2)
        bgRect.setAttribute('width', 15)
        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)

        // Update tooltip content
        tooltipsGroup.innerHTML = `
          <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" 
                x="${tooltipX - 1}" y="${tooltipY - 2}" 
                width="15" height="${(datasets.length + 1) * 3 + 2}" />
          <g transform="translate(${tooltipX}, ${tooltipY})">
            ${tooltipContent}
          </g>
        `
      }
    })

    svg.addEventListener('mouseleave', () => {
      tooltipsGroup.classList.add('hidden')
      grids.forEach(grid => grid.classList.remove('selected'))
    })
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
common/SmoothLineChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme.js'

export class SmoothLineChart extends LineChart {
  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => ({
          x: PLB.x + DW * j,
          y: this.getY(v)
        }))

        const path = this.createSmoothPath(points)

        return `<path class="dataset dataset-${i}" style="stroke:${c};fill:none;" title="${d.label}" d="${path}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createSmoothPath(points) {
    if (points.length < 2) return ''
    if (points.length === 2) {
      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`
    }

    let path = `M ${points[0].x} ${points[0].y}`

    for (let i = 1; i < points.length; i++) {
      const prev = points[i - 1]
      const curr = points[i]
      const next = points[i + 1] || curr

      // Calculate control points for smooth curve
      const tension = 0.3
      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension
      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension
      const cp2x = curr.x - (next.x - prev.x) * tension
      const cp2y = curr.y - (next.y - prev.y) * tension

      if (i === 1) {
        // First curve, use quadratic
        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`
      } else {
        // Use cubic bezier for smooth curves
        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`
      }
    }

    return path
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
  document.querySelector('#type').addEventListener('change', onConfigChange)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  await createChart()
})

async function onConfigChange() {
  const type = document.querySelector('#type').value
  const dataLabelsCheckbox = document.querySelector('#dataLabels')
  
  // Disable dataLabels checkbox for scatter chart
  if (type === 'scatter') {
    dataLabelsCheckbox.disabled = true
    dataLabelsCheckbox.checked = true
  } else {
    dataLabelsCheckbox.disabled = false
  }
  
  await createChart()
}

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  const legends = document.querySelector('#legends').checked
  const dataLabels = document.querySelector('#dataLabels').checked
  const pointStyle = document.querySelector('#pointStyle').value
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    \n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', onConfigChange)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function onConfigChange() {\n  const type = document.querySelector('#type').value\n  const dataLabelsCheckbox = document.querySelector('#dataLabels')\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (type === 'scatter') {\n    dataLabelsCheckbox.disabled = true\n    dataLabelsCheckbox.checked = true\n  } else {\n    dataLabelsCheckbox.disabled = false\n  }\n  \n  await createChart()\n}\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
import { col } from './ChartTheme.js'

export class StepChart extends LineChart {
  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = this.createStepPath(d.data)

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createStepPath(data) {
    const { DW, PLB } = this
    const points = []

    for (let j = 0; j < data.length; j++) {
      const v = data[j]
      const y = this.getY(v)
      
      if (j === 0) {
        // First point - start from left edge with half width
        const x1 = PLB.x
        const x2 = PLB.x + DW / 2
        points.push(`${x1},${y}`)
        points.push(`${x2},${y}`)
      } else if (j === data.length - 1) {
        // Last point - end at right edge with half width
        const x1 = PLB.x + DW * j - DW / 2
        const x2 = PLB.x + DW * j
        points.push(`${x1},${y}`)
        points.push(`${x2},${y}`)
      } else {
        // Middle points - full width segments
        const x1 = PLB.x + DW * j - DW / 2
        const x2 = PLB.x + DW * j + DW / 2
        points.push(`${x1},${y}`)
        points.push(`${x2},${y}`)
      }
    }

    return points.join(' ')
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
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    \n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class StepChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPath(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPath(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    for (let j = 0; j < data.length; j++) {\n      const v = data[j]\n      const y = this.getY(v)\n      \n      if (j === 0) {\n        // First point - start from left edge with half width\n        const x1 = PLB.x\n        const x2 = PLB.x + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else if (j === data.length - 1) {\n        // Last point - end at right edge with half width\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else {\n        // Middle points - full width segments\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      }\n    }\n\n    return points.join(' ')\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', onConfigChange)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function onConfigChange() {\n  const type = document.querySelector('#type').value\n  const dataLabelsCheckbox = document.querySelector('#dataLabels')\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (type === 'scatter') {\n    dataLabelsCheckbox.disabled = true\n    dataLabelsCheckbox.checked = true\n  } else {\n    dataLabelsCheckbox.disabled = false\n  }\n  \n  await createChart()\n}\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
import { col } from './ChartTheme.js'

export class AreaChart extends LineChart {
  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawXAxes()} 
      ${this.drawYAxes()} 
      ${this.drawGrids()} 
      ${this.drawAreas()}
      ${this.drawDatasets()}
      ${this.drawPoints()}
      ${this.drawDataLabels()}
      <g class="tooltips hidden">
        <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" />
      </g>
    `

    this.onAfterDraw()
  }

  drawAreas() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const areasHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = []
        
        // Add bottom-left point
        points.push(`${PLB.x},${PLB.y}`)
        
        // Add all data points
        d.data.forEach((v, j) => {
          points.push(`${PLB.x + DW * j},${this.getY(v)}`)
        })
        
        // Add bottom-right point
        points.push(`${PLB.x + DW * (d.data.length - 1)},${PLB.y}`)

        return `<polygon class="area area-${i}" style="fill:${c};fill-opacity:0.5;" points="${points.join(' ')}" />`
      })
      .join('')

    return `<g class="areas">${areasHtml}</g>`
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
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class AreaChart extends LineChart {\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawAreas()}\n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  drawAreas() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = []\n        \n        // Add bottom-left point\n        points.push(`${PLB.x},${PLB.y}`)\n        \n        // Add all data points\n        d.data.forEach((v, j) => {\n          points.push(`${PLB.x + DW * j},${this.getY(v)}`)\n        })\n        \n        // Add bottom-right point\n        points.push(`${PLB.x + DW * (d.data.length - 1)},${PLB.y}`)\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c};fill-opacity:0.5;\" points=\"${points.join(' ')}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    \n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class StepChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPath(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPath(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    for (let j = 0; j < data.length; j++) {\n      const v = data[j]\n      const y = this.getY(v)\n      \n      if (j === 0) {\n        // First point - start from left edge with half width\n        const x1 = PLB.x\n        const x2 = PLB.x + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else if (j === data.length - 1) {\n        // Last point - end at right edge with half width\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else {\n        // Middle points - full width segments\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      }\n    }\n\n    return points.join(' ')\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', onConfigChange)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function onConfigChange() {\n  const type = document.querySelector('#type').value\n  const dataLabelsCheckbox = document.querySelector('#dataLabels')\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (type === 'scatter') {\n    dataLabelsCheckbox.disabled = true\n    dataLabelsCheckbox.checked = true\n  } else {\n    dataLabelsCheckbox.disabled = false\n  }\n  \n  await createChart()\n}\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/AreaChart.js,common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/LineChart.js,common/ScatterChart.js,common/SmoothLineChart.js,common/StepChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 12\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec \nRunning 63 tests using 6 workers\n  1) [chromium] › test/task-12.spec.js:41:1 › AreaChart | areas color ──────────────────────────────\n    Error: expect(received).toBeLessThan(expected)\n    Expected: < 1\n    Received:   1\n      44 |     const areaStyle = await getComputedStyleByLocator(page.locator(`.chart .areas .area-${i}`))\n      45 |     await expect(areaStyle.fill).toBe(lineStyle.stroke)\n    > 46 |     await expect(parseFloat(areaStyle.opacity)).toBeLessThan(1)\n         |                                                 ^\n      47 |   }\n      48 | })\n      49 |\n        at ./task-12.spec.js:46:49\n    Error Context: test-results/task-12-AreaChart-areas-color-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-12.spec.js:41:1 › AreaChart | areas color ───────────────────────────────\n  62 passed (5.3s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
Looking at the error, the issue is with the area opacity. The test expects the area opacity to be less than 1, but it's currently 1. The problem is in the CSS - I need to update the area styling to have the correct opacity.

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

  .areas {
    .area {
      opacity: 0.5;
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
    .bg {
      fill: white;
      stroke: #ccc;
      stroke-width: 0.2;
    }

    text {
      font-size: 2px;
    }

    .tooltip-label {
      font-weight: bold;
    }

    .tooltip-item {
      font-size: 1.8px;
    }

    &.hidden {
      display: none;
    }
  }
}
```

```javascript
common/AreaChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme.js'

export class AreaChart extends LineChart {
  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawXAxes()} 
      ${this.drawYAxes()} 
      ${this.drawGrids()} 
      ${this.drawAreas()}
      ${this.drawDatasets()}
      ${this.drawPoints()}
      ${this.drawDataLabels()}
      <g class="tooltips hidden">
        <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" />
      </g>
    `

    this.onAfterDraw()
  }

  drawAreas() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const areasHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = []
        
        // Add bottom-left point
        points.push(`${PLB.x},${PLB.y}`)
        
        // Add all data points
        d.data.forEach((v, j) => {
          points.push(`${PLB.x + DW * j},${this.getY(v)}`)
        })
        
        // Add bottom-right point
        points.push(`${PLB.x + DW * (d.data.length - 1)},${PLB.y}`)

        return `<polygon class="area area-${i}" style="fill:${c};" points="${points.join(' ')}" />`
      })
      .join('')

    return `<g class="areas">${areasHtml}</g>`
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
    this.setupLegendInteractions()
    // this.debug()
  }

  setupLegendInteractions() {
    const legends = this.svg.querySelectorAll('.legend')
    
    legends.forEach((legend, index) => {
      legend.addEventListener('click', () => {
        const isHidden = legend.classList.contains(this.HIDDEN)
        
        if (isHidden) {
          legend.classList.remove(this.HIDDEN)
        } else {
          legend.classList.add(this.HIDDEN)
        }
        
        // Toggle corresponding dataset elements
        const dataset = this.svg.querySelector(`.dataset-${index}`)
        const points = this.svg.querySelector(`.points-${index}`)
        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)
        const area = this.svg.querySelector(`.area-${index}`)
        
        if (dataset) {
          if (isHidden) {
            dataset.classList.remove(this.HIDDEN)
          } else {
            dataset.classList.add(this.HIDDEN)
          }
        }
        
        if (points) {
          if (isHidden) {
            points.classList.remove(this.HIDDEN)
          } else {
            points.classList.add(this.HIDDEN)
          }
        }
        
        if (dataLabels) {
          if (isHidden) {
            dataLabels.classList.remove(this.HIDDEN)
          } else {
            dataLabels.classList.add(this.HIDDEN)
          }
        }
        
        if (area) {
          if (isHidden) {
            area.classList.remove(this.HIDDEN)
          } else {
            area.classList.add(this.HIDDEN)
          }
        }
      })
    })
  }

  drawLegends() {
    const { config } = this
    const { datasets } = config.data

    if (this.isLegendsHidden) return ''

    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 2 + i * 20
        const y = 4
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
    const { options } = config

    if (this.isDatasetsHidden || !options?.pointStyle) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 2 // Position slightly above the point

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelsItems}</g>`
      })
      .join('')

    return dataLabelsHtml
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
      <g class="tooltips hidden">
        <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" />
      </g>
    `

    this.onAfterDraw()
  }

  onAfterDraw() {
    super.onAfterDraw()
    this.setupTooltips()
  }

  setupTooltips() {
    const svg = this.svg
    const tooltipsGroup = svg.querySelector('.tooltips')
    const grids = svg.querySelectorAll('.grid-x')
    
    if (!tooltipsGroup) return

    svg.addEventListener('mousemove', (e) => {
      const rect = svg.getBoundingClientRect()
      const x = ((e.clientX - rect.left) / rect.width) * 100
      const y = ((e.clientY - rect.top) / rect.height) * 70

      // Check if mouse is in datasets area
      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {
        tooltipsGroup.classList.add('hidden')
        grids.forEach(grid => grid.classList.remove('selected'))
        return
      }

      // Find closest grid-x
      let closestGrid = null
      let minDistance = Infinity
      let closestIndex = -1

      grids.forEach((grid, index) => {
        grid.classList.remove('selected')
        const gridX = this.PLB.x + this.DW * index
        const distance = Math.abs(x - gridX)
        if (distance < minDistance) {
          minDistance = distance
          closestGrid = grid
          closestIndex = index
        }
      })

      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {
        closestGrid.classList.add('selected')
        
        // Show tooltip
        tooltipsGroup.classList.remove('hidden')
        
        // Generate tooltip content
        const label = this.config.data.labels[closestIndex]
        const datasets = this.config.data.datasets
        
        let tooltipContent = `<text x="0" y="0" class="tooltip-label" font-weight="bold">${label}</text>`
        datasets.forEach((dataset, i) => {
          const color = col(i)
          const value = dataset.data[closestIndex]
          tooltipContent += `<text x="0" y="${(i + 1) * 3}" fill="${color}" class="tooltip-item">${dataset.label}: ${value}</text>`
        })

        // Position tooltip
        const tooltipX = Math.min(x + 2, 85)
        const tooltipY = Math.max(y - 5, 5)
        
        // Update tooltip background size
        const bgRect = tooltipsGroup.querySelector('.bg')
        bgRect.setAttribute('x', tooltipX - 1)
        bgRect.setAttribute('y', tooltipY - 2)
        bgRect.setAttribute('width', 15)
        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)

        // Update tooltip content
        tooltipsGroup.innerHTML = `
          <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" 
                x="${tooltipX - 1}" y="${tooltipY - 2}" 
                width="15" height="${(datasets.length + 1) * 3 + 2}" />
          <g transform="translate(${tooltipX}, ${tooltipY})">
            ${tooltipContent}
          </g>
        `
      }
    })

    svg.addEventListener('mouseleave', () => {
      tooltipsGroup.classList.add('hidden')
      grids.forEach(grid => grid.classList.remove('selected'))
    })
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
import { col } from './ChartTheme.js'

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

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDatasetsHidden) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 2 // Position slightly above the point

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelsItems}</g>`
      })
      .join('')

    return dataLabelsHtml
  }
}
```

```javascript
common/SmoothLineChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme.js'

export class SmoothLineChart extends LineChart {
  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => ({
          x: PLB.x + DW * j,
          y: this.getY(v)
        }))

        const path = this.createSmoothPath(points)

        return `<path class="dataset dataset-${i}" style="stroke:${c};fill:none;" title="${d.label}" d="${path}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createSmoothPath(points) {
    if (points.length < 2) return ''
    if (points.length === 2) {
      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`
    }

    let path = `M ${points[0].x} ${points[0].y}`

    for (let i = 1; i < points.length; i++) {
      const prev = points[i - 1]
      const curr = points[i]
      const next = points[i + 1] || curr

      // Calculate control points for smooth curve
      const tension = 0.3
      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension
      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension
      const cp2x = curr.x - (next.x - prev.x) * tension
      const cp2y = curr.y - (next.y - prev.y) * tension

      if (i === 1) {
        // First curve, use quadratic
        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`
      } else {
        // Use cubic bezier for smooth curves
        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`
      }
    }

    return path
  }
}
```

```javascript
common/StepChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme.js'

export class StepChart extends LineChart {
  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = this.createStepPath(d.data)

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createStepPath(data) {
    const { DW, PLB } = this
    const points = []

    for (let j = 0; j < data.length; j++) {
      const v = data[j]
      const y = this.getY(v)
      
      if (j === 0) {
        // First point - start from left edge with half width
        const x1 = PLB.x
        const x2 = PLB.x + DW / 2
        points.push(`${x1},${y}`)
        points.push(`${x2},${y}`)
      } else if (j === data.length - 1) {
        // Last point - end at right edge with half width
        const x1 = PLB.x + DW * j - DW / 2
        const x2 = PLB.x + DW * j
        points.push(`${x1},${y}`)
        points.push(`${x2},${y}`)
      } else {
        // Middle points - full width segments
        const x1 = PLB.x + DW * j - DW / 2
        const x2 = PLB.x + DW * j + DW / 2
        points.push(`${x1},${y}`)
        points.push(`${x2},${y}`)
      }
    }

    return points.join(' ')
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
  document.querySelector('#type').addEventListener('change', onConfigChange)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  await createChart()
})

async function onConfigChange() {
  const type = document.querySelector('#type').value
  const dataLabelsCheckbox = document.querySelector('#dataLabels')
  
  // Disable dataLabels checkbox for scatter chart
  if (type === 'scatter') {
    dataLabelsCheckbox.disabled = true
    dataLabelsCheckbox.checked = true
  } else {
    dataLabelsCheckbox.disabled = false
  }
  
  await createChart()
}

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  const legends = document.querySelector('#legends').checked
  const dataLabels = document.querySelector('#dataLabels').checked
  const pointStyle = document.querySelector('#pointStyle').value
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class AreaChart extends LineChart {\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawAreas()}\n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  drawAreas() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = []\n        \n        // Add bottom-left point\n        points.push(`${PLB.x},${PLB.y}`)\n        \n        // Add all data points\n        d.data.forEach((v, j) => {\n          points.push(`${PLB.x + DW * j},${this.getY(v)}`)\n        })\n        \n        // Add bottom-right point\n        points.push(`${PLB.x + DW * (d.data.length - 1)},${PLB.y}`)\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c};\" points=\"${points.join(' ')}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        const area = this.svg.querySelector(`.area-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (area) {\n          if (isHidden) {\n            area.classList.remove(this.HIDDEN)\n          } else {\n            area.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  .areas {\n    .area {\n      opacity: 0.5;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    \n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class StepChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPath(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPath(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    for (let j = 0; j < data.length; j++) {\n      const v = data[j]\n      const y = this.getY(v)\n      \n      if (j === 0) {\n        // First point - start from left edge with half width\n        const x1 = PLB.x\n        const x2 = PLB.x + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else if (j === data.length - 1) {\n        // Last point - end at right edge with half width\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else {\n        // Middle points - full width segments\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      }\n    }\n\n    return points.join(' ')\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', onConfigChange)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function onConfigChange() {\n  const type = document.querySelector('#type').value\n  const dataLabelsCheckbox = document.querySelector('#dataLabels')\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (type === 'scatter') {\n    dataLabelsCheckbox.disabled = true\n    dataLabelsCheckbox.checked = true\n  } else {\n    dataLabelsCheckbox.disabled = false\n  }\n  \n  await createChart()\n}\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
import { col } from './ChartTheme.js'

export class BarChart extends Chart {
  constructor(config) {
    super(config)
    
    // Override grid and width calculations for bar chart
    this.GRID_X = this.LEN // One more grid line than LineChart
    this.DW = (this.W - this.PAD.l - this.PAD.r) / this.LEN
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = Array.from({ length: GRID_X + 1 }, (_, i) => {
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

    const xLabels = labels
      .map((label, i) => 
        `<text class="label label-${i}" x="${PLB.x + DW * i + DW / 2}" y="${H - PAD.b / 2}" text-anchor="middle">${label}</text>`
      )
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
    const { datasets, labels } = config.data

    if (this.isDatasetsHidden) return ''

    const datasetCount = datasets.length
    const barWidth = DW / datasetCount * 0.8 // 80% of available space
    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)

    const datasetsHtml = datasets
      .map((d, datasetIndex) => {
        const c = col(datasetIndex)
        const barsHtml = d.data.map((v, j) => {
          const columnX = PLB.x + DW * j
          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex
          const barY = this.getY(v)
          const barHeight = PLB.y - barY

          return `<rect class="bar bar-${j}" x="${barX}" y="${barY}" width="${barWidth}" height="${barHeight}" fill="${c}" />`
        }).join('')

        return `<g class="dataset dataset-${datasetIndex}">${barsHtml}</g>`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    return ''
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const datasetCount = datasets.length
    const barWidth = DW / datasetCount * 0.8
    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)

    const dataLabelsHtml = datasets
      .map((d, datasetIndex) => {
        const c = col(datasetIndex)
        const labelsItems = d.data.map((v, j) => {
          const columnX = PLB.x + DW * j
          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex
          const x = barX + barWidth / 2
          const y = this.getY(v) - 1

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${datasetIndex}">${labelsItems}</g>`
      })
      .join('')

    return dataLabelsHtml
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
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class AreaChart extends LineChart {\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawAreas()}\n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  drawAreas() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = []\n        \n        // Add bottom-left point\n        points.push(`${PLB.x},${PLB.y}`)\n        \n        // Add all data points\n        d.data.forEach((v, j) => {\n          points.push(`${PLB.x + DW * j},${this.getY(v)}`)\n        })\n        \n        // Add bottom-right point\n        points.push(`${PLB.x + DW * (d.data.length - 1)},${PLB.y}`)\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c};\" points=\"${points.join(' ')}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme.js'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n    \n    // Override grid and width calculations for bar chart\n    this.GRID_X = this.LEN // One more grid line than LineChart\n    this.DW = (this.W - this.PAD.l - this.PAD.r) / this.LEN\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = Array.from({ length: GRID_X + 1 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map((label, i) => \n        `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i + DW / 2}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets, labels } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetCount = datasets.length\n    const barWidth = DW / datasetCount * 0.8 // 80% of available space\n    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)\n\n    const datasetsHtml = datasets\n      .map((d, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = d.data.map((v, j) => {\n          const columnX = PLB.x + DW * j\n          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex\n          const barY = this.getY(v)\n          const barHeight = PLB.y - barY\n\n          return `<rect class=\"bar bar-${j}\" x=\"${barX}\" y=\"${barY}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n        }).join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ''\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const datasetCount = datasets.length\n    const barWidth = DW / datasetCount * 0.8\n    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)\n\n    const dataLabelsHtml = datasets\n      .map((d, datasetIndex) => {\n        const c = col(datasetIndex)\n        const labelsItems = d.data.map((v, j) => {\n          const columnX = PLB.x + DW * j\n          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex\n          const x = barX + barWidth / 2\n          const y = this.getY(v) - 1\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${datasetIndex}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        const area = this.svg.querySelector(`.area-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (area) {\n          if (isHidden) {\n            area.classList.remove(this.HIDDEN)\n          } else {\n            area.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  .areas {\n    .area {\n      opacity: 0.5;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    \n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class StepChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPath(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPath(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    for (let j = 0; j < data.length; j++) {\n      const v = data[j]\n      const y = this.getY(v)\n      \n      if (j === 0) {\n        // First point - start from left edge with half width\n        const x1 = PLB.x\n        const x2 = PLB.x + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else if (j === data.length - 1) {\n        // Last point - end at right edge with half width\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else {\n        // Middle points - full width segments\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      }\n    }\n\n    return points.join(' ')\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', onConfigChange)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function onConfigChange() {\n  const type = document.querySelector('#type').value\n  const dataLabelsCheckbox = document.querySelector('#dataLabels')\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (type === 'scatter') {\n    dataLabelsCheckbox.disabled = true\n    dataLabelsCheckbox.checked = true\n  } else {\n    dataLabelsCheckbox.disabled = false\n  }\n  \n  await createChart()\n}\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
import { col } from './ChartTheme.js'

export class BarChart extends Chart {
  constructor(config) {
    super(config)
    
    // Override grid and width calculations for bar chart
    this.GRID_X = this.LEN // One more grid line than LineChart
    this.DW = (this.W - this.PAD.l - this.PAD.r) / this.LEN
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

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = Array.from({ length: GRID_X + 1 }, (_, i) => {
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

    const xLabels = labels
      .map((label, i) => 
        `<text class="label label-${i}" x="${PLB.x + DW * i + DW / 2}" y="${H - PAD.b / 2}" text-anchor="middle">${label}</text>`
      )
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
    const { datasets, labels } = config.data

    if (this.isDatasetsHidden) return ''

    const datasetCount = datasets.length
    const barWidth = DW / datasetCount * 0.8 // 80% of available space
    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)

    const datasetsHtml = datasets
      .map((d, datasetIndex) => {
        const c = col(datasetIndex)
        const barsHtml = d.data.map((v, j) => {
          const columnX = PLB.x + DW * j
          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex
          const barY = this.getY(v)
          const barHeight = PLB.y - barY

          return `<rect class="bar bar-${j}" x="${barX}" y="${barY}" width="${barWidth}" height="${barHeight}" fill="${c}" />`
        }).join('')

        return `<g class="dataset dataset-${datasetIndex}">${barsHtml}</g>`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    return ''
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const datasetCount = datasets.length
    const barWidth = DW / datasetCount * 0.8
    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)

    const dataLabelsHtml = datasets
      .map((d, datasetIndex) => {
        const c = col(datasetIndex)
        const labelsItems = d.data.map((v, j) => {
          const columnX = PLB.x + DW * j
          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex
          const x = barX + barWidth / 2
          const y = this.getY(v) - 1

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${datasetIndex}">${labelsItems}</g>`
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
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class AreaChart extends LineChart {\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawAreas()}\n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  drawAreas() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = []\n        \n        // Add bottom-left point\n        points.push(`${PLB.x},${PLB.y}`)\n        \n        // Add all data points\n        d.data.forEach((v, j) => {\n          points.push(`${PLB.x + DW * j},${this.getY(v)}`)\n        })\n        \n        // Add bottom-right point\n        points.push(`${PLB.x + DW * (d.data.length - 1)},${PLB.y}`)\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c};\" points=\"${points.join(' ')}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme.js'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n    \n    // Override grid and width calculations for bar chart\n    this.GRID_X = this.LEN // One more grid line than LineChart\n    this.DW = (this.W - this.PAD.l - this.PAD.r) / this.LEN\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = Array.from({ length: GRID_X + 1 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map((label, i) => \n        `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i + DW / 2}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets, labels } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetCount = datasets.length\n    const barWidth = DW / datasetCount * 0.8 // 80% of available space\n    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)\n\n    const datasetsHtml = datasets\n      .map((d, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = d.data.map((v, j) => {\n          const columnX = PLB.x + DW * j\n          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex\n          const barY = this.getY(v)\n          const barHeight = PLB.y - barY\n\n          return `<rect class=\"bar bar-${j}\" x=\"${barX}\" y=\"${barY}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n        }).join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ''\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const datasetCount = datasets.length\n    const barWidth = DW / datasetCount * 0.8\n    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)\n\n    const dataLabelsHtml = datasets\n      .map((d, datasetIndex) => {\n        const c = col(datasetIndex)\n        const labelsItems = d.data.map((v, j) => {\n          const columnX = PLB.x + DW * j\n          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex\n          const x = barX + barWidth / 2\n          const y = this.getY(v) - 1\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${datasetIndex}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        const area = this.svg.querySelector(`.area-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (area) {\n          if (isHidden) {\n            area.classList.remove(this.HIDDEN)\n          } else {\n            area.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  .areas {\n    .area {\n      opacity: 0.5;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    \n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class StepChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPath(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPath(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    for (let j = 0; j < data.length; j++) {\n      const v = data[j]\n      const y = this.getY(v)\n      \n      if (j === 0) {\n        // First point - start from left edge with half width\n        const x1 = PLB.x\n        const x2 = PLB.x + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else if (j === data.length - 1) {\n        // Last point - end at right edge with half width\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else {\n        // Middle points - full width segments\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      }\n    }\n\n    return points.join(' ')\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', onConfigChange)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function onConfigChange() {\n  const type = document.querySelector('#type').value\n  const dataLabelsCheckbox = document.querySelector('#dataLabels')\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (type === 'scatter') {\n    dataLabelsCheckbox.disabled = true\n    dataLabelsCheckbox.checked = true\n  } else {\n    dataLabelsCheckbox.disabled = false\n  }\n  \n  await createChart()\n}\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
import { col } from './ChartTheme.js'

export class BarChart extends Chart {
  constructor(config) {
    super(config)
    
    // Override grid and width calculations for bar chart
    this.GRID_X = this.LEN // One more grid line than LineChart
    this.DW = (this.W - this.PAD.l - this.PAD.r) / this.LEN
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
      <g class="tooltips hidden">
        <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" />
      </g>
    `

    this.onAfterDraw()
  }

  onAfterDraw() {
    super.onAfterDraw()
    this.setupTooltips()
  }

  setupTooltips() {
    const svg = this.svg
    const tooltipsGroup = svg.querySelector('.tooltips')
    const grids = svg.querySelectorAll('.grid-x')
    
    if (!tooltipsGroup) return

    svg.addEventListener('mousemove', (e) => {
      const rect = svg.getBoundingClientRect()
      const x = ((e.clientX - rect.left) / rect.width) * 100
      const y = ((e.clientY - rect.top) / rect.height) * 70

      // Check if mouse is in datasets area
      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {
        tooltipsGroup.classList.add('hidden')
        grids.forEach(grid => grid.classList.remove('selected'))
        return
      }

      // Find closest grid-x
      let closestGrid = null
      let minDistance = Infinity
      let closestIndex = -1

      grids.forEach((grid, index) => {
        grid.classList.remove('selected')
        const gridX = this.PLB.x + this.DW * index
        const distance = Math.abs(x - gridX)
        if (distance < minDistance) {
          minDistance = distance
          closestGrid = grid
          closestIndex = index
        }
      })

      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {
        closestGrid.classList.add('selected')
        
        // Show tooltip
        tooltipsGroup.classList.remove('hidden')
        
        // Generate tooltip content
        const label = this.config.data.labels[closestIndex]
        const datasets = this.config.data.datasets
        
        let tooltipContent = `<text x="0" y="0" class="tooltip-label" font-weight="bold">${label}</text>`
        datasets.forEach((dataset, i) => {
          const color = col(i)
          const value = dataset.data[closestIndex]
          tooltipContent += `<text x="0" y="${(i + 1) * 3}" fill="${color}" class="tooltip-item">${dataset.label}: ${value}</text>`
        })

        // Position tooltip
        const tooltipX = Math.min(x + 2, 85)
        const tooltipY = Math.max(y - 5, 5)
        
        // Update tooltip background size
        const bgRect = tooltipsGroup.querySelector('.bg')
        bgRect.setAttribute('x', tooltipX - 1)
        bgRect.setAttribute('y', tooltipY - 2)
        bgRect.setAttribute('width', 15)
        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)

        // Update tooltip content
        tooltipsGroup.innerHTML = `
          <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" 
                x="${tooltipX - 1}" y="${tooltipY - 2}" 
                width="15" height="${(datasets.length + 1) * 3 + 2}" />
          <g transform="translate(${tooltipX}, ${tooltipY})">
            ${tooltipContent}
          </g>
        `
      }
    })

    svg.addEventListener('mouseleave', () => {
      tooltipsGroup.classList.add('hidden')
      grids.forEach(grid => grid.classList.remove('selected'))
    })
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = Array.from({ length: GRID_X + 1 }, (_, i) => {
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

    const xLabels = labels
      .map((label, i) => 
        `<text class="label label-${i}" x="${PLB.x + DW * i + DW / 2}" y="${H - PAD.b / 2}" text-anchor="middle">${label}</text>`
      )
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
    const { datasets, labels } = config.data

    if (this.isDatasetsHidden) return ''

    const datasetCount = datasets.length
    const barWidth = DW / datasetCount * 0.8 // 80% of available space
    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)

    const datasetsHtml = datasets
      .map((d, datasetIndex) => {
        const c = col(datasetIndex)
        const barsHtml = d.data.map((v, j) => {
          const columnX = PLB.x + DW * j
          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex
          const barY = this.getY(v)
          const barHeight = PLB.y - barY

          return `<rect class="bar bar-${j}" x="${barX}" y="${barY}" width="${barWidth}" height="${barHeight}" fill="${c}" />`
        }).join('')

        return `<g class="dataset dataset-${datasetIndex}">${barsHtml}</g>`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    return ''
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const datasetCount = datasets.length
    const barWidth = DW / datasetCount * 0.8
    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)

    const dataLabelsHtml = datasets
      .map((d, datasetIndex) => {
        const c = col(datasetIndex)
        const labelsItems = d.data.map((v, j) => {
          const columnX = PLB.x + DW * j
          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex
          const x = barX + barWidth / 2
          const y = this.getY(v) - 1

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${datasetIndex}">${labelsItems}</g>`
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
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class AreaChart extends LineChart {\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawAreas()}\n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  drawAreas() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = []\n        \n        // Add bottom-left point\n        points.push(`${PLB.x},${PLB.y}`)\n        \n        // Add all data points\n        d.data.forEach((v, j) => {\n          points.push(`${PLB.x + DW * j},${this.getY(v)}`)\n        })\n        \n        // Add bottom-right point\n        points.push(`${PLB.x + DW * (d.data.length - 1)},${PLB.y}`)\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c};\" points=\"${points.join(' ')}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme.js'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n    \n    // Override grid and width calculations for bar chart\n    this.GRID_X = this.LEN // One more grid line than LineChart\n    this.DW = (this.W - this.PAD.l - this.PAD.r) / this.LEN\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = Array.from({ length: GRID_X + 1 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map((label, i) => \n        `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i + DW / 2}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets, labels } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetCount = datasets.length\n    const barWidth = DW / datasetCount * 0.8 // 80% of available space\n    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)\n\n    const datasetsHtml = datasets\n      .map((d, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = d.data.map((v, j) => {\n          const columnX = PLB.x + DW * j\n          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex\n          const barY = this.getY(v)\n          const barHeight = PLB.y - barY\n\n          return `<rect class=\"bar bar-${j}\" x=\"${barX}\" y=\"${barY}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n        }).join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ''\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const datasetCount = datasets.length\n    const barWidth = DW / datasetCount * 0.8\n    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)\n\n    const dataLabelsHtml = datasets\n      .map((d, datasetIndex) => {\n        const c = col(datasetIndex)\n        const labelsItems = d.data.map((v, j) => {\n          const columnX = PLB.x + DW * j\n          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex\n          const x = barX + barWidth / 2\n          const y = this.getY(v) - 1\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${datasetIndex}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        const area = this.svg.querySelector(`.area-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (area) {\n          if (isHidden) {\n            area.classList.remove(this.HIDDEN)\n          } else {\n            area.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  .areas {\n    .area {\n      opacity: 0.5;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    \n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class StepChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPath(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPath(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    for (let j = 0; j < data.length; j++) {\n      const v = data[j]\n      const y = this.getY(v)\n      \n      if (j === 0) {\n        // First point - start from left edge with half width\n        const x1 = PLB.x\n        const x2 = PLB.x + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else if (j === data.length - 1) {\n        // Last point - end at right edge with half width\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else {\n        // Middle points - full width segments\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      }\n    }\n\n    return points.join(' ')\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', onConfigChange)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function onConfigChange() {\n  const type = document.querySelector('#type').value\n  const dataLabelsCheckbox = document.querySelector('#dataLabels')\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (type === 'scatter') {\n    dataLabelsCheckbox.disabled = true\n    dataLabelsCheckbox.checked = true\n  } else {\n    dataLabelsCheckbox.disabled = false\n  }\n  \n  await createChart()\n}\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
import { col } from './ChartTheme.js'

export class PieChart extends Chart {
  constructor(config) {
    super(config)
    
    // Calculate center and radius for pie chart
    const availableWidth = this.W - this.PAD.l - this.PAD.r
    const availableHeight = this.H - this.PAD.t - this.PAD.b
    const size = Math.min(availableWidth, availableHeight)
    
    this.centerX = this.W / 2
    this.centerY = (this.H + this.PAD.t - this.PAD.b) / 2
    this.radius = size / 2 * 0.8 // 80% of available space
  }

  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawDatasets()}
      ${this.drawDataLabels()}
    `

    this.onAfterDraw()
  }

  drawDatasets() {
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    // For pie chart, we only use the first dataset
    const dataset = datasets[0]
    if (!dataset) return ''

    const total = dataset.data.reduce((sum, value) => sum + value, 0)
    let currentAngle = -Math.PI / 2 // Start from top

    const sectorsHtml = dataset.data.map((value, i) => {
      const c = col(i)
      const angle = (value / total) * 2 * Math.PI
      const endAngle = currentAngle + angle

      const x1 = this.centerX + this.radius * Math.cos(currentAngle)
      const y1 = this.centerY + this.radius * Math.sin(currentAngle)
      const x2 = this.centerX + this.radius * Math.cos(endAngle)
      const y2 = this.centerY + this.radius * Math.sin(endAngle)

      const largeArcFlag = angle > Math.PI ? 1 : 0

      const pathData = [
        `M ${this.centerX} ${this.centerY}`,
        `L ${x1} ${y1}`,
        `A ${this.radius} ${this.radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,
        'Z'
      ].join(' ')

      currentAngle = endAngle

      return `<path class="sector sector-${i}" fill="${c}" d="${pathData}" />`
    }).join('')

    return `<g class="datasets"><g class="dataset dataset-0">${sectorsHtml}</g></g>`
  }

  drawDataLabels() {
    const { datasets } = this.config.data
    const { options } = this.config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    // For pie chart, we only use the first dataset
    const dataset = datasets[0]
    if (!dataset) return ''

    const total = dataset.data.reduce((sum, value) => sum + value, 0)
    let currentAngle = -Math.PI / 2 // Start from top

    const dataLabelsHtml = dataset.data.map((value, i) => {
      const c = col(i)
      const angle = (value / total) * 2 * Math.PI
      const midAngle = currentAngle + angle / 2

      const labelRadius = this.radius * 0.7
      const x = this.centerX + labelRadius * Math.cos(midAngle)
      const y = this.centerY + labelRadius * Math.sin(midAngle)

      currentAngle += angle

      return `<text class="dataLabel dataLabel-${i}" x="${x}" y="${y}" fill="white" text-anchor="middle">${value}</text>`
    }).join('')

    return `<g class="dataLabels dataLabels-0">${dataLabelsHtml}</g>`
  }

  drawGrids() {
    return ''
  }

  drawXAxes() {
    return ''
  }

  drawYAxes() {
    return ''
  }
}
```

```javascript
index.js
import { data } from './assets/data.js'
import { Chart } from './common/Chart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#type').addEventListener('change', onConfigChange)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  await createChart()
})

async function onConfigChange() {
  const type = document.querySelector('#type').value
  const dataLabelsCheckbox = document.querySelector('#dataLabels')
  const axesCheckbox = document.querySelector('#axes')
  const gridsCheckbox = document.querySelector('#grids')
  const pointStyleSelect = document.querySelector('#pointStyle')
  const datasetsSelect = document.querySelector('#datasets')
  
  // Disable dataLabels checkbox for scatter chart
  if (type === 'scatter') {
    dataLabelsCheckbox.disabled = true
    dataLabelsCheckbox.checked = true
  } else {
    dataLabelsCheckbox.disabled = false
  }
  
  // Disable axes, grids, pointStyle for pie chart and set datasets to single selection
  if (type === 'pie') {
    axesCheckbox.disabled = true
    gridsCheckbox.disabled = true
    pointStyleSelect.disabled = true
    datasetsSelect.removeAttribute('multiple')
    // Select only the first option
    Array.from(datasetsSelect.options).forEach((option, index) => {
      option.selected = index === 0
    })
  } else {
    axesCheckbox.disabled = false
    gridsCheckbox.disabled = false
    pointStyleSelect.disabled = false
    datasetsSelect.setAttribute('multiple', 'multiple')
  }
  
  await createChart()
}

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  const legends = document.querySelector('#legends').checked
  const dataLabels = document.querySelector('#dataLabels').checked
  const pointStyle = document.querySelector('#pointStyle').value
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class AreaChart extends LineChart {\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawAreas()}\n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  drawAreas() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = []\n        \n        // Add bottom-left point\n        points.push(`${PLB.x},${PLB.y}`)\n        \n        // Add all data points\n        d.data.forEach((v, j) => {\n          points.push(`${PLB.x + DW * j},${this.getY(v)}`)\n        })\n        \n        // Add bottom-right point\n        points.push(`${PLB.x + DW * (d.data.length - 1)},${PLB.y}`)\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c};\" points=\"${points.join(' ')}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme.js'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n    \n    // Override grid and width calculations for bar chart\n    this.GRID_X = this.LEN // One more grid line than LineChart\n    this.DW = (this.W - this.PAD.l - this.PAD.r) / this.LEN\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = Array.from({ length: GRID_X + 1 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map((label, i) => \n        `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i + DW / 2}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets, labels } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetCount = datasets.length\n    const barWidth = DW / datasetCount * 0.8 // 80% of available space\n    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)\n\n    const datasetsHtml = datasets\n      .map((d, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = d.data.map((v, j) => {\n          const columnX = PLB.x + DW * j\n          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex\n          const barY = this.getY(v)\n          const barHeight = PLB.y - barY\n\n          return `<rect class=\"bar bar-${j}\" x=\"${barX}\" y=\"${barY}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n        }).join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ''\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const datasetCount = datasets.length\n    const barWidth = DW / datasetCount * 0.8\n    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)\n\n    const dataLabelsHtml = datasets\n      .map((d, datasetIndex) => {\n        const c = col(datasetIndex)\n        const labelsItems = d.data.map((v, j) => {\n          const columnX = PLB.x + DW * j\n          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex\n          const x = barX + barWidth / 2\n          const y = this.getY(v) - 1\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${datasetIndex}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        const area = this.svg.querySelector(`.area-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (area) {\n          if (isHidden) {\n            area.classList.remove(this.HIDDEN)\n          } else {\n            area.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  .areas {\n    .area {\n      opacity: 0.5;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/PieChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme.js'\n\nexport class PieChart extends Chart {\n  constructor(config) {\n    super(config)\n    \n    // Calculate center and radius for pie chart\n    const availableWidth = this.W - this.PAD.l - this.PAD.r\n    const availableHeight = this.H - this.PAD.t - this.PAD.b\n    const size = Math.min(availableWidth, availableHeight)\n    \n    this.centerX = this.W / 2\n    this.centerY = (this.H + this.PAD.t - this.PAD.b) / 2\n    this.radius = size / 2 * 0.8 // 80% of available space\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawDatasets()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  drawDatasets() {\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    // For pie chart, we only use the first dataset\n    const dataset = datasets[0]\n    if (!dataset) return ''\n\n    const total = dataset.data.reduce((sum, value) => sum + value, 0)\n    let currentAngle = -Math.PI / 2 // Start from top\n\n    const sectorsHtml = dataset.data.map((value, i) => {\n      const c = col(i)\n      const angle = (value / total) * 2 * Math.PI\n      const endAngle = currentAngle + angle\n\n      const x1 = this.centerX + this.radius * Math.cos(currentAngle)\n      const y1 = this.centerY + this.radius * Math.sin(currentAngle)\n      const x2 = this.centerX + this.radius * Math.cos(endAngle)\n      const y2 = this.centerY + this.radius * Math.sin(endAngle)\n\n      const largeArcFlag = angle > Math.PI ? 1 : 0\n\n      const pathData = [\n        `M ${this.centerX} ${this.centerY}`,\n        `L ${x1} ${y1}`,\n        `A ${this.radius} ${this.radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,\n        'Z'\n      ].join(' ')\n\n      currentAngle = endAngle\n\n      return `<path class=\"sector sector-${i}\" fill=\"${c}\" d=\"${pathData}\" />`\n    }).join('')\n\n    return `<g class=\"datasets\"><g class=\"dataset dataset-0\">${sectorsHtml}</g></g>`\n  }\n\n  drawDataLabels() {\n    const { datasets } = this.config.data\n    const { options } = this.config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    // For pie chart, we only use the first dataset\n    const dataset = datasets[0]\n    if (!dataset) return ''\n\n    const total = dataset.data.reduce((sum, value) => sum + value, 0)\n    let currentAngle = -Math.PI / 2 // Start from top\n\n    const dataLabelsHtml = dataset.data.map((value, i) => {\n      const c = col(i)\n      const angle = (value / total) * 2 * Math.PI\n      const midAngle = currentAngle + angle / 2\n\n      const labelRadius = this.radius * 0.7\n      const x = this.centerX + labelRadius * Math.cos(midAngle)\n      const y = this.centerY + labelRadius * Math.sin(midAngle)\n\n      currentAngle += angle\n\n      return `<text class=\"dataLabel dataLabel-${i}\" x=\"${x}\" y=\"${y}\" fill=\"white\" text-anchor=\"middle\">${value}</text>`\n    }).join('')\n\n    return `<g class=\"dataLabels dataLabels-0\">${dataLabelsHtml}</g>`\n  }\n\n  drawGrids() {\n    return ''\n  }\n\n  drawXAxes() {\n    return ''\n  }\n\n  drawYAxes() {\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    \n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class StepChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPath(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPath(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    for (let j = 0; j < data.length; j++) {\n      const v = data[j]\n      const y = this.getY(v)\n      \n      if (j === 0) {\n        // First point - start from left edge with half width\n        const x1 = PLB.x\n        const x2 = PLB.x + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else if (j === data.length - 1) {\n        // Last point - end at right edge with half width\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else {\n        // Middle points - full width segments\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      }\n    }\n\n    return points.join(' ')\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', onConfigChange)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function onConfigChange() {\n  const type = document.querySelector('#type').value\n  const dataLabelsCheckbox = document.querySelector('#dataLabels')\n  const axesCheckbox = document.querySelector('#axes')\n  const gridsCheckbox = document.querySelector('#grids')\n  const pointStyleSelect = document.querySelector('#pointStyle')\n  const datasetsSelect = document.querySelector('#datasets')\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (type === 'scatter') {\n    dataLabelsCheckbox.disabled = true\n    dataLabelsCheckbox.checked = true\n  } else {\n    dataLabelsCheckbox.disabled = false\n  }\n  \n  // Disable axes, grids, pointStyle for pie chart and set datasets to single selection\n  if (type === 'pie') {\n    axesCheckbox.disabled = true\n    gridsCheckbox.disabled = true\n    pointStyleSelect.disabled = true\n    datasetsSelect.removeAttribute('multiple')\n    // Select only the first option\n    Array.from(datasetsSelect.options).forEach((option, index) => {\n      option.selected = index === 0\n    })\n  } else {\n    axesCheckbox.disabled = false\n    gridsCheckbox.disabled = false\n    pointStyleSelect.disabled = false\n    datasetsSelect.setAttribute('multiple', 'multiple')\n  }\n  \n  await createChart()\n}\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
    
    // Adjust radius for doughnut chart
    this.innerRadius = this.radius * 0.5 // Inner circle radius
  }

  drawDatasets() {
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    // For doughnut chart, we only use the first dataset
    const dataset = datasets[0]
    if (!dataset) return ''

    const total = dataset.data.reduce((sum, value) => sum + value, 0)
    let currentAngle = -Math.PI / 2 // Start from top

    const sectorsHtml = dataset.data.map((value, i) => {
      const c = col(i)
      const angle = (value / total) * 2 * Math.PI
      const endAngle = currentAngle + angle

      // Outer arc points
      const x1 = this.centerX + this.radius * Math.cos(currentAngle)
      const y1 = this.centerY + this.radius * Math.sin(currentAngle)
      const x2 = this.centerX + this.radius * Math.cos(endAngle)
      const y2 = this.centerY + this.radius * Math.sin(endAngle)

      // Inner arc points
      const x3 = this.centerX + this.innerRadius * Math.cos(endAngle)
      const y3 = this.centerY + this.innerRadius * Math.sin(endAngle)
      const x4 = this.centerX + this.innerRadius * Math.cos(currentAngle)
      const y4 = this.centerY + this.innerRadius * Math.sin(currentAngle)

      const largeArcFlag = angle > Math.PI ? 1 : 0

      const pathData = [
        `M ${x1} ${y1}`,
        `A ${this.radius} ${this.radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,
        `L ${x3} ${y3}`,
        `A ${this.innerRadius} ${this.innerRadius} 0 ${largeArcFlag} 0 ${x4} ${y4}`,
        'Z'
      ].join(' ')

      currentAngle = endAngle

      return `<path class="sector sector-${i}" fill="${c}" d="${pathData}" />`
    }).join('')

    return `<g class="datasets"><g class="dataset dataset-0">${sectorsHtml}</g></g>`
  }

  drawDataLabels() {
    const { datasets } = this.config.data
    const { options } = this.config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    // For doughnut chart, we only use the first dataset
    const dataset = datasets[0]
    if (!dataset) return ''

    const total = dataset.data.reduce((sum, value) => sum + value, 0)
    let currentAngle = -Math.PI / 2 // Start from top

    const dataLabelsHtml = dataset.data.map((value, i) => {
      const c = col(i)
      const angle = (value / total) * 2 * Math.PI
      const midAngle = currentAngle + angle / 2

      // Position labels in the middle of the ring
      const labelRadius = (this.radius + this.innerRadius) / 2
      const x = this.centerX + labelRadius * Math.cos(midAngle)
      const y = this.centerY + labelRadius * Math.sin(midAngle)

      currentAngle += angle

      return `<text class="dataLabel dataLabel-${i}" x="${x}" y="${y}" fill="white" text-anchor="middle">${value}</text>`
    }).join('')

    return `<g class="dataLabels dataLabels-0">${dataLabelsHtml}</g>`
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
          "text": "```common/AreaChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class AreaChart extends LineChart {\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawAreas()}\n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  drawAreas() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const areasHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = []\n        \n        // Add bottom-left point\n        points.push(`${PLB.x},${PLB.y}`)\n        \n        // Add all data points\n        d.data.forEach((v, j) => {\n          points.push(`${PLB.x + DW * j},${this.getY(v)}`)\n        })\n        \n        // Add bottom-right point\n        points.push(`${PLB.x + DW * (d.data.length - 1)},${PLB.y}`)\n\n        return `<polygon class=\"area area-${i}\" style=\"fill:${c};\" points=\"${points.join(' ')}\" />`\n      })\n      .join('')\n\n    return `<g class=\"areas\">${areasHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/BarChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme.js'\n\nexport class BarChart extends Chart {\n  constructor(config) {\n    super(config)\n    \n    // Override grid and width calculations for bar chart\n    this.GRID_X = this.LEN // One more grid line than LineChart\n    this.DW = (this.W - this.PAD.l - this.PAD.r) / this.LEN\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = Array.from({ length: GRID_X + 1 }, (_, i) => {\n      const x = PLB.x + DW * i\n      return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n    }).join('')\n\n    const gridYs = Array.from({ length: GRID_Y + 1 }, (_, i) => {\n      const y = PLB.y - DH * i\n      return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n    }).join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map((label, i) => \n        `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i + DW / 2}\" y=\"${H - PAD.b / 2}\" text-anchor=\"middle\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    const { DW, PLB, config } = this\n    const { datasets, labels } = config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetCount = datasets.length\n    const barWidth = DW / datasetCount * 0.8 // 80% of available space\n    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)\n\n    const datasetsHtml = datasets\n      .map((d, datasetIndex) => {\n        const c = col(datasetIndex)\n        const barsHtml = d.data.map((v, j) => {\n          const columnX = PLB.x + DW * j\n          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex\n          const barY = this.getY(v)\n          const barHeight = PLB.y - barY\n\n          return `<rect class=\"bar bar-${j}\" x=\"${barX}\" y=\"${barY}\" width=\"${barWidth}\" height=\"${barHeight}\" fill=\"${c}\" />`\n        }).join('')\n\n        return `<g class=\"dataset dataset-${datasetIndex}\">${barsHtml}</g>`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ''\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const datasetCount = datasets.length\n    const barWidth = DW / datasetCount * 0.8\n    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)\n\n    const dataLabelsHtml = datasets\n      .map((d, datasetIndex) => {\n        const c = col(datasetIndex)\n        const labelsItems = d.data.map((v, j) => {\n          const columnX = PLB.x + DW * j\n          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex\n          const x = barX + barWidth / 2\n          const y = this.getY(v) - 1\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\" text-anchor=\"middle\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${datasetIndex}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n    this.isDataLabelsHidden = options?.dataLabels === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    this.setupLegendInteractions()\n    // this.debug()\n  }\n\n  setupLegendInteractions() {\n    const legends = this.svg.querySelectorAll('.legend')\n    \n    legends.forEach((legend, index) => {\n      legend.addEventListener('click', () => {\n        const isHidden = legend.classList.contains(this.HIDDEN)\n        \n        if (isHidden) {\n          legend.classList.remove(this.HIDDEN)\n        } else {\n          legend.classList.add(this.HIDDEN)\n        }\n        \n        // Toggle corresponding dataset elements\n        const dataset = this.svg.querySelector(`.dataset-${index}`)\n        const points = this.svg.querySelector(`.points-${index}`)\n        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)\n        const area = this.svg.querySelector(`.area-${index}`)\n        \n        if (dataset) {\n          if (isHidden) {\n            dataset.classList.remove(this.HIDDEN)\n          } else {\n            dataset.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (points) {\n          if (isHidden) {\n            points.classList.remove(this.HIDDEN)\n          } else {\n            points.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (dataLabels) {\n          if (isHidden) {\n            dataLabels.classList.remove(this.HIDDEN)\n          } else {\n            dataLabels.classList.add(this.HIDDEN)\n          }\n        }\n        \n        if (area) {\n          if (isHidden) {\n            area.classList.remove(this.HIDDEN)\n          } else {\n            area.classList.add(this.HIDDEN)\n          }\n        }\n      })\n    })\n  }\n\n  drawLegends() {\n    const { config } = this\n    const { datasets } = config.data\n\n    if (this.isLegendsHidden) return ''\n\n    const legendsHtml = datasets\n      .map((dataset, i) => {\n        const c = col(i)\n        const x = 2 + i * 20\n        const y = 4\n        return `\n          <g class=\"legend legend-${i}\">\n            <circle cx=\"${x}\" cy=\"${y}\" fill=\"${c}\" />\n            <text x=\"${x + 2}\" y=\"${y + 1}\">${dataset.label}</text>\n          </g>\n        `\n      })\n      .join('')\n\n    return `<g class=\"legends\">${legendsHtml}</g>`\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  .areas {\n    .area {\n      opacity: 0.5;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n\n  .tooltips {\n    .bg {\n      fill: white;\n      stroke: #ccc;\n      stroke-width: 0.2;\n    }\n\n    text {\n      font-size: 2px;\n    }\n\n    .tooltip-label {\n      font-weight: bold;\n    }\n\n    .tooltip-item {\n      font-size: 1.8px;\n    }\n\n    &.hidden {\n      display: none;\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n```"
        },
        {
          "type": "text",
          "text": "```common/DoughnutChart.js\nimport { PieChart } from './PieChart.js'\n\nexport class DoughnutChart extends PieChart {\n  constructor(config) {\n    super(config)\n    \n    // Adjust radius for doughnut chart\n    this.innerRadius = this.radius * 0.5 // Inner circle radius\n  }\n\n  drawDatasets() {\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    // For doughnut chart, we only use the first dataset\n    const dataset = datasets[0]\n    if (!dataset) return ''\n\n    const total = dataset.data.reduce((sum, value) => sum + value, 0)\n    let currentAngle = -Math.PI / 2 // Start from top\n\n    const sectorsHtml = dataset.data.map((value, i) => {\n      const c = col(i)\n      const angle = (value / total) * 2 * Math.PI\n      const endAngle = currentAngle + angle\n\n      // Outer arc points\n      const x1 = this.centerX + this.radius * Math.cos(currentAngle)\n      const y1 = this.centerY + this.radius * Math.sin(currentAngle)\n      const x2 = this.centerX + this.radius * Math.cos(endAngle)\n      const y2 = this.centerY + this.radius * Math.sin(endAngle)\n\n      // Inner arc points\n      const x3 = this.centerX + this.innerRadius * Math.cos(endAngle)\n      const y3 = this.centerY + this.innerRadius * Math.sin(endAngle)\n      const x4 = this.centerX + this.innerRadius * Math.cos(currentAngle)\n      const y4 = this.centerY + this.innerRadius * Math.sin(currentAngle)\n\n      const largeArcFlag = angle > Math.PI ? 1 : 0\n\n      const pathData = [\n        `M ${x1} ${y1}`,\n        `A ${this.radius} ${this.radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,\n        `L ${x3} ${y3}`,\n        `A ${this.innerRadius} ${this.innerRadius} 0 ${largeArcFlag} 0 ${x4} ${y4}`,\n        'Z'\n      ].join(' ')\n\n      currentAngle = endAngle\n\n      return `<path class=\"sector sector-${i}\" fill=\"${c}\" d=\"${pathData}\" />`\n    }).join('')\n\n    return `<g class=\"datasets\"><g class=\"dataset dataset-0\">${sectorsHtml}</g></g>`\n  }\n\n  drawDataLabels() {\n    const { datasets } = this.config.data\n    const { options } = this.config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    // For doughnut chart, we only use the first dataset\n    const dataset = datasets[0]\n    if (!dataset) return ''\n\n    const total = dataset.data.reduce((sum, value) => sum + value, 0)\n    let currentAngle = -Math.PI / 2 // Start from top\n\n    const dataLabelsHtml = dataset.data.map((value, i) => {\n      const c = col(i)\n      const angle = (value / total) * 2 * Math.PI\n      const midAngle = currentAngle + angle / 2\n\n      // Position labels in the middle of the ring\n      const labelRadius = (this.radius + this.innerRadius) / 2\n      const x = this.centerX + labelRadius * Math.cos(midAngle)\n      const y = this.centerY + labelRadius * Math.sin(midAngle)\n\n      currentAngle += angle\n\n      return `<text class=\"dataLabel dataLabel-${i}\" x=\"${x}\" y=\"${y}\" fill=\"white\" text-anchor=\"middle\">${value}</text>`\n    }).join('')\n\n    return `<g class=\"dataLabels dataLabels-0\">${dataLabelsHtml}</g>`\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden || !options?.pointStyle) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n      <g class=\"tooltips hidden\">\n        <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" />\n      </g>\n    `\n\n    this.onAfterDraw()\n  }\n\n  onAfterDraw() {\n    super.onAfterDraw()\n    this.setupTooltips()\n  }\n\n  setupTooltips() {\n    const svg = this.svg\n    const tooltipsGroup = svg.querySelector('.tooltips')\n    const grids = svg.querySelectorAll('.grid-x')\n    \n    if (!tooltipsGroup) return\n\n    svg.addEventListener('mousemove', (e) => {\n      const rect = svg.getBoundingClientRect()\n      const x = ((e.clientX - rect.left) / rect.width) * 100\n      const y = ((e.clientY - rect.top) / rect.height) * 70\n\n      // Check if mouse is in datasets area\n      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {\n        tooltipsGroup.classList.add('hidden')\n        grids.forEach(grid => grid.classList.remove('selected'))\n        return\n      }\n\n      // Find closest grid-x\n      let closestGrid = null\n      let minDistance = Infinity\n      let closestIndex = -1\n\n      grids.forEach((grid, index) => {\n        grid.classList.remove('selected')\n        const gridX = this.PLB.x + this.DW * index\n        const distance = Math.abs(x - gridX)\n        if (distance < minDistance) {\n          minDistance = distance\n          closestGrid = grid\n          closestIndex = index\n        }\n      })\n\n      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {\n        closestGrid.classList.add('selected')\n        \n        // Show tooltip\n        tooltipsGroup.classList.remove('hidden')\n        \n        // Generate tooltip content\n        const label = this.config.data.labels[closestIndex]\n        const datasets = this.config.data.datasets\n        \n        let tooltipContent = `<text x=\"0\" y=\"0\" class=\"tooltip-label\" font-weight=\"bold\">${label}</text>`\n        datasets.forEach((dataset, i) => {\n          const color = col(i)\n          const value = dataset.data[closestIndex]\n          tooltipContent += `<text x=\"0\" y=\"${(i + 1) * 3}\" fill=\"${color}\" class=\"tooltip-item\">${dataset.label}: ${value}</text>`\n        })\n\n        // Position tooltip\n        const tooltipX = Math.min(x + 2, 85)\n        const tooltipY = Math.max(y - 5, 5)\n        \n        // Update tooltip background size\n        const bgRect = tooltipsGroup.querySelector('.bg')\n        bgRect.setAttribute('x', tooltipX - 1)\n        bgRect.setAttribute('y', tooltipY - 2)\n        bgRect.setAttribute('width', 15)\n        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)\n\n        // Update tooltip content\n        tooltipsGroup.innerHTML = `\n          <rect class=\"bg\" fill=\"white\" stroke=\"#ccc\" stroke-width=\"0.2\" rx=\"1\" \n                x=\"${tooltipX - 1}\" y=\"${tooltipY - 2}\" \n                width=\"15\" height=\"${(datasets.length + 1) * 3 + 2}\" />\n          <g transform=\"translate(${tooltipX}, ${tooltipY})\">\n            ${tooltipContent}\n          </g>\n        `\n      }\n    })\n\n    svg.addEventListener('mouseleave', () => {\n      tooltipsGroup.classList.add('hidden')\n      grids.forEach(grid => grid.classList.remove('selected'))\n    })\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/PieChart.js\nimport { Chart } from './Chart.js'\nimport { col } from './ChartTheme.js'\n\nexport class PieChart extends Chart {\n  constructor(config) {\n    super(config)\n    \n    // Calculate center and radius for pie chart\n    const availableWidth = this.W - this.PAD.l - this.PAD.r\n    const availableHeight = this.H - this.PAD.t - this.PAD.b\n    const size = Math.min(availableWidth, availableHeight)\n    \n    this.centerX = this.W / 2\n    this.centerY = (this.H + this.PAD.t - this.PAD.b) / 2\n    this.radius = size / 2 * 0.8 // 80% of available space\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawDatasets()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  drawDatasets() {\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    // For pie chart, we only use the first dataset\n    const dataset = datasets[0]\n    if (!dataset) return ''\n\n    const total = dataset.data.reduce((sum, value) => sum + value, 0)\n    let currentAngle = -Math.PI / 2 // Start from top\n\n    const sectorsHtml = dataset.data.map((value, i) => {\n      const c = col(i)\n      const angle = (value / total) * 2 * Math.PI\n      const endAngle = currentAngle + angle\n\n      const x1 = this.centerX + this.radius * Math.cos(currentAngle)\n      const y1 = this.centerY + this.radius * Math.sin(currentAngle)\n      const x2 = this.centerX + this.radius * Math.cos(endAngle)\n      const y2 = this.centerY + this.radius * Math.sin(endAngle)\n\n      const largeArcFlag = angle > Math.PI ? 1 : 0\n\n      const pathData = [\n        `M ${this.centerX} ${this.centerY}`,\n        `L ${x1} ${y1}`,\n        `A ${this.radius} ${this.radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,\n        'Z'\n      ].join(' ')\n\n      currentAngle = endAngle\n\n      return `<path class=\"sector sector-${i}\" fill=\"${c}\" d=\"${pathData}\" />`\n    }).join('')\n\n    return `<g class=\"datasets\"><g class=\"dataset dataset-0\">${sectorsHtml}</g></g>`\n  }\n\n  drawDataLabels() {\n    const { datasets } = this.config.data\n    const { options } = this.config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    // For pie chart, we only use the first dataset\n    const dataset = datasets[0]\n    if (!dataset) return ''\n\n    const total = dataset.data.reduce((sum, value) => sum + value, 0)\n    let currentAngle = -Math.PI / 2 // Start from top\n\n    const dataLabelsHtml = dataset.data.map((value, i) => {\n      const c = col(i)\n      const angle = (value / total) * 2 * Math.PI\n      const midAngle = currentAngle + angle / 2\n\n      const labelRadius = this.radius * 0.7\n      const x = this.centerX + labelRadius * Math.cos(midAngle)\n      const y = this.centerY + labelRadius * Math.sin(midAngle)\n\n      currentAngle += angle\n\n      return `<text class=\"dataLabel dataLabel-${i}\" x=\"${x}\" y=\"${y}\" fill=\"white\" text-anchor=\"middle\">${value}</text>`\n    }).join('')\n\n    return `<g class=\"dataLabels dataLabels-0\">${dataLabelsHtml}</g>`\n  }\n\n  drawGrids() {\n    return ''\n  }\n\n  drawXAxes() {\n    return ''\n  }\n\n  drawYAxes() {\n    return ''\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/ScatterChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class ScatterChart extends LineChart {\n  constructor(config) {\n    // Set default options for scatter chart\n    config.options = {\n      ...config.options,\n      pointStyle: config.options?.pointStyle || 'circle',\n      dataLabels: true\n    }\n    \n    super(config)\n  }\n\n  drawDatasets() {\n    // Hide all dataset lines for scatter chart\n    return ''\n  }\n\n  drawPoints() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDatasetsHidden) return ''\n\n    const pointsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const pointsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v)\n          \n          if (options.pointStyle === 'circle') {\n            return `<circle class=\"point point-${j}\" cx=\"${x}\" cy=\"${y}\" r=\"0.5\" fill=\"${c}\" />`\n          } else if (options.pointStyle === 'rect') {\n            return `<rect class=\"point point-${j}\" x=\"${x - 0.5}\" y=\"${y - 0.5}\" width=\"1\" height=\"1\" fill=\"${c}\" />`\n          }\n          return ''\n        }).join('')\n\n        return `<g class=\"points points-${i}\">${pointsItems}</g>`\n      })\n      .join('')\n\n    return pointsHtml\n  }\n\n  drawDataLabels() {\n    const { DW, PLB, config } = this\n    const { datasets } = config.data\n    const { options } = config\n\n    if (this.isDataLabelsHidden || !options?.dataLabels) return ''\n\n    const dataLabelsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const labelsItems = d.data.map((v, j) => {\n          const x = PLB.x + DW * j\n          const y = this.getY(v) - 2 // Position slightly above the point\n\n          return `<text class=\"dataLabel dataLabel-${j}\" x=\"${x}\" y=\"${y}\" fill=\"${c}\">${v}</text>`\n        }).join('')\n\n        return `<g class=\"dataLabels dataLabels-${i}\">${labelsItems}</g>`\n      })\n      .join('')\n\n    return dataLabelsHtml\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SmoothLineChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class SmoothLineChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => ({\n          x: PLB.x + DW * j,\n          y: this.getY(v)\n        }))\n\n        const path = this.createSmoothPath(points)\n\n        return `<path class=\"dataset dataset-${i}\" style=\"stroke:${c};fill:none;\" title=\"${d.label}\" d=\"${path}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createSmoothPath(points) {\n    if (points.length < 2) return ''\n    if (points.length === 2) {\n      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`\n    }\n\n    let path = `M ${points[0].x} ${points[0].y}`\n\n    for (let i = 1; i < points.length; i++) {\n      const prev = points[i - 1]\n      const curr = points[i]\n      const next = points[i + 1] || curr\n\n      // Calculate control points for smooth curve\n      const tension = 0.3\n      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension\n      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension\n      const cp2x = curr.x - (next.x - prev.x) * tension\n      const cp2y = curr.y - (next.y - prev.y) * tension\n\n      if (i === 1) {\n        // First curve, use quadratic\n        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      } else {\n        // Use cubic bezier for smooth curves\n        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`\n      }\n    }\n\n    return path\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/StepChart.js\nimport { LineChart } from './LineChart.js'\nimport { col } from './ChartTheme.js'\n\nexport class StepChart extends LineChart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = this.createStepPath(d.data)\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  createStepPath(data) {\n    const { DW, PLB } = this\n    const points = []\n\n    for (let j = 0; j < data.length; j++) {\n      const v = data[j]\n      const y = this.getY(v)\n      \n      if (j === 0) {\n        // First point - start from left edge with half width\n        const x1 = PLB.x\n        const x2 = PLB.x + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else if (j === data.length - 1) {\n        // Last point - end at right edge with half width\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      } else {\n        // Middle points - full width segments\n        const x1 = PLB.x + DW * j - DW / 2\n        const x2 = PLB.x + DW * j + DW / 2\n        points.push(`${x1},${y}`)\n        points.push(`${x2},${y}`)\n      }\n    }\n\n    return points.join(' ')\n  }\n}\n```"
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
          "text": "```index.js\nimport { data } from './assets/data.js'\nimport { Chart } from './common/Chart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#type').addEventListener('change', onConfigChange)\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#legends').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  document.querySelector('#dataLabels').addEventListener('change', createChart)\n  document.querySelector('#pointStyle').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function onConfigChange() {\n  const type = document.querySelector('#type').value\n  const dataLabelsCheckbox = document.querySelector('#dataLabels')\n  const axesCheckbox = document.querySelector('#axes')\n  const gridsCheckbox = document.querySelector('#grids')\n  const pointStyleSelect = document.querySelector('#pointStyle')\n  const datasetsSelect = document.querySelector('#datasets')\n  \n  // Disable dataLabels checkbox for scatter chart\n  if (type === 'scatter') {\n    dataLabelsCheckbox.disabled = true\n    dataLabelsCheckbox.checked = true\n  } else {\n    dataLabelsCheckbox.disabled = false\n  }\n  \n  // Disable axes, grids, pointStyle for pie chart and set datasets to single selection\n  if (type === 'pie') {\n    axesCheckbox.disabled = true\n    gridsCheckbox.disabled = true\n    pointStyleSelect.disabled = true\n    datasetsSelect.removeAttribute('multiple')\n    // Select only the first option\n    Array.from(datasetsSelect.options).forEach((option, index) => {\n      option.selected = index === 0\n    })\n  } else {\n    axesCheckbox.disabled = false\n    gridsCheckbox.disabled = false\n    pointStyleSelect.disabled = false\n    datasetsSelect.setAttribute('multiple', 'multiple')\n  }\n  \n  await createChart()\n}\n\nasync function createChart() {\n  const type = document.querySelector('#type').value || 'line'\n  const axes = document.querySelector('#axes').checked\n  const grids = document.querySelector('#grids').checked\n  const legends = document.querySelector('#legends').checked\n  const dataLabels = document.querySelector('#dataLabels').checked\n  const pointStyle = document.querySelector('#pointStyle').value\n  \n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)\n  \n  const filteredDatasets = data.datasets.filter(dataset => selectedDatasets.includes(dataset.label))\n  \n  const config = {\n    type: type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets\n    },\n    options: {\n      axes: axes,\n      grids: grids,\n      legends: legends,\n      dataLabels: dataLabels,\n      pointStyle: pointStyle\n    }\n  }\n  \n  const chart = await Chart.create(config)\n  chart.draw()\n  \n  const chartContainer = document.querySelector('#chart')\n  chartContainer.innerHTML = ''\n  chartContainer.appendChild(chart.svg)\n}\n```"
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
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/AreaChart.js,common/BarChart.js,common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/DoughnutChart.js,common/LineChart.js,common/PieChart.js,common/ScatterChart.js,common/SmoothLineChart.js,common/StepChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 17\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec test/task-15.spec test/task-16.spec test/task-17.spec \nRunning 86 tests using 6 workers\n  1) [chromium] › test/task-17.spec.js:28:1 › DoughnutChart | pies ─────────────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('svg.chart.doughnut')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('svg.chart.doughnut')\n      25 |   await page.locator('#type').selectOption({ value: 'doughnut' })\n      26 |   await page.waitForTimeout(TO)\n    > 27 |   await expect(page.locator('svg.chart.doughnut')).toBeAttached()\n         |                                                    ^\n      28 | })\n      29 |\n      30 | test('DoughnutChart | pies', async ({ page }) => {\n        at ./task-17.spec.js:27:52\n    Error Context: test-results/task-17-DoughnutChart-pies-chromium/error-context.md\n  2) [chromium] › test/task-17.spec.js:37:1 › DoughnutChart | sector colors ────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('svg.chart.doughnut')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('svg.chart.doughnut')\n      25 |   await page.locator('#type').selectOption({ value: 'doughnut' })\n      26 |   await page.waitForTimeout(TO)\n    > 27 |   await expect(page.locator('svg.chart.doughnut')).toBeAttached()\n         |                                                    ^\n      28 | })\n      29 |\n      30 | test('DoughnutChart | pies', async ({ page }) => {\n        at ./task-17.spec.js:27:52\n    Error Context: test-results/task-17-DoughnutChart-sector-colors-chromium/error-context.md\n  3) [chromium] › test/task-17.spec.js:48:1 › DoughnutChart | central hole ─────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('svg.chart.doughnut')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('svg.chart.doughnut')\n      25 |   await page.locator('#type').selectOption({ value: 'doughnut' })\n      26 |   await page.waitForTimeout(TO)\n    > 27 |   await expect(page.locator('svg.chart.doughnut')).toBeAttached()\n         |                                                    ^\n      28 | })\n      29 |\n      30 | test('DoughnutChart | pies', async ({ page }) => {\n        at ./task-17.spec.js:27:52\n    Error Context: test-results/task-17-DoughnutChart-central-hole-chromium/error-context.md\n  4) [chromium] › test/task-17.spec.js:61:1 › DoughnutChart | sector layout ────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('svg.chart.doughnut')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('svg.chart.doughnut')\n      25 |   await page.locator('#type').selectOption({ value: 'doughnut' })\n      26 |   await page.waitForTimeout(TO)\n    > 27 |   await expect(page.locator('svg.chart.doughnut')).toBeAttached()\n         |                                                    ^\n      28 | })\n      29 |\n      30 | test('DoughnutChart | pies', async ({ page }) => {\n        at ./task-17.spec.js:27:52\n    Error Context: test-results/task-17-DoughnutChart-sector-layout-chromium/error-context.md\n  5) [chromium] › test/task-17.spec.js:75:1 › DoughnutChart | checkboxes & #datasets ───────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('svg.chart.doughnut')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('svg.chart.doughnut')\n      25 |   await page.locator('#type').selectOption({ value: 'doughnut' })\n      26 |   await page.waitForTimeout(TO)\n    > 27 |   await expect(page.locator('svg.chart.doughnut')).toBeAttached()\n         |                                                    ^\n      28 | })\n      29 |\n      30 | test('DoughnutChart | pies', async ({ page }) => {\n        at ./task-17.spec.js:27:52\n    Error Context: test-results/task-17-DoughnutChart-checkboxes-datasets-chromium/error-context.md\n  5 failed\n    [chromium] › test/task-17.spec.js:28:1 › DoughnutChart | pies ──────────────────────────────────\n    [chromium] › test/task-17.spec.js:37:1 › DoughnutChart | sector colors ─────────────────────────\n    [chromium] › test/task-17.spec.js:48:1 › DoughnutChart | central hole ──────────────────────────\n    [chromium] › test/task-17.spec.js:61:1 › DoughnutChart | sector layout ─────────────────────────\n    [chromium] › test/task-17.spec.js:75:1 › DoughnutChart | checkboxes & #datasets ────────────────\n  81 passed (9.2s)"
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
import { col } from './ChartTheme.js'

export class AreaChart extends LineChart {
  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawXAxes()} 
      ${this.drawYAxes()} 
      ${this.drawGrids()} 
      ${this.drawAreas()}
      ${this.drawDatasets()}
      ${this.drawPoints()}
      ${this.drawDataLabels()}
      <g class="tooltips hidden">
        <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" />
      </g>
    `

    this.onAfterDraw()
  }

  drawAreas() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const areasHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = []
        
        // Add bottom-left point
        points.push(`${PLB.x},${PLB.y}`)
        
        // Add all data points
        d.data.forEach((v, j) => {
          points.push(`${PLB.x + DW * j},${this.getY(v)}`)
        })
        
        // Add bottom-right point
        points.push(`${PLB.x + DW * (d.data.length - 1)},${PLB.y}`)

        return `<polygon class="area area-${i}" style="fill:${c};" points="${points.join(' ')}" />`
      })
      .join('')

    return `<g class="areas">${areasHtml}</g>`
  }
}
```

```javascript
common/BarChart.js
import { Chart } from './Chart.js'
import { col } from './ChartTheme.js'

export class BarChart extends Chart {
  constructor(config) {
    super(config)
    
    // Override grid and width calculations for bar chart
    this.GRID_X = this.LEN // One more grid line than LineChart
    this.DW = (this.W - this.PAD.l - this.PAD.r) / this.LEN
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
      <g class="tooltips hidden">
        <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" />
      </g>
    `

    this.onAfterDraw()
  }

  onAfterDraw() {
    super.onAfterDraw()
    this.setupTooltips()
  }

  setupTooltips() {
    const svg = this.svg
    const tooltipsGroup = svg.querySelector('.tooltips')
    const grids = svg.querySelectorAll('.grid-x')
    
    if (!tooltipsGroup) return

    svg.addEventListener('mousemove', (e) => {
      const rect = svg.getBoundingClientRect()
      const x = ((e.clientX - rect.left) / rect.width) * 100
      const y = ((e.clientY - rect.top) / rect.height) * 70

      // Check if mouse is in datasets area
      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {
        tooltipsGroup.classList.add('hidden')
        grids.forEach(grid => grid.classList.remove('selected'))
        return
      }

      // Find closest grid-x
      let closestGrid = null
      let minDistance = Infinity
      let closestIndex = -1

      grids.forEach((grid, index) => {
        grid.classList.remove('selected')
        const gridX = this.PLB.x + this.DW * index
        const distance = Math.abs(x - gridX)
        if (distance < minDistance) {
          minDistance = distance
          closestGrid = grid
          closestIndex = index
        }
      })

      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {
        closestGrid.classList.add('selected')
        
        // Show tooltip
        tooltipsGroup.classList.remove('hidden')
        
        // Generate tooltip content
        const label = this.config.data.labels[closestIndex]
        const datasets = this.config.data.datasets
        
        let tooltipContent = `<text x="0" y="0" class="tooltip-label" font-weight="bold">${label}</text>`
        datasets.forEach((dataset, i) => {
          const color = col(i)
          const value = dataset.data[closestIndex]
          tooltipContent += `<text x="0" y="${(i + 1) * 3}" fill="${color}" class="tooltip-item">${dataset.label}: ${value}</text>`
        })

        // Position tooltip
        const tooltipX = Math.min(x + 2, 85)
        const tooltipY = Math.max(y - 5, 5)
        
        // Update tooltip background size
        const bgRect = tooltipsGroup.querySelector('.bg')
        bgRect.setAttribute('x', tooltipX - 1)
        bgRect.setAttribute('y', tooltipY - 2)
        bgRect.setAttribute('width', 15)
        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)

        // Update tooltip content
        tooltipsGroup.innerHTML = `
          <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" 
                x="${tooltipX - 1}" y="${tooltipY - 2}" 
                width="15" height="${(datasets.length + 1) * 3 + 2}" />
          <g transform="translate(${tooltipX}, ${tooltipY})">
            ${tooltipContent}
          </g>
        `
      }
    })

    svg.addEventListener('mouseleave', () => {
      tooltipsGroup.classList.add('hidden')
      grids.forEach(grid => grid.classList.remove('selected'))
    })
  }

  drawGrids() {
    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this

    if (this.isGridsHidden) return ''

    const gridXs = Array.from({ length: GRID_X + 1 }, (_, i) => {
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

    const xLabels = labels
      .map((label, i) => 
        `<text class="label label-${i}" x="${PLB.x + DW * i + DW / 2}" y="${H - PAD.b / 2}" text-anchor="middle">${label}</text>`
      )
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
    const { datasets, labels } = config.data

    if (this.isDatasetsHidden) return ''

    const datasetCount = datasets.length
    const barWidth = DW / datasetCount * 0.8 // 80% of available space
    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)

    const datasetsHtml = datasets
      .map((d, datasetIndex) => {
        const c = col(datasetIndex)
        const barsHtml = d.data.map((v, j) => {
          const columnX = PLB.x + DW * j
          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex
          const barY = this.getY(v)
          const barHeight = PLB.y - barY

          return `<rect class="bar bar-${j}" x="${barX}" y="${barY}" width="${barWidth}" height="${barHeight}" fill="${c}" />`
        }).join('')

        return `<g class="dataset dataset-${datasetIndex}">${barsHtml}</g>`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  drawPoints() {
    return ''
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const datasetCount = datasets.length
    const barWidth = DW / datasetCount * 0.8
    const barGap = DW / datasetCount * 0.2 / (datasetCount + 1)

    const dataLabelsHtml = datasets
      .map((d, datasetIndex) => {
        const c = col(datasetIndex)
        const labelsItems = d.data.map((v, j) => {
          const columnX = PLB.x + DW * j
          const barX = columnX + barGap + (barWidth + barGap) * datasetIndex
          const x = barX + barWidth / 2
          const y = this.getY(v) - 1

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}" text-anchor="middle">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${datasetIndex}">${labelsItems}</g>`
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
    this.setupLegendInteractions()
    // this.debug()
  }

  setupLegendInteractions() {
    const legends = this.svg.querySelectorAll('.legend')
    
    legends.forEach((legend, index) => {
      legend.addEventListener('click', () => {
        const isHidden = legend.classList.contains(this.HIDDEN)
        
        if (isHidden) {
          legend.classList.remove(this.HIDDEN)
        } else {
          legend.classList.add(this.HIDDEN)
        }
        
        // Toggle corresponding dataset elements
        const dataset = this.svg.querySelector(`.dataset-${index}`)
        const points = this.svg.querySelector(`.points-${index}`)
        const dataLabels = this.svg.querySelector(`.dataLabels-${index}`)
        const area = this.svg.querySelector(`.area-${index}`)
        
        if (dataset) {
          if (isHidden) {
            dataset.classList.remove(this.HIDDEN)
          } else {
            dataset.classList.add(this.HIDDEN)
          }
        }
        
        if (points) {
          if (isHidden) {
            points.classList.remove(this.HIDDEN)
          } else {
            points.classList.add(this.HIDDEN)
          }
        }
        
        if (dataLabels) {
          if (isHidden) {
            dataLabels.classList.remove(this.HIDDEN)
          } else {
            dataLabels.classList.add(this.HIDDEN)
          }
        }
        
        if (area) {
          if (isHidden) {
            area.classList.remove(this.HIDDEN)
          } else {
            area.classList.add(this.HIDDEN)
          }
        }
      })
    })
  }

  drawLegends() {
    const { config } = this
    const { datasets } = config.data

    if (this.isLegendsHidden) return ''

    const legendsHtml = datasets
      .map((dataset, i) => {
        const c = col(i)
        const x = 2 + i * 20
        const y = 4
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

  .areas {
    .area {
      opacity: 0.5;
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
    .bg {
      fill: white;
      stroke: #ccc;
      stroke-width: 0.2;
    }

    text {
      font-size: 2px;
    }

    .tooltip-label {
      font-weight: bold;
    }

    .tooltip-item {
      font-size: 1.8px;
    }

    &.hidden {
      display: none;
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
import { col } from './ChartTheme.js'

export class DoughnutChart extends PieChart {
  constructor(config) {
    super(config)
    
    // Adjust radius for doughnut chart
    this.innerRadius = this.radius * 0.5 // Inner circle radius
  }

  drawDatasets() {
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    // For doughnut chart, we only use the first dataset
    const dataset = datasets[0]
    if (!dataset) return ''

    const total = dataset.data.reduce((sum, value) => sum + value, 0)
    let currentAngle = -Math.PI / 2 // Start from top

    const sectorsHtml = dataset.data.map((value, i) => {
      const c = col(i)
      const angle = (value / total) * 2 * Math.PI
      const endAngle = currentAngle + angle

      // Outer arc points
      const x1 = this.centerX + this.radius * Math.cos(currentAngle)
      const y1 = this.centerY + this.radius * Math.sin(currentAngle)
      const x2 = this.centerX + this.radius * Math.cos(endAngle)
      const y2 = this.centerY + this.radius * Math.sin(endAngle)

      // Inner arc points
      const x3 = this.centerX + this.innerRadius * Math.cos(endAngle)
      const y3 = this.centerY + this.innerRadius * Math.sin(endAngle)
      const x4 = this.centerX + this.innerRadius * Math.cos(currentAngle)
      const y4 = this.centerY + this.innerRadius * Math.sin(currentAngle)

      const largeArcFlag = angle > Math.PI ? 1 : 0

      const pathData = [
        `M ${x1} ${y1}`,
        `A ${this.radius} ${this.radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,
        `L ${x3} ${y3}`,
        `A ${this.innerRadius} ${this.innerRadius} 0 ${largeArcFlag} 0 ${x4} ${y4}`,
        'Z'
      ].join(' ')

      currentAngle = endAngle

      return `<path class="sector sector-${i}" fill="${c}" d="${pathData}" />`
    }).join('')

    // Add the central mask circle
    const maskCircle = `<circle cx="${this.centerX}" cy="${this.centerY}" r="${this.innerRadius}" fill="white" mask="url(#circleMask)" />`

    return `<g class="datasets"><g class="dataset dataset-0">${sectorsHtml}${maskCircle}</g></g>`
  }

  drawDataLabels() {
    const { datasets } = this.config.data
    const { options } = this.config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    // For doughnut chart, we only use the first dataset
    const dataset = datasets[0]
    if (!dataset) return ''

    const total = dataset.data.reduce((sum, value) => sum + value, 0)
    let currentAngle = -Math.PI / 2 // Start from top

    const dataLabelsHtml = dataset.data.map((value, i) => {
      const c = col(i)
      const angle = (value / total) * 2 * Math.PI
      const midAngle = currentAngle + angle / 2

      // Position labels in the middle of the ring
      const labelRadius = (this.radius + this.innerRadius) / 2
      const x = this.centerX + labelRadius * Math.cos(midAngle)
      const y = this.centerY + labelRadius * Math.sin(midAngle)

      currentAngle += angle

      return `<text class="dataLabel dataLabel-${i}" x="${x}" y="${y}" fill="white" text-anchor="middle">${value}</text>`
    }).join('')

    return `<g class="dataLabels dataLabels-0">${dataLabelsHtml}</g>`
  }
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
    const { options } = config

    if (this.isDatasetsHidden || !options?.pointStyle) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 2 // Position slightly above the point

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelsItems}</g>`
      })
      .join('')

    return dataLabelsHtml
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
      <g class="tooltips hidden">
        <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" />
      </g>
    `

    this.onAfterDraw()
  }

  onAfterDraw() {
    super.onAfterDraw()
    this.setupTooltips()
  }

  setupTooltips() {
    const svg = this.svg
    const tooltipsGroup = svg.querySelector('.tooltips')
    const grids = svg.querySelectorAll('.grid-x')
    
    if (!tooltipsGroup) return

    svg.addEventListener('mousemove', (e) => {
      const rect = svg.getBoundingClientRect()
      const x = ((e.clientX - rect.left) / rect.width) * 100
      const y = ((e.clientY - rect.top) / rect.height) * 70

      // Check if mouse is in datasets area
      if (x < this.PLB.x || x > this.PRB.x || y < this.PLT.y || y > this.PLB.y) {
        tooltipsGroup.classList.add('hidden')
        grids.forEach(grid => grid.classList.remove('selected'))
        return
      }

      // Find closest grid-x
      let closestGrid = null
      let minDistance = Infinity
      let closestIndex = -1

      grids.forEach((grid, index) => {
        grid.classList.remove('selected')
        const gridX = this.PLB.x + this.DW * index
        const distance = Math.abs(x - gridX)
        if (distance < minDistance) {
          minDistance = distance
          closestGrid = grid
          closestIndex = index
        }
      })

      if (closestGrid && closestIndex >= 0 && closestIndex < this.config.data.labels.length) {
        closestGrid.classList.add('selected')
        
        // Show tooltip
        tooltipsGroup.classList.remove('hidden')
        
        // Generate tooltip content
        const label = this.config.data.labels[closestIndex]
        const datasets = this.config.data.datasets
        
        let tooltipContent = `<text x="0" y="0" class="tooltip-label" font-weight="bold">${label}</text>`
        datasets.forEach((dataset, i) => {
          const color = col(i)
          const value = dataset.data[closestIndex]
          tooltipContent += `<text x="0" y="${(i + 1) * 3}" fill="${color}" class="tooltip-item">${dataset.label}: ${value}</text>`
        })

        // Position tooltip
        const tooltipX = Math.min(x + 2, 85)
        const tooltipY = Math.max(y - 5, 5)
        
        // Update tooltip background size
        const bgRect = tooltipsGroup.querySelector('.bg')
        bgRect.setAttribute('x', tooltipX - 1)
        bgRect.setAttribute('y', tooltipY - 2)
        bgRect.setAttribute('width', 15)
        bgRect.setAttribute('height', (datasets.length + 1) * 3 + 2)

        // Update tooltip content
        tooltipsGroup.innerHTML = `
          <rect class="bg" fill="white" stroke="#ccc" stroke-width="0.2" rx="1" 
                x="${tooltipX - 1}" y="${tooltipY - 2}" 
                width="15" height="${(datasets.length + 1) * 3 + 2}" />
          <g transform="translate(${tooltipX}, ${tooltipY})">
            ${tooltipContent}
          </g>
        `
      }
    })

    svg.addEventListener('mouseleave', () => {
      tooltipsGroup.classList.add('hidden')
      grids.forEach(grid => grid.classList.remove('selected'))
    })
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
import { col } from './ChartTheme.js'

export class PieChart extends Chart {
  constructor(config) {
    super(config)
    
    // Calculate center and radius for pie chart
    const availableWidth = this.W - this.PAD.l - this.PAD.r
    const availableHeight = this.H - this.PAD.t - this.PAD.b
    const size = Math.min(availableWidth, availableHeight)
    
    this.centerX = this.W / 2
    this.centerY = (this.H + this.PAD.t - this.PAD.b) / 2
    this.radius = size / 2 * 0.8 // 80% of available space
  }

  draw() {
    this.onBeforeDraw()

    this.svg.innerHTML = `
      ${this.drawLegends()} 
      ${this.drawDatasets()}
      ${this.drawDataLabels()}
    `

    this.onAfterDraw()
  }

  drawDatasets() {
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    // For pie chart, we only use the first dataset
    const dataset = datasets[0]
    if (!dataset) return ''

    const total = dataset.data.reduce((sum, value) => sum + value, 0)
    let currentAngle = -Math.PI / 2 // Start from top

    const sectorsHtml = dataset.data.map((value, i) => {
      const c = col(i)
      const angle = (value / total) * 2 * Math.PI
      const endAngle = currentAngle + angle

      const x1 = this.centerX + this.radius * Math.cos(currentAngle)
      const y1 = this.centerY + this.radius * Math.sin(currentAngle)
      const x2 = this.centerX + this.radius * Math.cos(endAngle)
      const y2 = this.centerY + this.radius * Math.sin(endAngle)

      const largeArcFlag = angle > Math.PI ? 1 : 0

      const pathData = [
        `M ${this.centerX} ${this.centerY}`,
        `L ${x1} ${y1}`,
        `A ${this.radius} ${this.radius} 0 ${largeArcFlag} 1 ${x2} ${y2}`,
        'Z'
      ].join(' ')

      currentAngle = endAngle

      return `<path class="sector sector-${i}" fill="${c}" d="${pathData}" />`
    }).join('')

    return `<g class="datasets"><g class="dataset dataset-0">${sectorsHtml}</g></g>`
  }

  drawDataLabels() {
    const { datasets } = this.config.data
    const { options } = this.config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    // For pie chart, we only use the first dataset
    const dataset = datasets[0]
    if (!dataset) return ''

    const total = dataset.data.reduce((sum, value) => sum + value, 0)
    let currentAngle = -Math.PI / 2 // Start from top

    const dataLabelsHtml = dataset.data.map((value, i) => {
      const c = col(i)
      const angle = (value / total) * 2 * Math.PI
      const midAngle = currentAngle + angle / 2

      const labelRadius = this.radius * 0.7
      const x = this.centerX + labelRadius * Math.cos(midAngle)
      const y = this.centerY + labelRadius * Math.sin(midAngle)

      currentAngle += angle

      return `<text class="dataLabel dataLabel-${i}" x="${x}" y="${y}" fill="white" text-anchor="middle">${value}</text>`
    }).join('')

    return `<g class="dataLabels dataLabels-0">${dataLabelsHtml}</g>`
  }

  drawGrids() {
    return ''
  }

  drawXAxes() {
    return ''
  }

  drawYAxes() {
    return ''
  }
}
```

```javascript
common/ScatterChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme.js'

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

  drawPoints() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDatasetsHidden) return ''

    const pointsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const pointsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v)
          
          if (options.pointStyle === 'circle') {
            return `<circle class="point point-${j}" cx="${x}" cy="${y}" r="0.5" fill="${c}" />`
          } else if (options.pointStyle === 'rect') {
            return `<rect class="point point-${j}" x="${x - 0.5}" y="${y - 0.5}" width="1" height="1" fill="${c}" />`
          }
          return ''
        }).join('')

        return `<g class="points points-${i}">${pointsItems}</g>`
      })
      .join('')

    return pointsHtml
  }

  drawDataLabels() {
    const { DW, PLB, config } = this
    const { datasets } = config.data
    const { options } = config

    if (this.isDataLabelsHidden || !options?.dataLabels) return ''

    const dataLabelsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const labelsItems = d.data.map((v, j) => {
          const x = PLB.x + DW * j
          const y = this.getY(v) - 2 // Position slightly above the point

          return `<text class="dataLabel dataLabel-${j}" x="${x}" y="${y}" fill="${c}">${v}</text>`
        }).join('')

        return `<g class="dataLabels dataLabels-${i}">${labelsItems}</g>`
      })
      .join('')

    return dataLabelsHtml
  }
}
```

```javascript
common/SmoothLineChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme.js'

export class SmoothLineChart extends LineChart {
  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = d.data.map((v, j) => ({
          x: PLB.x + DW * j,
          y: this.getY(v)
        }))

        const path = this.createSmoothPath(points)

        return `<path class="dataset dataset-${i}" style="stroke:${c};fill:none;" title="${d.label}" d="${path}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createSmoothPath(points) {
    if (points.length < 2) return ''
    if (points.length === 2) {
      return `M ${points[0].x} ${points[0].y} L ${points[1].x} ${points[1].y}`
    }

    let path = `M ${points[0].x} ${points[0].y}`

    for (let i = 1; i < points.length; i++) {
      const prev = points[i - 1]
      const curr = points[i]
      const next = points[i + 1] || curr

      // Calculate control points for smooth curve
      const tension = 0.3
      const cp1x = prev.x + (curr.x - (points[i - 2] || prev).x) * tension
      const cp1y = prev.y + (curr.y - (points[i - 2] || prev).y) * tension
      const cp2x = curr.x - (next.x - prev.x) * tension
      const cp2y = curr.y - (next.y - prev.y) * tension

      if (i === 1) {
        // First curve, use quadratic
        path += ` Q ${cp2x} ${cp2y} ${curr.x} ${curr.y}`
      } else {
        // Use cubic bezier for smooth curves
        path += ` C ${cp1x} ${cp1y} ${cp2x} ${cp2y} ${curr.x} ${curr.y}`
      }
    }

    return path
  }
}
```

```javascript
common/StepChart.js
import { LineChart } from './LineChart.js'
import { col } from './ChartTheme.js'

export class StepChart extends LineChart {
  drawDatasets() {
    const { DW, PLB } = this
    const { datasets } = this.config.data

    if (this.isDatasetsHidden) return ''

    const datasetsHtml = datasets
      .map((d, i) => {
        const c = col(i)
        const points = this.createStepPath(d.data)

        return `<polyline class="dataset dataset-${i}" style="stroke:${c};" title="${d.label}" points="${points}" />`
      })
      .join('')

    return `<g class="datasets">${datasetsHtml}</g>`
  }

  createStepPath(data) {
    const { DW, PLB } = this
    const points = []

    for (let j = 0; j < data.length; j++) {
      const v = data[j]
      const y = this.getY(v)
      
      if (j === 0) {
        // First point - start from left edge with half width
        const x1 = PLB.x
        const x2 = PLB.x + DW / 2
        points.push(`${x1},${y}`)
        points.push(`${x2},${y}`)
      } else if (j === data.length - 1) {
        // Last point - end at right edge with half width
        const x1 = PLB.x + DW * j - DW / 2
        const x2 = PLB.x + DW * j
        points.push(`${x1},${y}`)
        points.push(`${x2},${y}`)
      } else {
        // Middle points - full width segments
        const x1 = PLB.x + DW * j - DW / 2
        const x2 = PLB.x + DW * j + DW / 2
        points.push(`${x1},${y}`)
        points.push(`${x2},${y}`)
      }
    }

    return points.join(' ')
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
  document.querySelector('#type').addEventListener('change', onConfigChange)
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#legends').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  document.querySelector('#dataLabels').addEventListener('change', createChart)
  document.querySelector('#pointStyle').addEventListener('change', createChart)
  await createChart()
})

async function onConfigChange() {
  const type = document.querySelector('#type').value
  const dataLabelsCheckbox = document.querySelector('#dataLabels')
  const axesCheckbox = document.querySelector('#axes')
  const gridsCheckbox = document.querySelector('#grids')
  const pointStyleSelect = document.querySelector('#pointStyle')
  const datasetsSelect = document.querySelector('#datasets')
  
  // Disable dataLabels checkbox for scatter chart
  if (type === 'scatter') {
    dataLabelsCheckbox.disabled = true
    dataLabelsCheckbox.checked = true
  } else {
    dataLabelsCheckbox.disabled = false
  }
  
  // Disable axes, grids, pointStyle for pie and doughnut charts and set datasets to single selection
  if (type === 'pie' || type === 'doughnut') {
    axesCheckbox.disabled = true
    gridsCheckbox.disabled = true
    pointStyleSelect.disabled = true
    datasetsSelect.removeAttribute('multiple')
    // Select only the first option
    Array.from(datasetsSelect.options).forEach((option, index) => {
      option.selected = index === 0
    })
  } else {
    axesCheckbox.disabled = false
    gridsCheckbox.disabled = false
    pointStyleSelect.disabled = false
    datasetsSelect.setAttribute('multiple', 'multiple')
  }
  
  await createChart()
}

async function createChart() {
  const type = document.querySelector('#type').value || 'line'
  const axes = document.querySelector('#axes').checked
  const grids = document.querySelector('#grids').checked
  const legends = document.querySelector('#legends').checked
  const dataLabels = document.querySelector('#dataLabels').checked
  const pointStyle = document.querySelector('#pointStyle').value
  
  const datasetsSelect = document.querySelector('#datasets')
  const selectedDatasets = Array.from(datasetsSelect.selectedOptions).map(option => option.value)
  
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
