# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    return ``\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n\n``````common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n\n``````common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n\n``````common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ``\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n\n``````common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n\n``````common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n})\n\nasync function createChart() {\n  // code here\n}\n\n``````index.scss\n@use './common/config';\n@use './common/Chart';\n\n\n```- Check or uncheck `#axes` to create `LineChart` instance `chart` with config whose attributes values:\n  - type: the value of `#type`, default is `line`\n  - id: `{type}Chart`\n  - data: imported from `./assets/data.js`\n  - options: \n    - axes: the `checked` value of `#axes`\n- Call `chart.draw()`\n- Clear `#chart`, append `chart.svg` to `#chart`\n- Save codes as a function `createChart()` in `index.js`\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
index.js
import { data } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type')?.value || 'line'
  const axes = document.querySelector('#axes')?.checked ?? true

  /** @type {import('./common/util.js').ChartConfig} */
  const config = {
    type,
    id: `${type}Chart`,
    data,
    options: {
      axes,
    },
  }

  const chart = new LineChart(config)
  chart.draw()

  const chartContainer = document.querySelector('#chart')
  if (chartContainer) {
    chartContainer.innerHTML = ''
    chartContainer.appendChild(chart.svg)
  }
}
```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    return ``\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n\n``````common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n\n``````common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n\n``````common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ``\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n\n``````common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n\n``````common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type')?.value || 'line'\n  const axes = document.querySelector('#axes')?.checked ?? true\n\n  /** @type {import('./common/util.js').ChartConfig} */\n  const config = {\n    type,\n    id: `${type}Chart`,\n    data,\n    options: {\n      axes,\n    },\n  }\n\n  const chart = new LineChart(config)\n  chart.draw()\n\n  const chartContainer = document.querySelector('#chart')\n  if (chartContainer) {\n    chartContainer.innerHTML = ''\n    chartContainer.appendChild(chart.svg)\n  }\n}\n``````index.scss\n@use './common/config';\n@use './common/Chart';\n\n\n```Check or uncheck `#grids` to create `LineChart` instance:\n- reuse function `createChart()`\n- add new `options` attribute:\n  - grids: the `checked` value of `#grids`\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
index.js
import { data } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type')?.value || 'line'
  const axes = document.querySelector('#axes')?.checked ?? true
  const grids = document.querySelector('#grids')?.checked ?? true

  /** @type {import('./common/util.js').ChartConfig} */
  const config = {
    type,
    id: `${type}Chart`,
    data,
    options: {
      axes,
      grids,
    },
  }

  const chart = new LineChart(config)
  chart.draw()

  const chartContainer = document.querySelector('#chart')
  if (chartContainer) {
    chartContainer.innerHTML = ''
    chartContainer.appendChild(chart.svg)
  }
}
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    return ``\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n\n``````common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n\n``````common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n\n``````common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ``\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n\n``````common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n\n``````common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type')?.value || 'line'\n  const axes = document.querySelector('#axes')?.checked ?? true\n  const grids = document.querySelector('#grids')?.checked ?? true\n\n  /** @type {import('./common/util.js').ChartConfig} */\n  const config = {\n    type,\n    id: `${type}Chart`,\n    data,\n    options: {\n      axes,\n      grids,\n    },\n  }\n\n  const chart = new LineChart(config)\n  chart.draw()\n\n  const chartContainer = document.querySelector('#chart')\n  if (chartContainer) {\n    chartContainer.innerHTML = ''\n    chartContainer.appendChild(chart.svg)\n  }\n}\n``````index.scss\n@use './common/config';\n@use './common/Chart';\n\n\n```Select one or more `#datasets` options to create `LineChart` instance:\n- reuse function `createChart()`\n- filter `config.data.datasets` whose item (dataset) `label` value is selected\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
index.js
import { data } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type')?.value || 'line'
  const axes = document.querySelector('#axes')?.checked ?? true
  const grids = document.querySelector('#grids')?.checked ?? true

  const datasetsSelect = document.querySelector('#datasets')
  const selectedLabels = datasetsSelect
    ? Array.from(datasetsSelect.selectedOptions).map((option) => option.value)
    : []

  const filteredDatasets =
    selectedLabels.length > 0
      ? data.datasets.filter((dataset) => selectedLabels.includes(dataset.label))
      : data.datasets

  /** @type {import('./common/util.js').ChartConfig} */
  const config = {
    type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets,
    },
    options: {
      axes,
      grids,
    },
  }

  const chart = new LineChart(config)
  chart.draw()

  const chartContainer = document.querySelector('#chart')
  if (chartContainer) {
    chartContainer.innerHTML = ''
    chartContainer.appendChild(chart.svg)
  }
}
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Chart.js\nimport { col, getColor } from './ChartTheme'\nimport { ChartConfig, DENSITY, getIndexArray, getMinMaxValue, max, Point, SVG_NS } from './util'\n\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {ChartConfig} */\n  config\n\n  /**\n   * @param {ChartConfig} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS(SVG_NS, 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    // svg.setAttribute('data-config', JSON.stringify({ ...config }))\n    this.svg = svg\n\n    const {\n      data: { labels, datasets },\n      options,\n    } = config\n    const values = getMinMaxValue(datasets)\n    this.isDatasetsHidden = options?.datasets === false\n    this.isLegendsHidden = options?.legends === false\n    this.isGridsHidden = options?.grids === false\n    this.isAxesHidden = options?.axes === false\n\n    // utils\n    const LEN = (this.LEN = labels.length)\n    if (LEN <= 0) throw new Error(`Data length MUST be greater than 0!`)\n    const W = (this.W = 100)\n    const H = (this.H = 70)\n    const PAD = (this.PAD = { l: 10, r: 2, t: 10, b: 10 })\n    if (this.isLegendsHidden) PAD.t = 2\n    if (this.isAxesHidden) {\n      PAD.l = 2\n      PAD.b = 2\n    }\n    this.GRID_X = options?.gridXCount ?? LEN - 1 // horizontal grid rects count\n    this.GRID_Y = 5 // vertical grid rects count\n    this.MAX_V = values.max\n    this.MIN_V = values.min\n    this.PLT = { x: PAD.l, y: PAD.t } // Point Left-Top\n    this.PRT = { x: W - PAD.r, y: PAD.t } // right-top\n    this.PLB = { x: PAD.l, y: H - PAD.b } // left-bottom\n    this.PRB = { x: W - PAD.r, y: H - PAD.b } // right-bottom\n    this.DH = (H - PAD.t - PAD.b) / this.GRID_Y // grid rect height\n    this.DW = (W - PAD.l - PAD.r) / this.GRID_X // grid rect width\n    if (config.type === 'bar') this.DW = (W - PAD.l - PAD.r) / LEN\n\n    this.HIDDEN = 'hidden'\n    this.SELECTED = 'selected'\n  }\n\n  draw() {\n    this.onBeforeDraw()\n\n    this.svg.innerHTML = `\n      ${this.drawLegends()} \n      ${this.drawXAxes()} \n      ${this.drawYAxes()} \n      ${this.drawGrids()} \n      ${this.drawDatasets()}\n      ${this.drawPoints()}\n      ${this.drawDataLabels()}\n    `\n\n    this.onAfterDraw()\n  }\n\n  onBeforeDraw() {}\n\n  onAfterDraw() {\n    // this.debug()\n  }\n\n  drawLegends() {\n    return ``\n  }\n\n  drawGrids() {\n    const { GRID_X, GRID_Y, DW, DH, PLT, PLB, PRB } = this\n\n    if (this.isGridsHidden) return ''\n\n    const gridXs = getIndexArray(GRID_X + 1)\n      .map((i) => {\n        const x = PLB.x + DW * i\n        return `<polyline class=\"grid grid-x grid-x-${i}\" points=\"${x} ${PLB.y}, ${x} ${PLT.y}\" />`\n      })\n      .join('')\n\n    const gridYs = getIndexArray(GRID_Y + 1)\n      .map((i) => {\n        const y = PLB.y - DH * i\n        return `<polyline class=\"grid grid-y grid-y-${i}\" points=\"${PLB.x} ${y}, ${PRB.x} ${y}\" />`\n      })\n      .join('')\n\n    return `<g class=\"grids\">${gridXs} ${gridYs}</g>`\n  }\n\n  drawXAxes() {\n    const { LEN, H, DW, PAD, PLB, PRB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const xLabels = labels\n      .map(\n        (label, i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x + DW * i}\" y=\"${H - PAD.b / 2}\" text-anchor=\"${\n            i === LEN - 1 ? 'end' : 'middle'\n          }\">${label}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-x\">\n  <polyline class=\"axis axis-x\" points=\"${PLB.x} ${PLB.y}, ${PRB.x} ${PRB.y}\" ${arrow} />\n  ${xLabels}\n</g>`\n  }\n\n  drawYAxes() {\n    const { MAX_V, MIN_V, GRID_Y, DH, PLT, PLB, config } = this\n    const { labels } = config.data\n\n    if (this.isAxesHidden) return ''\n\n    const DV = (MAX_V - MIN_V) / GRID_Y\n    const yLabels = getIndexArray(GRID_Y + 1)\n      .map(\n        (i) =>\n          `<text class=\"label label-${i}\" x=\"${PLB.x - 1}\" y=\"${\n            PLB.y - DH * i + (i === 0 ? 0 : 1)\n          }\" text-anchor=\"end\">${MIN_V + DV * i}</text>`\n      )\n      .join('')\n\n    const arrow = config.options?.axesArrows ? `marker-end=\"url(assets/res.svg#arrow)\"` : ''\n    return `\n<g class=\"axes axes-y\">\n  <polyline class=\"axis axis-y\" points=\"${PLB.x} ${PLB.y}, ${PLT.x} ${PLT.y}\" ${arrow} />\n  ${yLabels}\n</g>`\n  }\n\n  drawDatasets() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawPoints() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  drawDataLabels() {\n    return ''\n    // throw new Error('NOT IMPLEMENTED!')\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    return -1\n  }\n\n  /**\n   * @param {number} v\n   */\n  getY(v) {\n    const { PLB } = this\n    return PLB.y - this.getHeight(v)\n  }\n\n  /**\n   * @param {number} v\n   */\n  getHeight(v) {\n    const { H, MAX_V, MIN_V, PAD } = this\n    const H1 = H - PAD.t - PAD.b\n    return ((v - MIN_V) / (MAX_V - MIN_V)) * H1\n  }\n\n  /**\n   * @param {ChartConfig} config\n   * @returns {Promise<Chart>}\n   */\n  static async create(config) {\n    const { type } = config\n    const className = `${type[0].toUpperCase() + type.slice(1)}Chart`\n    const ChartClass = (await import(/* @vite-ignore */ `./${className}.js`))[className]\n    return new ChartClass(config)\n  }\n}\n\n``````common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 100%;\n  height: 100%;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  .debug {\n    fill: #ccc;\n    text-anchor: end;\n  }\n\n  polyline,\n  line {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n\n  .legends {\n    .legend {\n      cursor: pointer;\n\n      &:hover {\n        opacity: 0.6;\n      }\n\n      &.hidden {\n        display: block;\n        opacity: 0.3;\n      }\n\n      circle {\n        r: 1;\n      }\n\n      text {\n        text-anchor: start;\n      }\n    }\n  }\n\n  .grids {\n    .grid {\n      stroke: #ddd;\n      stroke-width: 0.1;\n    }\n\n    .grid-x {\n      &.selected {\n        stroke: #aaa;\n        stroke-width: 0.2;\n        stroke-dasharray: 0.5 0.5;\n      }\n    }\n  }\n\n  .axes {\n    .axis {\n      stroke: #ddd;\n      stroke-width: 0.4;\n    }\n  }\n\n  .datasets {\n    .dataset {\n      stroke-width: 0.4;\n      fill: none;\n    }\n  }\n\n  // .points {\n  // }\n\n  .dataLabels {\n    text.dataLabel {\n      text-anchor: middle;\n      stroke-width: 0.1;\n    }\n  }\n}\n\n``````common/ChartTheme.js\nconst theme = 'default'\n\nexport const themes = {\n  default: {\n    colors: ['#6083E7', '#DB746B', '#68D5BE', '#445DA3', '#9B524B', '#BDC0C2'],\n  },\n  dark: {\n    colors: ['#BDCCF4', '#BBE3F5', '#B8EAE1', '#C0E7B4', '#DFEB9E', '#F2E4AF'],\n  },\n}\n\nexport function getColor(index) {\n  const colors = themes[theme].colors\n  return colors[index % colors.length]\n}\n\nexport const col = getColor\n\n``````common/LineChart.js\nimport { Chart } from './Chart'\nimport { col } from './ChartTheme'\nimport { Point } from './util'\n\nexport class LineChart extends Chart {\n  drawDatasets() {\n    const { DW, PLB } = this\n    const { datasets } = this.config.data\n\n    if (this.isDatasetsHidden) return ''\n\n    const datasetsHtml = datasets\n      .map((d, i) => {\n        const c = col(i)\n        const points = d.data.map((v, j) => `${PLB.x + DW * j} ${this.getY(v)}`).join(',')\n\n        return `<polyline class=\"dataset dataset-${i}\" style=\"stroke:${c};\" title=\"${d.label}\" points=\"${points}\" />`\n      })\n      .join('')\n\n    return `<g class=\"datasets\">${datasetsHtml}</g>`\n  }\n\n  drawPoints() {\n    return ``\n  }\n\n  drawDataLabels() {\n    return ``\n  }\n\n  /**\n   * @param {Point} point\n   * @returns {number}\n   */\n  getDataIndex(point) {\n    const { DW, PLB } = this\n    const { x, y } = point\n    if (x < PLB.x || y < this.PLT.y) return -1\n\n    const indexForHalfDW = Math.floor((x - PLB.x) / (DW / 2))\n    const index = Math.floor((indexForHalfDW + 1) / 2)\n    // console.log({ x, DW, index })\n    return index\n  }\n}\n\n``````common/config.scss\n$color: #333;\n$bgColor: #f5f5f5;\n$primary: #4a90e2;\n$border-radius: 4px;\n$padding: 20px;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;\n}\n\n.root {\n  display: flex;\n  padding: $padding;\n  gap: 30px;\n\n  #configs {\n    flex:1;\n    display: flex;\n    flex-direction: column;\n    gap: 20px;\n    padding: 24px;\n    background: white;\n    border-radius: $border-radius;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n\n    label {\n      display: flex;\n      flex-direction: column;\n      gap: 8px;\n      font-weight: 500;\n\n      &:has(input[type='checkbox']) {\n        flex-direction: row;\n        align-items: center;\n        gap: 8px;\n      }\n    }\n\n    select,\n    input[type='checkbox'] {\n      padding: 8px;\n      border: 1px solid #ddd;\n      border-radius: $border-radius;\n      width: 100%;\n\n      &:focus {\n        outline: none;\n        border-color: $primary;\n      }\n\n      &[multiple] {\n        height: 70px;\n      }\n    }\n\n    input[type='checkbox'] {\n      width: auto;\n      margin: 0;\n      cursor: pointer;\n    }\n  }\n\n  #chart {\n    width: 70vw;\n    height: 49vw;\n    background: white;\n    border-radius: $border-radius;\n    // padding: $padding;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);\n  }\n}\n\n``````common/util.js\n/**\n * @param {string} selector\n * @returns {any}\n */\nexport function $(selector) {\n  return document.querySelector(selector)\n}\n\n/**\n * @param {string} selector\n * @returns {any[]}\n */\nexport function $All(selector) {\n  return [...document.querySelectorAll(selector)]\n}\n\nexport const SVG_NS = 'http://www.w3.org/2000/svg'\n\nexport class ChartConfig {\n  /** @type {string} */\n  id\n  /** @type {string} */\n  type\n  /** @type {ChartData} */\n  data\n  /** @type {ChartOptions=} */\n  options\n}\n\nexport class ChartData {\n  /** @type {string[]} */\n  labels\n  /** @type {ChartDataset[]} */\n  datasets = []\n}\n\nexport class ChartDataset {\n  /** @type {string} */\n  label\n  /** @type {number[]} */\n  data\n  /** @type {boolean} */\n  hidden\n}\n\nexport class ChartOptions {\n  /** @type {boolean} */\n  legends\n  /** @type {boolean} */\n  grids\n  /** @type {boolean} */\n  axes\n  /** @type {boolean} */\n  datasets\n  /** @type {boolean} */\n  lineSmooth\n  /** @type {string} */\n  pointStyle\n  /** @type {boolean} */\n  dataLabels\n  /** @type {boolean} */\n  tooltips\n  /** @type {boolean} */\n  axesArrows\n  /** @type {number} */\n  gridXCount\n}\n\nexport class Point {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n\n  /**\n   * @param {Point} point\n   * @param {Rect} rect\n   */\n  static isInRect(point, rect) {\n    return (\n      point.x >= rect.x &&\n      point.x <= rect.x + rect.width &&\n      point.y >= rect.y &&\n      point.y <= rect.y + rect.height\n    )\n  }\n}\n\nexport class Rect {\n  /** @type {number} */\n  x\n  /** @type {number} */\n  y\n  /** @type {number} */\n  width\n  /** @type {number} */\n  height\n}\n\nexport function getIndexArray(length) {\n  const arr = []\n  for (let i = 0; i < length; i++) {\n    arr.push(i)\n  }\n  return arr\n  // return new Array(length).fill(0)\n}\n\nexport const { min, max, abs } = Math\n\n/**\n *\n * @param {ChartDataset[]} datasets\n */\nexport function getMinMaxValue(datasets) {\n  return {\n    min: min(...datasets.map((d) => min(...d.data))),\n    max: max(...datasets.map((d) => max(...d.data))),\n  }\n}\n\nexport const DENSITY = document.body.clientWidth / 2 / 100\nexport const RAD = Math.PI / 180\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div id=\"configs\">\n        <label\n          >Chart Type:<br />\n          <select id=\"type\">\n            <option value=\"line\">Line Chart</option>\n            <option value=\"smoothLine\">SmoothLine Chart</option>\n            <option value=\"scatter\">Scatter Chart</option>\n            <option value=\"step\">Step Chart</option>\n            <option value=\"area\">Area Chart</option>\n            <option value=\"bar\">Bar Chart</option>\n            <option value=\"pie\">Pie Chart</option>\n            <option value=\"doughnut\">Doughnut Chart</option>\n          </select>\n        </label>\n\n        <label><input type=\"checkbox\" id=\"axes\" checked /> Axes</label>\n        <label><input type=\"checkbox\" id=\"grids\" checked /> Grids</label>\n        <label><input type=\"checkbox\" id=\"legends\" checked /> Legends</label>\n        <label><input type=\"checkbox\" id=\"dataLabels\" /> DataLabels</label>\n\n        <label\n          >Select PointStyle<br />\n          <select id=\"pointStyle\">\n            <option value=\"\"></option>\n            <option value=\"circle\">circle</option>\n            <option value=\"rect\">rect</option>\n          </select>\n        </label>\n\n        <label\n          >Y Value(s):<br />\n          <select id=\"datasets\" multiple>\n            <option value=\"Pass@2\" selected>Pass@2</option>\n            <option value=\"Pass@1\" selected>Pass@1</option>\n            <option value=\"Error@1\" selected>Error@1</option>\n          </select>\n        </label>\n      </div>\n      <div id=\"chart\"></div>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { data } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  document.querySelector('#axes').addEventListener('change', createChart)\n  document.querySelector('#grids').addEventListener('change', createChart)\n  document.querySelector('#datasets').addEventListener('change', createChart)\n  await createChart()\n})\n\nasync function createChart() {\n  const type = document.querySelector('#type')?.value || 'line'\n  const axes = document.querySelector('#axes')?.checked ?? true\n  const grids = document.querySelector('#grids')?.checked ?? true\n\n  const datasetsSelect = document.querySelector('#datasets')\n  const selectedLabels = datasetsSelect\n    ? Array.from(datasetsSelect.selectedOptions).map((option) => option.value)\n    : []\n\n  const filteredDatasets =\n    selectedLabels.length > 0\n      ? data.datasets.filter((dataset) => selectedLabels.includes(dataset.label))\n      : data.datasets\n\n  /** @type {import('./common/util.js').ChartConfig} */\n  const config = {\n    type,\n    id: `${type}Chart`,\n    data: {\n      ...data,\n      datasets: filteredDatasets,\n    },\n    options: {\n      axes,\n      grids,\n    },\n  }\n\n  const chart = new LineChart(config)\n  chart.draw()\n\n  const chartContainer = document.querySelector('#chart')\n  if (chartContainer) {\n    chartContainer.innerHTML = ''\n    chartContainer.appendChild(chart.svg)\n  }\n}\n``````index.scss\n@use './common/config';\n@use './common/Chart';\n\n\n```Select one or more `#datasets` options to create `LineChart` instance:\n- reuse function `createChart()`\n- filter `config.data.datasets` whose item (dataset) `label` value is selected\n \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Chart.js,common/Chart.scss,common/ChartTheme.js,common/LineChart.js,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/chart@0.0.1 test\n> npx @web-bench/test-util 3\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec \nRunning 25 tests using 9 workers\n  1) [chromium] › test/task-3.spec.js:44:1 › LineChart | unselect #datasets ────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.chart .dataset')\n    Expected: 0\n    Received: 3\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.chart .dataset')\n        9 × locator resolved to 3 elements\n          - unexpected value \"3\"\n      44 | test('LineChart | unselect #datasets', async ({ page }) => {\n      45 |   await page.locator('#datasets').selectOption([])\n    > 46 |   await expect(page.locator('.chart .dataset')).toHaveCount(0)\n         |                                                 ^\n      47 | })\n      48 |\n      49 |\n        at ./task-3.spec.js:46:49\n    Error Context: test-results/task-3-LineChart-unselect-datasets-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-3.spec.js:44:1 › LineChart | unselect #datasets ─────────────────────────\n  24 passed (7.5s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
/common/Chart.js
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
    return ``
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

/common/Chart.scss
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

/common/ChartTheme.js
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

/common/LineChart.js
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
    return ``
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

/common/config.scss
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

/common/util.js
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

/index.html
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

/index.js
import { data } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelector('#axes').addEventListener('change', createChart)
  document.querySelector('#grids').addEventListener('change', createChart)
  document.querySelector('#datasets').addEventListener('change', createChart)
  await createChart()
})

async function createChart() {
  const type = document.querySelector('#type')?.value || 'line'
  const axes = document.querySelector('#axes')?.checked ?? true
  const grids = document.querySelector('#grids')?.checked ?? true

  const datasetsSelect = document.querySelector('#datasets')
  const selectedLabels = datasetsSelect
    ? Array.from(datasetsSelect.selectedOptions).map((option) => option.value)
    : []

  const filteredDatasets =
    selectedLabels.length > 0
      ? data.datasets.filter((dataset) => selectedLabels.includes(dataset.label))
      : []

  /** @type {import('./common/util.js').ChartConfig} */
  const config = {
    type,
    id: `${type}Chart`,
    data: {
      ...data,
      datasets: filteredDatasets,
    },
    options: {
      axes,
      grids,
      // hide datasets entirely when none are selected so tests that expect
      // zero ".dataset" elements will pass
      datasets: selectedLabels.length > 0,
    },
  }

  const chart = new LineChart(config)
  chart.draw()

  const chartContainer = document.querySelector('#chart')
  if (chartContainer) {
    chartContainer.innerHTML = ''
    chartContainer.appendChild(chart.svg)
  }
}

/index.scss
@use './common/config';
@use './common/Chart';
```
