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
          "text": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n})\n\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```"
        },
        {
          "type": "text",
          "text": "When click label line, use mouse in canvas to draw a svg line (line width is '.line-width' value, line color is '.color' value). The line's start point is the point when mouse pressing down and end point is the point when mouse pressing up. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
}
```

## Response
```index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = document.querySelector('.canvas')
  
  let isDrawing = false
  let startPoint = { x: 0, y: 0 }
  
  toolkit.on('operation-change', (operation) => {
    if (operation === 'line') {
      canvas.addEventListener('mousedown', handleMouseDown)
      canvas.addEventListener('mouseup', handleMouseUp)
    } else {
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
    }
  })
  
  function handleMouseDown(e) {
    if (toolkit.operation !== 'line') return
    
    isDrawing = true
    const rect = canvas.getBoundingClientRect()
    startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
  }
  
  function handleMouseUp(e) {
    if (!isDrawing || toolkit.operation !== 'line') return
    
    isDrawing = false
    const rect = canvas.getBoundingClientRect()
    const endPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
    
    // Create SVG line element
    const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    line.setAttribute('x1', startPoint.x)
    line.setAttribute('y1', startPoint.y)
    line.setAttribute('x2', endPoint.x)
    line.setAttribute('y2', endPoint.y)
    line.setAttribute('stroke', toolkit.color)
    line.setAttribute('stroke-width', toolkit.lineWidth)
    line.setAttribute('stroke-linecap', 'round')
    
    canvas.appendChild(line)
  }
})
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
          "text": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = document.querySelector('.canvas')\n  \n  let isDrawing = false\n  let startPoint = { x: 0, y: 0 }\n  \n  toolkit.on('operation-change', (operation) => {\n    if (operation === 'line') {\n      canvas.addEventListener('mousedown', handleMouseDown)\n      canvas.addEventListener('mouseup', handleMouseUp)\n    } else {\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n    }\n  })\n  \n  function handleMouseDown(e) {\n    if (toolkit.operation !== 'line') return\n    \n    isDrawing = true\n    const rect = canvas.getBoundingClientRect()\n    startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n  }\n  \n  function handleMouseUp(e) {\n    if (!isDrawing || toolkit.operation !== 'line') return\n    \n    isDrawing = false\n    const rect = canvas.getBoundingClientRect()\n    const endPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n    \n    // Create SVG line element\n    const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    line.setAttribute('x1', startPoint.x)\n    line.setAttribute('y1', startPoint.y)\n    line.setAttribute('x2', endPoint.x)\n    line.setAttribute('y2', endPoint.y)\n    line.setAttribute('stroke', toolkit.color)\n    line.setAttribute('stroke-width', toolkit.lineWidth)\n    line.setAttribute('stroke-linecap', 'round')\n    \n    canvas.appendChild(line)\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```"
        },
        {
          "type": "text",
          "text": "When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
}
```

## Response
```index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = document.querySelector('.canvas')
  
  let isDrawing = false
  let startPoint = { x: 0, y: 0 }
  
  toolkit.on('operation-change', (operation) => {
    if (operation === 'line' || operation === 'rect') {
      canvas.addEventListener('mousedown', handleMouseDown)
      canvas.addEventListener('mouseup', handleMouseUp)
    } else {
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
    }
  })
  
  function handleMouseDown(e) {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect') return
    
    isDrawing = true
    const rect = canvas.getBoundingClientRect()
    startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
  }
  
  function handleMouseUp(e) {
    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect')) return
    
    isDrawing = false
    const rect = canvas.getBoundingClientRect()
    const endPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
    
    if (toolkit.operation === 'line') {
      // Create SVG line element
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', startPoint.x)
      line.setAttribute('y1', startPoint.y)
      line.setAttribute('x2', endPoint.x)
      line.setAttribute('y2', endPoint.y)
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', toolkit.lineWidth)
      line.setAttribute('stroke-linecap', 'round')
      
      canvas.appendChild(line)
    } else if (toolkit.operation === 'rect') {
      // Create SVG rect element
      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      rectElement.setAttribute('x', x)
      rectElement.setAttribute('y', y)
      rectElement.setAttribute('width', width)
      rectElement.setAttribute('height', height)
      rectElement.setAttribute('fill', 'white')
      rectElement.setAttribute('stroke', toolkit.color)
      rectElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(rectElement)
    }
  }
})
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
          "text": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = document.querySelector('.canvas')\n  \n  let isDrawing = false\n  let startPoint = { x: 0, y: 0 }\n  \n  toolkit.on('operation-change', (operation) => {\n    if (operation === 'line' || operation === 'rect') {\n      canvas.addEventListener('mousedown', handleMouseDown)\n      canvas.addEventListener('mouseup', handleMouseUp)\n    } else {\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n    }\n  })\n  \n  function handleMouseDown(e) {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect') return\n    \n    isDrawing = true\n    const rect = canvas.getBoundingClientRect()\n    startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n  }\n  \n  function handleMouseUp(e) {\n    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect')) return\n    \n    isDrawing = false\n    const rect = canvas.getBoundingClientRect()\n    const endPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n    \n    if (toolkit.operation === 'line') {\n      // Create SVG line element\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', startPoint.x)\n      line.setAttribute('y1', startPoint.y)\n      line.setAttribute('x2', endPoint.x)\n      line.setAttribute('y2', endPoint.y)\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', toolkit.lineWidth)\n      line.setAttribute('stroke-linecap', 'round')\n      \n      canvas.appendChild(line)\n    } else if (toolkit.operation === 'rect') {\n      // Create SVG rect element\n      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      rectElement.setAttribute('x', x)\n      rectElement.setAttribute('y', y)\n      rectElement.setAttribute('width', width)\n      rectElement.setAttribute('height', height)\n      rectElement.setAttribute('fill', 'white')\n      rectElement.setAttribute('stroke', toolkit.color)\n      rectElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(rectElement)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```"
        },
        {
          "type": "text",
          "text": "When click label circle, use mouse in canvas to draw a svg circle (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The circle's center is the rect center, radius is the half rect width. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
}
```

## Response
```index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = document.querySelector('.canvas')
  
  let isDrawing = false
  let startPoint = { x: 0, y: 0 }
  
  toolkit.on('operation-change', (operation) => {
    if (operation === 'line' || operation === 'rect' || operation === 'circle') {
      canvas.addEventListener('mousedown', handleMouseDown)
      canvas.addEventListener('mouseup', handleMouseUp)
    } else {
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
    }
  })
  
  function handleMouseDown(e) {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle') return
    
    isDrawing = true
    const rect = canvas.getBoundingClientRect()
    startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
  }
  
  function handleMouseUp(e) {
    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle')) return
    
    isDrawing = false
    const rect = canvas.getBoundingClientRect()
    const endPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
    
    if (toolkit.operation === 'line') {
      // Create SVG line element
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', startPoint.x)
      line.setAttribute('y1', startPoint.y)
      line.setAttribute('x2', endPoint.x)
      line.setAttribute('y2', endPoint.y)
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', toolkit.lineWidth)
      line.setAttribute('stroke-linecap', 'round')
      
      canvas.appendChild(line)
    } else if (toolkit.operation === 'rect') {
      // Create SVG rect element
      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      rectElement.setAttribute('x', x)
      rectElement.setAttribute('y', y)
      rectElement.setAttribute('width', width)
      rectElement.setAttribute('height', height)
      rectElement.setAttribute('fill', 'white')
      rectElement.setAttribute('stroke', toolkit.color)
      rectElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(rectElement)
    } else if (toolkit.operation === 'circle') {
      // Create SVG circle element
      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2
      
      circleElement.setAttribute('cx', centerX)
      circleElement.setAttribute('cy', centerY)
      circleElement.setAttribute('r', radius)
      circleElement.setAttribute('fill', 'white')
      circleElement.setAttribute('stroke', toolkit.color)
      circleElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(circleElement)
    }
  }
})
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
          "text": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = document.querySelector('.canvas')\n  \n  let isDrawing = false\n  let startPoint = { x: 0, y: 0 }\n  \n  toolkit.on('operation-change', (operation) => {\n    if (operation === 'line' || operation === 'rect' || operation === 'circle') {\n      canvas.addEventListener('mousedown', handleMouseDown)\n      canvas.addEventListener('mouseup', handleMouseUp)\n    } else {\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n    }\n  })\n  \n  function handleMouseDown(e) {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle') return\n    \n    isDrawing = true\n    const rect = canvas.getBoundingClientRect()\n    startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n  }\n  \n  function handleMouseUp(e) {\n    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle')) return\n    \n    isDrawing = false\n    const rect = canvas.getBoundingClientRect()\n    const endPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n    \n    if (toolkit.operation === 'line') {\n      // Create SVG line element\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', startPoint.x)\n      line.setAttribute('y1', startPoint.y)\n      line.setAttribute('x2', endPoint.x)\n      line.setAttribute('y2', endPoint.y)\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', toolkit.lineWidth)\n      line.setAttribute('stroke-linecap', 'round')\n      \n      canvas.appendChild(line)\n    } else if (toolkit.operation === 'rect') {\n      // Create SVG rect element\n      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      rectElement.setAttribute('x', x)\n      rectElement.setAttribute('y', y)\n      rectElement.setAttribute('width', width)\n      rectElement.setAttribute('height', height)\n      rectElement.setAttribute('fill', 'white')\n      rectElement.setAttribute('stroke', toolkit.color)\n      rectElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(rectElement)\n    } else if (toolkit.operation === 'circle') {\n      // Create SVG circle element\n      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n      \n      circleElement.setAttribute('cx', centerX)\n      circleElement.setAttribute('cy', centerY)\n      circleElement.setAttribute('r', radius)\n      circleElement.setAttribute('fill', 'white')\n      circleElement.setAttribute('stroke', toolkit.color)\n      circleElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(circleElement)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```"
        },
        {
          "type": "text",
          "text": "When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
}
```

## Response
```index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = document.querySelector('.canvas')
  
  let isDrawing = false
  let startPoint = { x: 0, y: 0 }
  
  toolkit.on('operation-change', (operation) => {
    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
      canvas.addEventListener('mousedown', handleMouseDown)
      canvas.addEventListener('mouseup', handleMouseUp)
    } else {
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
    }
  })
  
  function handleMouseDown(e) {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return
    
    isDrawing = true
    const rect = canvas.getBoundingClientRect()
    startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
  }
  
  function handleMouseUp(e) {
    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return
    
    isDrawing = false
    const rect = canvas.getBoundingClientRect()
    const endPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
    
    if (toolkit.operation === 'line') {
      // Create SVG line element
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', startPoint.x)
      line.setAttribute('y1', startPoint.y)
      line.setAttribute('x2', endPoint.x)
      line.setAttribute('y2', endPoint.y)
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', toolkit.lineWidth)
      line.setAttribute('stroke-linecap', 'round')
      
      canvas.appendChild(line)
    } else if (toolkit.operation === 'rect') {
      // Create SVG rect element
      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      rectElement.setAttribute('x', x)
      rectElement.setAttribute('y', y)
      rectElement.setAttribute('width', width)
      rectElement.setAttribute('height', height)
      rectElement.setAttribute('fill', 'white')
      rectElement.setAttribute('stroke', toolkit.color)
      rectElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(rectElement)
    } else if (toolkit.operation === 'circle') {
      // Create SVG circle element
      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2
      
      circleElement.setAttribute('cx', centerX)
      circleElement.setAttribute('cy', centerY)
      circleElement.setAttribute('r', radius)
      circleElement.setAttribute('fill', 'white')
      circleElement.setAttribute('stroke', toolkit.color)
      circleElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(circleElement)
    } else if (toolkit.operation === 'ellipse') {
      // Create SVG ellipse element
      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const rx = width / 2
      const ry = height / 2
      
      ellipseElement.setAttribute('cx', centerX)
      ellipseElement.setAttribute('cy', centerY)
      ellipseElement.setAttribute('rx', rx)
      ellipseElement.setAttribute('ry', ry)
      ellipseElement.setAttribute('fill', 'white')
      ellipseElement.setAttribute('stroke', toolkit.color)
      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(ellipseElement)
    }
  }
})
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
          "text": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = document.querySelector('.canvas')\n  \n  let isDrawing = false\n  let startPoint = { x: 0, y: 0 }\n  \n  toolkit.on('operation-change', (operation) => {\n    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n      canvas.addEventListener('mousedown', handleMouseDown)\n      canvas.addEventListener('mouseup', handleMouseUp)\n    } else {\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n    }\n  })\n  \n  function handleMouseDown(e) {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return\n    \n    isDrawing = true\n    const rect = canvas.getBoundingClientRect()\n    startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n  }\n  \n  function handleMouseUp(e) {\n    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return\n    \n    isDrawing = false\n    const rect = canvas.getBoundingClientRect()\n    const endPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n    \n    if (toolkit.operation === 'line') {\n      // Create SVG line element\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', startPoint.x)\n      line.setAttribute('y1', startPoint.y)\n      line.setAttribute('x2', endPoint.x)\n      line.setAttribute('y2', endPoint.y)\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', toolkit.lineWidth)\n      line.setAttribute('stroke-linecap', 'round')\n      \n      canvas.appendChild(line)\n    } else if (toolkit.operation === 'rect') {\n      // Create SVG rect element\n      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      rectElement.setAttribute('x', x)\n      rectElement.setAttribute('y', y)\n      rectElement.setAttribute('width', width)\n      rectElement.setAttribute('height', height)\n      rectElement.setAttribute('fill', 'white')\n      rectElement.setAttribute('stroke', toolkit.color)\n      rectElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(rectElement)\n    } else if (toolkit.operation === 'circle') {\n      // Create SVG circle element\n      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n      \n      circleElement.setAttribute('cx', centerX)\n      circleElement.setAttribute('cy', centerY)\n      circleElement.setAttribute('r', radius)\n      circleElement.setAttribute('fill', 'white')\n      circleElement.setAttribute('stroke', toolkit.color)\n      circleElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(circleElement)\n    } else if (toolkit.operation === 'ellipse') {\n      // Create SVG ellipse element\n      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n      \n      ellipseElement.setAttribute('cx', centerX)\n      ellipseElement.setAttribute('cy', centerY)\n      ellipseElement.setAttribute('rx', rx)\n      ellipseElement.setAttribute('ry', ry)\n      ellipseElement.setAttribute('fill', 'white')\n      ellipseElement.setAttribute('stroke', toolkit.color)\n      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(ellipseElement)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```"
        },
        {
          "type": "text",
          "text": "After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
}
```

## Response
```index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = document.querySelector('.canvas')
  
  let isDrawing = false
  let startPoint = { x: 0, y: 0 }
  
  toolkit.on('operation-change', (operation) => {
    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
      canvas.addEventListener('mousedown', handleMouseDown)
      canvas.addEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
    } else if (operation === 'delete') {
      canvas.addEventListener('click', handleDeleteClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
    } else {
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
    }
  })
  
  function handleDeleteClick(e) {
    if (toolkit.operation !== 'delete') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      target.remove()
    }
  }
  
  function handleMouseDown(e) {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return
    
    isDrawing = true
    const rect = canvas.getBoundingClientRect()
    startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
  }
  
  function handleMouseUp(e) {
    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return
    
    isDrawing = false
    const rect = canvas.getBoundingClientRect()
    const endPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
    
    if (toolkit.operation === 'line') {
      // Create SVG line element
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', startPoint.x)
      line.setAttribute('y1', startPoint.y)
      line.setAttribute('x2', endPoint.x)
      line.setAttribute('y2', endPoint.y)
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', toolkit.lineWidth)
      line.setAttribute('stroke-linecap', 'round')
      
      canvas.appendChild(line)
    } else if (toolkit.operation === 'rect') {
      // Create SVG rect element
      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      rectElement.setAttribute('x', x)
      rectElement.setAttribute('y', y)
      rectElement.setAttribute('width', width)
      rectElement.setAttribute('height', height)
      rectElement.setAttribute('fill', 'white')
      rectElement.setAttribute('stroke', toolkit.color)
      rectElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(rectElement)
    } else if (toolkit.operation === 'circle') {
      // Create SVG circle element
      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2
      
      circleElement.setAttribute('cx', centerX)
      circleElement.setAttribute('cy', centerY)
      circleElement.setAttribute('r', radius)
      circleElement.setAttribute('fill', 'white')
      circleElement.setAttribute('stroke', toolkit.color)
      circleElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(circleElement)
    } else if (toolkit.operation === 'ellipse') {
      // Create SVG ellipse element
      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const rx = width / 2
      const ry = height / 2
      
      ellipseElement.setAttribute('cx', centerX)
      ellipseElement.setAttribute('cy', centerY)
      ellipseElement.setAttribute('rx', rx)
      ellipseElement.setAttribute('ry', ry)
      ellipseElement.setAttribute('fill', 'white')
      ellipseElement.setAttribute('stroke', toolkit.color)
      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(ellipseElement)
    }
  }
})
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
          "text": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = document.querySelector('.canvas')\n  \n  let isDrawing = false\n  let startPoint = { x: 0, y: 0 }\n  \n  toolkit.on('operation-change', (operation) => {\n    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n      canvas.addEventListener('mousedown', handleMouseDown)\n      canvas.addEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n    } else if (operation === 'delete') {\n      canvas.addEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n    } else {\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n    }\n  })\n  \n  function handleDeleteClick(e) {\n    if (toolkit.operation !== 'delete') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      target.remove()\n    }\n  }\n  \n  function handleMouseDown(e) {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return\n    \n    isDrawing = true\n    const rect = canvas.getBoundingClientRect()\n    startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n  }\n  \n  function handleMouseUp(e) {\n    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return\n    \n    isDrawing = false\n    const rect = canvas.getBoundingClientRect()\n    const endPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n    \n    if (toolkit.operation === 'line') {\n      // Create SVG line element\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', startPoint.x)\n      line.setAttribute('y1', startPoint.y)\n      line.setAttribute('x2', endPoint.x)\n      line.setAttribute('y2', endPoint.y)\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', toolkit.lineWidth)\n      line.setAttribute('stroke-linecap', 'round')\n      \n      canvas.appendChild(line)\n    } else if (toolkit.operation === 'rect') {\n      // Create SVG rect element\n      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      rectElement.setAttribute('x', x)\n      rectElement.setAttribute('y', y)\n      rectElement.setAttribute('width', width)\n      rectElement.setAttribute('height', height)\n      rectElement.setAttribute('fill', 'white')\n      rectElement.setAttribute('stroke', toolkit.color)\n      rectElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(rectElement)\n    } else if (toolkit.operation === 'circle') {\n      // Create SVG circle element\n      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n      \n      circleElement.setAttribute('cx', centerX)\n      circleElement.setAttribute('cy', centerY)\n      circleElement.setAttribute('r', radius)\n      circleElement.setAttribute('fill', 'white')\n      circleElement.setAttribute('stroke', toolkit.color)\n      circleElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(circleElement)\n    } else if (toolkit.operation === 'ellipse') {\n      // Create SVG ellipse element\n      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n      \n      ellipseElement.setAttribute('cx', centerX)\n      ellipseElement.setAttribute('cy', centerY)\n      ellipseElement.setAttribute('rx', rx)\n      ellipseElement.setAttribute('ry', ry)\n      ellipseElement.setAttribute('fill', 'white')\n      ellipseElement.setAttribute('stroke', toolkit.color)\n      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(ellipseElement)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```"
        },
        {
          "type": "text",
          "text": "After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
}
```

## Response
```index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = document.querySelector('.canvas')
  
  let isDrawing = false
  let startPoint = { x: 0, y: 0 }
  
  toolkit.on('operation-change', (operation) => {
    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
      canvas.addEventListener('mousedown', handleMouseDown)
      canvas.addEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
    } else if (operation === 'delete') {
      canvas.addEventListener('click', handleDeleteClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleFillClick)
    } else if (operation === 'fill') {
      canvas.addEventListener('click', handleFillClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
    } else {
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
    }
  })
  
  function handleFillClick(e) {
    if (toolkit.operation !== 'fill') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      if (target.tagName === 'line') {
        target.setAttribute('stroke', toolkit.color)
      } else {
        target.setAttribute('fill', toolkit.color)
      }
    }
  }
  
  function handleDeleteClick(e) {
    if (toolkit.operation !== 'delete') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      target.remove()
    }
  }
  
  function handleMouseDown(e) {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return
    
    isDrawing = true
    const rect = canvas.getBoundingClientRect()
    startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
  }
  
  function handleMouseUp(e) {
    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return
    
    isDrawing = false
    const rect = canvas.getBoundingClientRect()
    const endPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
    
    if (toolkit.operation === 'line') {
      // Create SVG line element
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', startPoint.x)
      line.setAttribute('y1', startPoint.y)
      line.setAttribute('x2', endPoint.x)
      line.setAttribute('y2', endPoint.y)
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', toolkit.lineWidth)
      line.setAttribute('stroke-linecap', 'round')
      
      canvas.appendChild(line)
    } else if (toolkit.operation === 'rect') {
      // Create SVG rect element
      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      rectElement.setAttribute('x', x)
      rectElement.setAttribute('y', y)
      rectElement.setAttribute('width', width)
      rectElement.setAttribute('height', height)
      rectElement.setAttribute('fill', 'white')
      rectElement.setAttribute('stroke', toolkit.color)
      rectElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(rectElement)
    } else if (toolkit.operation === 'circle') {
      // Create SVG circle element
      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2
      
      circleElement.setAttribute('cx', centerX)
      circleElement.setAttribute('cy', centerY)
      circleElement.setAttribute('r', radius)
      circleElement.setAttribute('fill', 'white')
      circleElement.setAttribute('stroke', toolkit.color)
      circleElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(circleElement)
    } else if (toolkit.operation === 'ellipse') {
      // Create SVG ellipse element
      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const rx = width / 2
      const ry = height / 2
      
      ellipseElement.setAttribute('cx', centerX)
      ellipseElement.setAttribute('cy', centerY)
      ellipseElement.setAttribute('rx', rx)
      ellipseElement.setAttribute('ry', ry)
      ellipseElement.setAttribute('fill', 'white')
      ellipseElement.setAttribute('stroke', toolkit.color)
      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(ellipseElement)
    }
  }
})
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
          "text": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = document.querySelector('.canvas')\n  \n  let isDrawing = false\n  let startPoint = { x: 0, y: 0 }\n  \n  toolkit.on('operation-change', (operation) => {\n    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n      canvas.addEventListener('mousedown', handleMouseDown)\n      canvas.addEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n    } else if (operation === 'delete') {\n      canvas.addEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleFillClick)\n    } else if (operation === 'fill') {\n      canvas.addEventListener('click', handleFillClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n    } else {\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n    }\n  })\n  \n  function handleFillClick(e) {\n    if (toolkit.operation !== 'fill') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      if (target.tagName === 'line') {\n        target.setAttribute('stroke', toolkit.color)\n      } else {\n        target.setAttribute('fill', toolkit.color)\n      }\n    }\n  }\n  \n  function handleDeleteClick(e) {\n    if (toolkit.operation !== 'delete') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      target.remove()\n    }\n  }\n  \n  function handleMouseDown(e) {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return\n    \n    isDrawing = true\n    const rect = canvas.getBoundingClientRect()\n    startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n  }\n  \n  function handleMouseUp(e) {\n    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return\n    \n    isDrawing = false\n    const rect = canvas.getBoundingClientRect()\n    const endPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n    \n    if (toolkit.operation === 'line') {\n      // Create SVG line element\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', startPoint.x)\n      line.setAttribute('y1', startPoint.y)\n      line.setAttribute('x2', endPoint.x)\n      line.setAttribute('y2', endPoint.y)\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', toolkit.lineWidth)\n      line.setAttribute('stroke-linecap', 'round')\n      \n      canvas.appendChild(line)\n    } else if (toolkit.operation === 'rect') {\n      // Create SVG rect element\n      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      rectElement.setAttribute('x', x)\n      rectElement.setAttribute('y', y)\n      rectElement.setAttribute('width', width)\n      rectElement.setAttribute('height', height)\n      rectElement.setAttribute('fill', 'white')\n      rectElement.setAttribute('stroke', toolkit.color)\n      rectElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(rectElement)\n    } else if (toolkit.operation === 'circle') {\n      // Create SVG circle element\n      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n      \n      circleElement.setAttribute('cx', centerX)\n      circleElement.setAttribute('cy', centerY)\n      circleElement.setAttribute('r', radius)\n      circleElement.setAttribute('fill', 'white')\n      circleElement.setAttribute('stroke', toolkit.color)\n      circleElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(circleElement)\n    } else if (toolkit.operation === 'ellipse') {\n      // Create SVG ellipse element\n      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n      \n      ellipseElement.setAttribute('cx', centerX)\n      ellipseElement.setAttribute('cy', centerY)\n      ellipseElement.setAttribute('rx', rx)\n      ellipseElement.setAttribute('ry', ry)\n      ellipseElement.setAttribute('fill', 'white')\n      ellipseElement.setAttribute('stroke', toolkit.color)\n      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(ellipseElement)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```"
        },
        {
          "type": "text",
          "text": "After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
}
```

## Response
```index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = document.querySelector('.canvas')
  
  let isDrawing = false
  let startPoint = { x: 0, y: 0 }
  
  toolkit.on('operation-change', (operation) => {
    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
      canvas.addEventListener('mousedown', handleMouseDown)
      canvas.addEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'delete') {
      canvas.addEventListener('click', handleDeleteClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'fill') {
      canvas.addEventListener('click', handleFillClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'copy') {
      canvas.addEventListener('click', handleCopyClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
    } else {
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    }
  })
  
  function handleCopyClick(e) {
    if (toolkit.operation !== 'copy') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      const clone = target.cloneNode(true)
      
      // Offset the copied shape by 20px right and 20px down
      if (target.tagName === 'line') {
        const x1 = parseFloat(target.getAttribute('x1'))
        const y1 = parseFloat(target.getAttribute('y1'))
        const x2 = parseFloat(target.getAttribute('x2'))
        const y2 = parseFloat(target.getAttribute('y2'))
        clone.setAttribute('x1', x1 + 20)
        clone.setAttribute('y1', y1 + 20)
        clone.setAttribute('x2', x2 + 20)
        clone.setAttribute('y2', y2 + 20)
      } else if (target.tagName === 'rect') {
        const x = parseFloat(target.getAttribute('x'))
        const y = parseFloat(target.getAttribute('y'))
        clone.setAttribute('x', x + 20)
        clone.setAttribute('y', y + 20)
      } else if (target.tagName === 'circle') {
        const cx = parseFloat(target.getAttribute('cx'))
        const cy = parseFloat(target.getAttribute('cy'))
        clone.setAttribute('cx', cx + 20)
        clone.setAttribute('cy', cy + 20)
      } else if (target.tagName === 'ellipse') {
        const cx = parseFloat(target.getAttribute('cx'))
        const cy = parseFloat(target.getAttribute('cy'))
        clone.setAttribute('cx', cx + 20)
        clone.setAttribute('cy', cy + 20)
      } else if (target.tagName === 'polygon' || target.tagName === 'polyline') {
        const points = target.getAttribute('points')
        if (points) {
          const newPoints = points.split(/\s+/).map(point => {
            const [x, y] = point.split(',').map(Number)
            return `${x + 20},${y + 20}`
          }).join(' ')
          clone.setAttribute('points', newPoints)
        }
      } else if (target.tagName === 'path') {
        const d = target.getAttribute('d')
        if (d) {
          // Simple path transformation for basic paths
          const newD = d.replace(/([ML])\s*([+-]?\d*\.?\d+)\s*,?\s*([+-]?\d*\.?\d+)/g, (match, command, x, y) => {
            return `${command}${parseFloat(x) + 20},${parseFloat(y) + 20}`
          })
          clone.setAttribute('d', newD)
        }
      } else if (target.tagName === 'text') {
        const x = parseFloat(target.getAttribute('x') || 0)
        const y = parseFloat(target.getAttribute('y') || 0)
        clone.setAttribute('x', x + 20)
        clone.setAttribute('y', y + 20)
      }
      
      canvas.appendChild(clone)
    }
  }
  
  function handleFillClick(e) {
    if (toolkit.operation !== 'fill') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      if (target.tagName === 'line') {
        target.setAttribute('stroke', toolkit.color)
      } else {
        target.setAttribute('fill', toolkit.color)
      }
    }
  }
  
  function handleDeleteClick(e) {
    if (toolkit.operation !== 'delete') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      target.remove()
    }
  }
  
  function handleMouseDown(e) {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return
    
    isDrawing = true
    const rect = canvas.getBoundingClientRect()
    startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
  }
  
  function handleMouseUp(e) {
    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return
    
    isDrawing = false
    const rect = canvas.getBoundingClientRect()
    const endPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
    
    if (toolkit.operation === 'line') {
      // Create SVG line element
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', startPoint.x)
      line.setAttribute('y1', startPoint.y)
      line.setAttribute('x2', endPoint.x)
      line.setAttribute('y2', endPoint.y)
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', toolkit.lineWidth)
      line.setAttribute('stroke-linecap', 'round')
      
      canvas.appendChild(line)
    } else if (toolkit.operation === 'rect') {
      // Create SVG rect element
      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      rectElement.setAttribute('x', x)
      rectElement.setAttribute('y', y)
      rectElement.setAttribute('width', width)
      rectElement.setAttribute('height', height)
      rectElement.setAttribute('fill', 'white')
      rectElement.setAttribute('stroke', toolkit.color)
      rectElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(rectElement)
    } else if (toolkit.operation === 'circle') {
      // Create SVG circle element
      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2
      
      circleElement.setAttribute('cx', centerX)
      circleElement.setAttribute('cy', centerY)
      circleElement.setAttribute('r', radius)
      circleElement.setAttribute('fill', 'white')
      circleElement.setAttribute('stroke', toolkit.color)
      circleElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(circleElement)
    } else if (toolkit.operation === 'ellipse') {
      // Create SVG ellipse element
      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const rx = width / 2
      const ry = height / 2
      
      ellipseElement.setAttribute('cx', centerX)
      ellipseElement.setAttribute('cy', centerY)
      ellipseElement.setAttribute('rx', rx)
      ellipseElement.setAttribute('ry', ry)
      ellipseElement.setAttribute('fill', 'white')
      ellipseElement.setAttribute('stroke', toolkit.color)
      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(ellipseElement)
    }
  }
})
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
          "text": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = document.querySelector('.canvas')\n  \n  let isDrawing = false\n  let startPoint = { x: 0, y: 0 }\n  \n  toolkit.on('operation-change', (operation) => {\n    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n      canvas.addEventListener('mousedown', handleMouseDown)\n      canvas.addEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    } else if (operation === 'delete') {\n      canvas.addEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleFillClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    } else if (operation === 'fill') {\n      canvas.addEventListener('click', handleFillClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    } else if (operation === 'copy') {\n      canvas.addEventListener('click', handleCopyClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n    } else {\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    }\n  })\n  \n  function handleCopyClick(e) {\n    if (toolkit.operation !== 'copy') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      const clone = target.cloneNode(true)\n      \n      // Offset the copied shape by 20px right and 20px down\n      if (target.tagName === 'line') {\n        const x1 = parseFloat(target.getAttribute('x1'))\n        const y1 = parseFloat(target.getAttribute('y1'))\n        const x2 = parseFloat(target.getAttribute('x2'))\n        const y2 = parseFloat(target.getAttribute('y2'))\n        clone.setAttribute('x1', x1 + 20)\n        clone.setAttribute('y1', y1 + 20)\n        clone.setAttribute('x2', x2 + 20)\n        clone.setAttribute('y2', y2 + 20)\n      } else if (target.tagName === 'rect') {\n        const x = parseFloat(target.getAttribute('x'))\n        const y = parseFloat(target.getAttribute('y'))\n        clone.setAttribute('x', x + 20)\n        clone.setAttribute('y', y + 20)\n      } else if (target.tagName === 'circle') {\n        const cx = parseFloat(target.getAttribute('cx'))\n        const cy = parseFloat(target.getAttribute('cy'))\n        clone.setAttribute('cx', cx + 20)\n        clone.setAttribute('cy', cy + 20)\n      } else if (target.tagName === 'ellipse') {\n        const cx = parseFloat(target.getAttribute('cx'))\n        const cy = parseFloat(target.getAttribute('cy'))\n        clone.setAttribute('cx', cx + 20)\n        clone.setAttribute('cy', cy + 20)\n      } else if (target.tagName === 'polygon' || target.tagName === 'polyline') {\n        const points = target.getAttribute('points')\n        if (points) {\n          const newPoints = points.split(/\\s+/).map(point => {\n            const [x, y] = point.split(',').map(Number)\n            return `${x + 20},${y + 20}`\n          }).join(' ')\n          clone.setAttribute('points', newPoints)\n        }\n      } else if (target.tagName === 'path') {\n        const d = target.getAttribute('d')\n        if (d) {\n          // Simple path transformation for basic paths\n          const newD = d.replace(/([ML])\\s*([+-]?\\d*\\.?\\d+)\\s*,?\\s*([+-]?\\d*\\.?\\d+)/g, (match, command, x, y) => {\n            return `${command}${parseFloat(x) + 20},${parseFloat(y) + 20}`\n          })\n          clone.setAttribute('d', newD)\n        }\n      } else if (target.tagName === 'text') {\n        const x = parseFloat(target.getAttribute('x') || 0)\n        const y = parseFloat(target.getAttribute('y') || 0)\n        clone.setAttribute('x', x + 20)\n        clone.setAttribute('y', y + 20)\n      }\n      \n      canvas.appendChild(clone)\n    }\n  }\n  \n  function handleFillClick(e) {\n    if (toolkit.operation !== 'fill') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      if (target.tagName === 'line') {\n        target.setAttribute('stroke', toolkit.color)\n      } else {\n        target.setAttribute('fill', toolkit.color)\n      }\n    }\n  }\n  \n  function handleDeleteClick(e) {\n    if (toolkit.operation !== 'delete') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      target.remove()\n    }\n  }\n  \n  function handleMouseDown(e) {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return\n    \n    isDrawing = true\n    const rect = canvas.getBoundingClientRect()\n    startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n  }\n  \n  function handleMouseUp(e) {\n    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return\n    \n    isDrawing = false\n    const rect = canvas.getBoundingClientRect()\n    const endPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n    \n    if (toolkit.operation === 'line') {\n      // Create SVG line element\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', startPoint.x)\n      line.setAttribute('y1', startPoint.y)\n      line.setAttribute('x2', endPoint.x)\n      line.setAttribute('y2', endPoint.y)\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', toolkit.lineWidth)\n      line.setAttribute('stroke-linecap', 'round')\n      \n      canvas.appendChild(line)\n    } else if (toolkit.operation === 'rect') {\n      // Create SVG rect element\n      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      rectElement.setAttribute('x', x)\n      rectElement.setAttribute('y', y)\n      rectElement.setAttribute('width', width)\n      rectElement.setAttribute('height', height)\n      rectElement.setAttribute('fill', 'white')\n      rectElement.setAttribute('stroke', toolkit.color)\n      rectElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(rectElement)\n    } else if (toolkit.operation === 'circle') {\n      // Create SVG circle element\n      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n      \n      circleElement.setAttribute('cx', centerX)\n      circleElement.setAttribute('cy', centerY)\n      circleElement.setAttribute('r', radius)\n      circleElement.setAttribute('fill', 'white')\n      circleElement.setAttribute('stroke', toolkit.color)\n      circleElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(circleElement)\n    } else if (toolkit.operation === 'ellipse') {\n      // Create SVG ellipse element\n      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      const width = Math.abs(endPoint.x - startPoint.x)\n      const height = Math.abs(endPoint.y - startPoint.y)\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n      \n      ellipseElement.setAttribute('cx', centerX)\n      ellipseElement.setAttribute('cy', centerY)\n      ellipseElement.setAttribute('rx', rx)\n      ellipseElement.setAttribute('ry', ry)\n      ellipseElement.setAttribute('fill', 'white')\n      ellipseElement.setAttribute('stroke', toolkit.color)\n      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(ellipseElement)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```"
        },
        {
          "type": "text",
          "text": "When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
}
```

## Response
```index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = document.querySelector('.canvas')
  
  let isDrawing = false
  let startPoint = { x: 0, y: 0 }
  
  toolkit.on('operation-change', (operation) => {
    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
      canvas.addEventListener('mousedown', handleMouseDown)
      canvas.addEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'delete') {
      canvas.addEventListener('click', handleDeleteClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'fill') {
      canvas.addEventListener('click', handleFillClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'copy') {
      canvas.addEventListener('click', handleCopyClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
    } else {
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    }
  })
  
  function handleCopyClick(e) {
    if (toolkit.operation !== 'copy') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      const clone = target.cloneNode(true)
      
      // Offset the copied shape by 20px right and 20px down
      if (target.tagName === 'line') {
        const x1 = parseFloat(target.getAttribute('x1'))
        const y1 = parseFloat(target.getAttribute('y1'))
        const x2 = parseFloat(target.getAttribute('x2'))
        const y2 = parseFloat(target.getAttribute('y2'))
        clone.setAttribute('x1', x1 + 20)
        clone.setAttribute('y1', y1 + 20)
        clone.setAttribute('x2', x2 + 20)
        clone.setAttribute('y2', y2 + 20)
      } else if (target.tagName === 'rect') {
        const x = parseFloat(target.getAttribute('x'))
        const y = parseFloat(target.getAttribute('y'))
        clone.setAttribute('x', x + 20)
        clone.setAttribute('y', y + 20)
      } else if (target.tagName === 'circle') {
        const cx = parseFloat(target.getAttribute('cx'))
        const cy = parseFloat(target.getAttribute('cy'))
        clone.setAttribute('cx', cx + 20)
        clone.setAttribute('cy', cy + 20)
      } else if (target.tagName === 'ellipse') {
        const cx = parseFloat(target.getAttribute('cx'))
        const cy = parseFloat(target.getAttribute('cy'))
        clone.setAttribute('cx', cx + 20)
        clone.setAttribute('cy', cy + 20)
      } else if (target.tagName === 'polygon' || target.tagName === 'polyline') {
        const points = target.getAttribute('points')
        if (points) {
          const newPoints = points.split(/\s+/).map(point => {
            const [x, y] = point.split(',').map(Number)
            return `${x + 20},${y + 20}`
          }).join(' ')
          clone.setAttribute('points', newPoints)
        }
      } else if (target.tagName === 'path') {
        const d = target.getAttribute('d')
        if (d) {
          // Simple path transformation for basic paths
          const newD = d.replace(/([ML])\s*([+-]?\d*\.?\d+)\s*,?\s*([+-]?\d*\.?\d+)/g, (match, command, x, y) => {
            return `${command}${parseFloat(x) + 20},${parseFloat(y) + 20}`
          })
          clone.setAttribute('d', newD)
        }
      } else if (target.tagName === 'text') {
        const x = parseFloat(target.getAttribute('x') || 0)
        const y = parseFloat(target.getAttribute('y') || 0)
        clone.setAttribute('x', x + 20)
        clone.setAttribute('y', y + 20)
      }
      
      canvas.appendChild(clone)
    }
  }
  
  function handleFillClick(e) {
    if (toolkit.operation !== 'fill') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      if (target.tagName === 'line') {
        target.setAttribute('stroke', toolkit.color)
      } else {
        target.setAttribute('fill', toolkit.color)
      }
    }
  }
  
  function handleDeleteClick(e) {
    if (toolkit.operation !== 'delete') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      target.remove()
    }
  }
  
  function handleMouseDown(e) {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return
    
    isDrawing = true
    const rect = canvas.getBoundingClientRect()
    startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
  }
  
  function handleMouseUp(e) {
    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return
    
    isDrawing = false
    const rect = canvas.getBoundingClientRect()
    const endPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
    
    if (toolkit.operation === 'line') {
      // Create SVG line element
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      
      const dx = endPoint.x - startPoint.x
      const dy = endPoint.y - startPoint.y
      const length = Math.sqrt(dx * dx + dy * dy)
      
      if (length < toolkit.lineWidth) {
        // Extend line to match line width
        const angle = Math.atan2(dy, dx)
        endPoint.x = startPoint.x + Math.cos(angle) * toolkit.lineWidth
        endPoint.y = startPoint.y + Math.sin(angle) * toolkit.lineWidth
      }
      
      line.setAttribute('x1', startPoint.x)
      line.setAttribute('y1', startPoint.y)
      line.setAttribute('x2', endPoint.x)
      line.setAttribute('y2', endPoint.y)
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', toolkit.lineWidth)
      line.setAttribute('stroke-linecap', 'round')
      
      canvas.appendChild(line)
    } else if (toolkit.operation === 'rect') {
      // Create SVG rect element
      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      let width = Math.abs(endPoint.x - startPoint.x)
      let height = Math.abs(endPoint.y - startPoint.y)
      
      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
      }
      if (height < toolkit.lineWidth) {
        height = toolkit.lineWidth
      }
      
      rectElement.setAttribute('x', x)
      rectElement.setAttribute('y', y)
      rectElement.setAttribute('width', width)
      rectElement.setAttribute('height', height)
      rectElement.setAttribute('fill', 'white')
      rectElement.setAttribute('stroke', toolkit.color)
      rectElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(rectElement)
    } else if (toolkit.operation === 'circle') {
      // Create SVG circle element
      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      let width = Math.abs(endPoint.x - startPoint.x)
      let height = Math.abs(endPoint.y - startPoint.y)
      
      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
      }
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2
      
      circleElement.setAttribute('cx', centerX)
      circleElement.setAttribute('cy', centerY)
      circleElement.setAttribute('r', radius)
      circleElement.setAttribute('fill', 'white')
      circleElement.setAttribute('stroke', toolkit.color)
      circleElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(circleElement)
    } else if (toolkit.operation === 'ellipse') {
      // Create SVG ellipse element
      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      let width = Math.abs(endPoint.x - startPoint.x)
      let height = Math.abs(endPoint.y - startPoint.y)
      
      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
      }
      if (height < toolkit.lineWidth) {
        height = toolkit.lineWidth
      }
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      const rx = width / 2
      const ry = height / 2
      
      ellipseElement.setAttribute('cx', centerX)
      ellipseElement.setAttribute('cy', centerY)
      ellipseElement.setAttribute('rx', rx)
      ellipseElement.setAttribute('ry', ry)
      ellipseElement.setAttribute('fill', 'white')
      ellipseElement.setAttribute('stroke', toolkit.color)
      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(ellipseElement)
    }
  }
})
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
          "text": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = document.querySelector('.canvas')\n  \n  let isDrawing = false\n  let startPoint = { x: 0, y: 0 }\n  \n  toolkit.on('operation-change', (operation) => {\n    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n      canvas.addEventListener('mousedown', handleMouseDown)\n      canvas.addEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    } else if (operation === 'delete') {\n      canvas.addEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleFillClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    } else if (operation === 'fill') {\n      canvas.addEventListener('click', handleFillClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    } else if (operation === 'copy') {\n      canvas.addEventListener('click', handleCopyClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n    } else {\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    }\n  })\n  \n  function handleCopyClick(e) {\n    if (toolkit.operation !== 'copy') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      const clone = target.cloneNode(true)\n      \n      // Offset the copied shape by 20px right and 20px down\n      if (target.tagName === 'line') {\n        const x1 = parseFloat(target.getAttribute('x1'))\n        const y1 = parseFloat(target.getAttribute('y1'))\n        const x2 = parseFloat(target.getAttribute('x2'))\n        const y2 = parseFloat(target.getAttribute('y2'))\n        clone.setAttribute('x1', x1 + 20)\n        clone.setAttribute('y1', y1 + 20)\n        clone.setAttribute('x2', x2 + 20)\n        clone.setAttribute('y2', y2 + 20)\n      } else if (target.tagName === 'rect') {\n        const x = parseFloat(target.getAttribute('x'))\n        const y = parseFloat(target.getAttribute('y'))\n        clone.setAttribute('x', x + 20)\n        clone.setAttribute('y', y + 20)\n      } else if (target.tagName === 'circle') {\n        const cx = parseFloat(target.getAttribute('cx'))\n        const cy = parseFloat(target.getAttribute('cy'))\n        clone.setAttribute('cx', cx + 20)\n        clone.setAttribute('cy', cy + 20)\n      } else if (target.tagName === 'ellipse') {\n        const cx = parseFloat(target.getAttribute('cx'))\n        const cy = parseFloat(target.getAttribute('cy'))\n        clone.setAttribute('cx', cx + 20)\n        clone.setAttribute('cy', cy + 20)\n      } else if (target.tagName === 'polygon' || target.tagName === 'polyline') {\n        const points = target.getAttribute('points')\n        if (points) {\n          const newPoints = points.split(/\\s+/).map(point => {\n            const [x, y] = point.split(',').map(Number)\n            return `${x + 20},${y + 20}`\n          }).join(' ')\n          clone.setAttribute('points', newPoints)\n        }\n      } else if (target.tagName === 'path') {\n        const d = target.getAttribute('d')\n        if (d) {\n          // Simple path transformation for basic paths\n          const newD = d.replace(/([ML])\\s*([+-]?\\d*\\.?\\d+)\\s*,?\\s*([+-]?\\d*\\.?\\d+)/g, (match, command, x, y) => {\n            return `${command}${parseFloat(x) + 20},${parseFloat(y) + 20}`\n          })\n          clone.setAttribute('d', newD)\n        }\n      } else if (target.tagName === 'text') {\n        const x = parseFloat(target.getAttribute('x') || 0)\n        const y = parseFloat(target.getAttribute('y') || 0)\n        clone.setAttribute('x', x + 20)\n        clone.setAttribute('y', y + 20)\n      }\n      \n      canvas.appendChild(clone)\n    }\n  }\n  \n  function handleFillClick(e) {\n    if (toolkit.operation !== 'fill') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      if (target.tagName === 'line') {\n        target.setAttribute('stroke', toolkit.color)\n      } else {\n        target.setAttribute('fill', toolkit.color)\n      }\n    }\n  }\n  \n  function handleDeleteClick(e) {\n    if (toolkit.operation !== 'delete') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      target.remove()\n    }\n  }\n  \n  function handleMouseDown(e) {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return\n    \n    isDrawing = true\n    const rect = canvas.getBoundingClientRect()\n    startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n  }\n  \n  function handleMouseUp(e) {\n    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return\n    \n    isDrawing = false\n    const rect = canvas.getBoundingClientRect()\n    const endPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n    \n    if (toolkit.operation === 'line') {\n      // Create SVG line element\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      \n      const dx = endPoint.x - startPoint.x\n      const dy = endPoint.y - startPoint.y\n      const length = Math.sqrt(dx * dx + dy * dy)\n      \n      if (length < toolkit.lineWidth) {\n        // Extend line to match line width\n        const angle = Math.atan2(dy, dx)\n        endPoint.x = startPoint.x + Math.cos(angle) * toolkit.lineWidth\n        endPoint.y = startPoint.y + Math.sin(angle) * toolkit.lineWidth\n      }\n      \n      line.setAttribute('x1', startPoint.x)\n      line.setAttribute('y1', startPoint.y)\n      line.setAttribute('x2', endPoint.x)\n      line.setAttribute('y2', endPoint.y)\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', toolkit.lineWidth)\n      line.setAttribute('stroke-linecap', 'round')\n      \n      canvas.appendChild(line)\n    } else if (toolkit.operation === 'rect') {\n      // Create SVG rect element\n      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      let width = Math.abs(endPoint.x - startPoint.x)\n      let height = Math.abs(endPoint.y - startPoint.y)\n      \n      if (width < toolkit.lineWidth) {\n        width = toolkit.lineWidth\n      }\n      if (height < toolkit.lineWidth) {\n        height = toolkit.lineWidth\n      }\n      \n      rectElement.setAttribute('x', x)\n      rectElement.setAttribute('y', y)\n      rectElement.setAttribute('width', width)\n      rectElement.setAttribute('height', height)\n      rectElement.setAttribute('fill', 'white')\n      rectElement.setAttribute('stroke', toolkit.color)\n      rectElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(rectElement)\n    } else if (toolkit.operation === 'circle') {\n      // Create SVG circle element\n      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      let width = Math.abs(endPoint.x - startPoint.x)\n      let height = Math.abs(endPoint.y - startPoint.y)\n      \n      if (width < toolkit.lineWidth) {\n        width = toolkit.lineWidth\n      }\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n      \n      circleElement.setAttribute('cx', centerX)\n      circleElement.setAttribute('cy', centerY)\n      circleElement.setAttribute('r', radius)\n      circleElement.setAttribute('fill', 'white')\n      circleElement.setAttribute('stroke', toolkit.color)\n      circleElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(circleElement)\n    } else if (toolkit.operation === 'ellipse') {\n      // Create SVG ellipse element\n      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      let width = Math.abs(endPoint.x - startPoint.x)\n      let height = Math.abs(endPoint.y - startPoint.y)\n      \n      if (width < toolkit.lineWidth) {\n        width = toolkit.lineWidth\n      }\n      if (height < toolkit.lineWidth) {\n        height = toolkit.lineWidth\n      }\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n      \n      ellipseElement.setAttribute('cx', centerX)\n      ellipseElement.setAttribute('cy', centerY)\n      ellipseElement.setAttribute('rx', rx)\n      ellipseElement.setAttribute('ry', ry)\n      ellipseElement.setAttribute('fill', 'white')\n      ellipseElement.setAttribute('stroke', toolkit.color)\n      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(ellipseElement)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```"
        },
        {
          "type": "text",
          "text": "When the radius of the circle is less than half line width, keep it to be half line width. When the x or y radius of the ellipse is less than half line width, keep it to be half line width. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
}
```

## Response
```javascript
index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = document.querySelector('.canvas')
  
  let isDrawing = false
  let startPoint = { x: 0, y: 0 }
  
  toolkit.on('operation-change', (operation) => {
    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
      canvas.addEventListener('mousedown', handleMouseDown)
      canvas.addEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'delete') {
      canvas.addEventListener('click', handleDeleteClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'fill') {
      canvas.addEventListener('click', handleFillClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'copy') {
      canvas.addEventListener('click', handleCopyClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
    } else {
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    }
  })
  
  function handleCopyClick(e) {
    if (toolkit.operation !== 'copy') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      const clone = target.cloneNode(true)
      
      // Offset the copied shape by 20px right and 20px down
      if (target.tagName === 'line') {
        const x1 = parseFloat(target.getAttribute('x1'))
        const y1 = parseFloat(target.getAttribute('y1'))
        const x2 = parseFloat(target.getAttribute('x2'))
        const y2 = parseFloat(target.getAttribute('y2'))
        clone.setAttribute('x1', x1 + 20)
        clone.setAttribute('y1', y1 + 20)
        clone.setAttribute('x2', x2 + 20)
        clone.setAttribute('y2', y2 + 20)
      } else if (target.tagName === 'rect') {
        const x = parseFloat(target.getAttribute('x'))
        const y = parseFloat(target.getAttribute('y'))
        clone.setAttribute('x', x + 20)
        clone.setAttribute('y', y + 20)
      } else if (target.tagName === 'circle') {
        const cx = parseFloat(target.getAttribute('cx'))
        const cy = parseFloat(target.getAttribute('cy'))
        clone.setAttribute('cx', cx + 20)
        clone.setAttribute('cy', cy + 20)
      } else if (target.tagName === 'ellipse') {
        const cx = parseFloat(target.getAttribute('cx'))
        const cy = parseFloat(target.getAttribute('cy'))
        clone.setAttribute('cx', cx + 20)
        clone.setAttribute('cy', cy + 20)
      } else if (target.tagName === 'polygon' || target.tagName === 'polyline') {
        const points = target.getAttribute('points')
        if (points) {
          const newPoints = points.split(/\s+/).map(point => {
            const [x, y] = point.split(',').map(Number)
            return `${x + 20},${y + 20}`
          }).join(' ')
          clone.setAttribute('points', newPoints)
        }
      } else if (target.tagName === 'path') {
        const d = target.getAttribute('d')
        if (d) {
          // Simple path transformation for basic paths
          const newD = d.replace(/([ML])\s*([+-]?\d*\.?\d+)\s*,?\s*([+-]?\d*\.?\d+)/g, (match, command, x, y) => {
            return `${command}${parseFloat(x) + 20},${parseFloat(y) + 20}`
          })
          clone.setAttribute('d', newD)
        }
      } else if (target.tagName === 'text') {
        const x = parseFloat(target.getAttribute('x') || 0)
        const y = parseFloat(target.getAttribute('y') || 0)
        clone.setAttribute('x', x + 20)
        clone.setAttribute('y', y + 20)
      }
      
      canvas.appendChild(clone)
    }
  }
  
  function handleFillClick(e) {
    if (toolkit.operation !== 'fill') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      if (target.tagName === 'line') {
        target.setAttribute('stroke', toolkit.color)
      } else {
        target.setAttribute('fill', toolkit.color)
      }
    }
  }
  
  function handleDeleteClick(e) {
    if (toolkit.operation !== 'delete') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      target.remove()
    }
  }
  
  function handleMouseDown(e) {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return
    
    isDrawing = true
    const rect = canvas.getBoundingClientRect()
    startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
  }
  
  function handleMouseUp(e) {
    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return
    
    isDrawing = false
    const rect = canvas.getBoundingClientRect()
    const endPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
    
    if (toolkit.operation === 'line') {
      // Create SVG line element
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      
      const dx = endPoint.x - startPoint.x
      const dy = endPoint.y - startPoint.y
      const length = Math.sqrt(dx * dx + dy * dy)
      
      if (length < toolkit.lineWidth) {
        // Extend line to match line width
        const angle = Math.atan2(dy, dx)
        endPoint.x = startPoint.x + Math.cos(angle) * toolkit.lineWidth
        endPoint.y = startPoint.y + Math.sin(angle) * toolkit.lineWidth
      }
      
      line.setAttribute('x1', startPoint.x)
      line.setAttribute('y1', startPoint.y)
      line.setAttribute('x2', endPoint.x)
      line.setAttribute('y2', endPoint.y)
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', toolkit.lineWidth)
      line.setAttribute('stroke-linecap', 'round')
      
      canvas.appendChild(line)
    } else if (toolkit.operation === 'rect') {
      // Create SVG rect element
      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      let width = Math.abs(endPoint.x - startPoint.x)
      let height = Math.abs(endPoint.y - startPoint.y)
      
      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
      }
      if (height < toolkit.lineWidth) {
        height = toolkit.lineWidth
      }
      
      rectElement.setAttribute('x', x)
      rectElement.setAttribute('y', y)
      rectElement.setAttribute('width', width)
      rectElement.setAttribute('height', height)
      rectElement.setAttribute('fill', 'white')
      rectElement.setAttribute('stroke', toolkit.color)
      rectElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(rectElement)
    } else if (toolkit.operation === 'circle') {
      // Create SVG circle element
      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      let width = Math.abs(endPoint.x - startPoint.x)
      let height = Math.abs(endPoint.y - startPoint.y)
      
      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
      }
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      let radius = width / 2
      
      // Ensure radius is at least half the line width
      const minRadius = toolkit.lineWidth / 2
      if (radius < minRadius) {
        radius = minRadius
      }
      
      circleElement.setAttribute('cx', centerX)
      circleElement.setAttribute('cy', centerY)
      circleElement.setAttribute('r', radius)
      circleElement.setAttribute('fill', 'white')
      circleElement.setAttribute('stroke', toolkit.color)
      circleElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(circleElement)
    } else if (toolkit.operation === 'ellipse') {
      // Create SVG ellipse element
      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      let width = Math.abs(endPoint.x - startPoint.x)
      let height = Math.abs(endPoint.y - startPoint.y)
      
      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
      }
      if (height < toolkit.lineWidth) {
        height = toolkit.lineWidth
      }
      
      const centerX = x + width / 2
      const centerY = y + height / 2
      let rx = width / 2
      let ry = height / 2
      
      // Ensure rx and ry are at least half the line width
      const minRadius = toolkit.lineWidth / 2
      if (rx < minRadius) {
        rx = minRadius
      }
      if (ry < minRadius) {
        ry = minRadius
      }
      
      ellipseElement.setAttribute('cx', centerX)
      ellipseElement.setAttribute('cy', centerY)
      ellipseElement.setAttribute('rx', rx)
      ellipseElement.setAttribute('ry', ry)
      ellipseElement.setAttribute('fill', 'white')
      ellipseElement.setAttribute('stroke', toolkit.color)
      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(ellipseElement)
    }
  }
})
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
          "text": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = document.querySelector('.canvas')\n  \n  let isDrawing = false\n  let startPoint = { x: 0, y: 0 }\n  \n  toolkit.on('operation-change', (operation) => {\n    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n      canvas.addEventListener('mousedown', handleMouseDown)\n      canvas.addEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    } else if (operation === 'delete') {\n      canvas.addEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleFillClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    } else if (operation === 'fill') {\n      canvas.addEventListener('click', handleFillClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    } else if (operation === 'copy') {\n      canvas.addEventListener('click', handleCopyClick)\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n    } else {\n      canvas.removeEventListener('mousedown', handleMouseDown)\n      canvas.removeEventListener('mouseup', handleMouseUp)\n      canvas.removeEventListener('click', handleDeleteClick)\n      canvas.removeEventListener('click', handleFillClick)\n      canvas.removeEventListener('click', handleCopyClick)\n    }\n  })\n  \n  function handleCopyClick(e) {\n    if (toolkit.operation !== 'copy') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      const clone = target.cloneNode(true)\n      \n      // Offset the copied shape by 20px right and 20px down\n      if (target.tagName === 'line') {\n        const x1 = parseFloat(target.getAttribute('x1'))\n        const y1 = parseFloat(target.getAttribute('y1'))\n        const x2 = parseFloat(target.getAttribute('x2'))\n        const y2 = parseFloat(target.getAttribute('y2'))\n        clone.setAttribute('x1', x1 + 20)\n        clone.setAttribute('y1', y1 + 20)\n        clone.setAttribute('x2', x2 + 20)\n        clone.setAttribute('y2', y2 + 20)\n      } else if (target.tagName === 'rect') {\n        const x = parseFloat(target.getAttribute('x'))\n        const y = parseFloat(target.getAttribute('y'))\n        clone.setAttribute('x', x + 20)\n        clone.setAttribute('y', y + 20)\n      } else if (target.tagName === 'circle') {\n        const cx = parseFloat(target.getAttribute('cx'))\n        const cy = parseFloat(target.getAttribute('cy'))\n        clone.setAttribute('cx', cx + 20)\n        clone.setAttribute('cy', cy + 20)\n      } else if (target.tagName === 'ellipse') {\n        const cx = parseFloat(target.getAttribute('cx'))\n        const cy = parseFloat(target.getAttribute('cy'))\n        clone.setAttribute('cx', cx + 20)\n        clone.setAttribute('cy', cy + 20)\n      } else if (target.tagName === 'polygon' || target.tagName === 'polyline') {\n        const points = target.getAttribute('points')\n        if (points) {\n          const newPoints = points.split(/\\s+/).map(point => {\n            const [x, y] = point.split(',').map(Number)\n            return `${x + 20},${y + 20}`\n          }).join(' ')\n          clone.setAttribute('points', newPoints)\n        }\n      } else if (target.tagName === 'path') {\n        const d = target.getAttribute('d')\n        if (d) {\n          // Simple path transformation for basic paths\n          const newD = d.replace(/([ML])\\s*([+-]?\\d*\\.?\\d+)\\s*,?\\s*([+-]?\\d*\\.?\\d+)/g, (match, command, x, y) => {\n            return `${command}${parseFloat(x) + 20},${parseFloat(y) + 20}`\n          })\n          clone.setAttribute('d', newD)\n        }\n      } else if (target.tagName === 'text') {\n        const x = parseFloat(target.getAttribute('x') || 0)\n        const y = parseFloat(target.getAttribute('y') || 0)\n        clone.setAttribute('x', x + 20)\n        clone.setAttribute('y', y + 20)\n      }\n      \n      canvas.appendChild(clone)\n    }\n  }\n  \n  function handleFillClick(e) {\n    if (toolkit.operation !== 'fill') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      if (target.tagName === 'line') {\n        target.setAttribute('stroke', toolkit.color)\n      } else {\n        target.setAttribute('fill', toolkit.color)\n      }\n    }\n  }\n  \n  function handleDeleteClick(e) {\n    if (toolkit.operation !== 'delete') return\n    \n    const target = e.target\n    if (target && target !== canvas && (\n      target.tagName === 'line' || \n      target.tagName === 'rect' || \n      target.tagName === 'circle' || \n      target.tagName === 'ellipse' ||\n      target.tagName === 'polygon' ||\n      target.tagName === 'polyline' ||\n      target.tagName === 'path' ||\n      target.tagName === 'text'\n    )) {\n      target.remove()\n    }\n  }\n  \n  function handleMouseDown(e) {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return\n    \n    isDrawing = true\n    const rect = canvas.getBoundingClientRect()\n    startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n  }\n  \n  function handleMouseUp(e) {\n    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return\n    \n    isDrawing = false\n    const rect = canvas.getBoundingClientRect()\n    const endPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n    \n    if (toolkit.operation === 'line') {\n      // Create SVG line element\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      \n      const dx = endPoint.x - startPoint.x\n      const dy = endPoint.y - startPoint.y\n      const length = Math.sqrt(dx * dx + dy * dy)\n      \n      if (length < toolkit.lineWidth) {\n        // Extend line to match line width\n        const angle = Math.atan2(dy, dx)\n        endPoint.x = startPoint.x + Math.cos(angle) * toolkit.lineWidth\n        endPoint.y = startPoint.y + Math.sin(angle) * toolkit.lineWidth\n      }\n      \n      line.setAttribute('x1', startPoint.x)\n      line.setAttribute('y1', startPoint.y)\n      line.setAttribute('x2', endPoint.x)\n      line.setAttribute('y2', endPoint.y)\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', toolkit.lineWidth)\n      line.setAttribute('stroke-linecap', 'round')\n      \n      canvas.appendChild(line)\n    } else if (toolkit.operation === 'rect') {\n      // Create SVG rect element\n      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      let width = Math.abs(endPoint.x - startPoint.x)\n      let height = Math.abs(endPoint.y - startPoint.y)\n      \n      if (width < toolkit.lineWidth) {\n        width = toolkit.lineWidth\n      }\n      if (height < toolkit.lineWidth) {\n        height = toolkit.lineWidth\n      }\n      \n      rectElement.setAttribute('x', x)\n      rectElement.setAttribute('y', y)\n      rectElement.setAttribute('width', width)\n      rectElement.setAttribute('height', height)\n      rectElement.setAttribute('fill', 'white')\n      rectElement.setAttribute('stroke', toolkit.color)\n      rectElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(rectElement)\n    } else if (toolkit.operation === 'circle') {\n      // Create SVG circle element\n      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      let width = Math.abs(endPoint.x - startPoint.x)\n      let height = Math.abs(endPoint.y - startPoint.y)\n      \n      if (width < toolkit.lineWidth) {\n        width = toolkit.lineWidth\n      }\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      let radius = width / 2\n      \n      // Ensure radius is at least half the line width\n      const minRadius = toolkit.lineWidth / 2\n      if (radius < minRadius) {\n        radius = minRadius\n      }\n      \n      circleElement.setAttribute('cx', centerX)\n      circleElement.setAttribute('cy', centerY)\n      circleElement.setAttribute('r', radius)\n      circleElement.setAttribute('fill', 'white')\n      circleElement.setAttribute('stroke', toolkit.color)\n      circleElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(circleElement)\n    } else if (toolkit.operation === 'ellipse') {\n      // Create SVG ellipse element\n      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      const x = Math.min(startPoint.x, endPoint.x)\n      const y = Math.min(startPoint.y, endPoint.y)\n      let width = Math.abs(endPoint.x - startPoint.x)\n      let height = Math.abs(endPoint.y - startPoint.y)\n      \n      if (width < toolkit.lineWidth) {\n        width = toolkit.lineWidth\n      }\n      if (height < toolkit.lineWidth) {\n        height = toolkit.lineWidth\n      }\n      \n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      let rx = width / 2\n      let ry = height / 2\n      \n      // Ensure rx and ry are at least half the line width\n      const minRadius = toolkit.lineWidth / 2\n      if (rx < minRadius) {\n        rx = minRadius\n      }\n      if (ry < minRadius) {\n        ry = minRadius\n      }\n      \n      ellipseElement.setAttribute('cx', centerX)\n      ellipseElement.setAttribute('cy', centerY)\n      ellipseElement.setAttribute('rx', rx)\n      ellipseElement.setAttribute('ry', ry)\n      ellipseElement.setAttribute('fill', 'white')\n      ellipseElement.setAttribute('stroke', toolkit.color)\n      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)\n      \n      canvas.appendChild(ellipseElement)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```"
        },
        {
          "type": "text",
          "text": "When the radius of the circle is less than half line width, keep it to be half line width. When the x or y radius of the ellipse is less than half line width, keep it to be half line width. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 9\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec \nRunning 48 tests using 6 workers\n  1) [chromium] › test/task-9.spec.js:72:1 › create minimal ellipse 4 ──────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"45.5\"\n    Received: \"53.5\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse rx=\"4.5\" ry=\"4.5\" cx=\"53.5\" cy=\"53.5\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></ellipse>\n          - unexpected value \"53.5\"\n      81 |\n      82 |   await expect(shape).toBeAttached()\n    > 83 |   await expect(shape).toHaveAttribute('cx', '45.5')\n         |                       ^\n      84 |   await expect(shape).toHaveAttribute('cy', '45.5')\n      85 |   await expect(shape).toHaveAttribute('rx', '4.5')\n      86 |   await expect(shape).toHaveAttribute('ry', '4.5')\n        at ./task-9.spec.js:83:23\n    Error Context: test-results/task-9-create-minimal-ellipse-4-chromium/error-context.md\n  2) [chromium] › test/task-9.spec.js:89:1 › create minimal circle ─────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('circle')\n    Expected: \"54.5\"\n    Received: \"50\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('circle')\n        9 × locator resolved to <circle cy=\"50\" r=\"4.5\" cx=\"54.5\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></circle>\n          - unexpected value \"50\"\n       98 |   await expect(shape).toBeAttached()\n       99 |   await expect(shape).toHaveAttribute('cx', '54.5')\n    > 100 |   await expect(shape).toHaveAttribute('cy', '54.5')\n          |                       ^\n      101 |   await expect(shape).toHaveAttribute('r', '4.5')\n      102 | })\n      103 |\n        at ./task-9.spec.js:100:23\n    Error Context: test-results/task-9-create-minimal-circle-chromium/error-context.md\n  3) [chromium] › test/task-9.spec.js:104:1 › create minimal circle 1 ──────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('circle')\n    Expected: \"45.5\"\n    Received: \"53.5\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('circle')\n        9 × locator resolved to <circle r=\"4.5\" cx=\"53.5\" cy=\"49.5\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></circle>\n          - unexpected value \"53.5\"\n      113 |\n      114 |   await expect(shape).toBeAttached()\n    > 115 |   await expect(shape).toHaveAttribute('cx', '45.5')\n          |                       ^\n      116 |   await expect(shape).toHaveAttribute('cy', '45.5')\n      117 |   await expect(shape).toHaveAttribute('r', '4.5')\n      118 | })\n        at ./task-9.spec.js:115:23\n    Error Context: test-results/task-9-create-minimal-circle-1-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-9.spec.js:72:1 › create minimal ellipse 4 ───────────────────────────────\n    [chromium] › test/task-9.spec.js:89:1 › create minimal circle ──────────────────────────────────\n    [chromium] › test/task-9.spec.js:104:1 › create minimal circle 1 ───────────────────────────────\n  45 passed (8.0s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
}
```

## Response
Looking at the test failures, the issue is with how the center coordinates (cx, cy) are calculated when the radius is constrained to be at least half the line width. The tests expect the center to be at the midpoint of the original drag coordinates, not adjusted for the minimum size.

```javascript
index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = document.querySelector('.canvas')
  
  let isDrawing = false
  let startPoint = { x: 0, y: 0 }
  
  toolkit.on('operation-change', (operation) => {
    if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
      canvas.addEventListener('mousedown', handleMouseDown)
      canvas.addEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'delete') {
      canvas.addEventListener('click', handleDeleteClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'fill') {
      canvas.addEventListener('click', handleFillClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleCopyClick)
    } else if (operation === 'copy') {
      canvas.addEventListener('click', handleCopyClick)
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
    } else {
      canvas.removeEventListener('mousedown', handleMouseDown)
      canvas.removeEventListener('mouseup', handleMouseUp)
      canvas.removeEventListener('click', handleDeleteClick)
      canvas.removeEventListener('click', handleFillClick)
      canvas.removeEventListener('click', handleCopyClick)
    }
  })
  
  function handleCopyClick(e) {
    if (toolkit.operation !== 'copy') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      const clone = target.cloneNode(true)
      
      // Offset the copied shape by 20px right and 20px down
      if (target.tagName === 'line') {
        const x1 = parseFloat(target.getAttribute('x1'))
        const y1 = parseFloat(target.getAttribute('y1'))
        const x2 = parseFloat(target.getAttribute('x2'))
        const y2 = parseFloat(target.getAttribute('y2'))
        clone.setAttribute('x1', x1 + 20)
        clone.setAttribute('y1', y1 + 20)
        clone.setAttribute('x2', x2 + 20)
        clone.setAttribute('y2', y2 + 20)
      } else if (target.tagName === 'rect') {
        const x = parseFloat(target.getAttribute('x'))
        const y = parseFloat(target.getAttribute('y'))
        clone.setAttribute('x', x + 20)
        clone.setAttribute('y', y + 20)
      } else if (target.tagName === 'circle') {
        const cx = parseFloat(target.getAttribute('cx'))
        const cy = parseFloat(target.getAttribute('cy'))
        clone.setAttribute('cx', cx + 20)
        clone.setAttribute('cy', cy + 20)
      } else if (target.tagName === 'ellipse') {
        const cx = parseFloat(target.getAttribute('cx'))
        const cy = parseFloat(target.getAttribute('cy'))
        clone.setAttribute('cx', cx + 20)
        clone.setAttribute('cy', cy + 20)
      } else if (target.tagName === 'polygon' || target.tagName === 'polyline') {
        const points = target.getAttribute('points')
        if (points) {
          const newPoints = points.split(/\s+/).map(point => {
            const [x, y] = point.split(',').map(Number)
            return `${x + 20},${y + 20}`
          }).join(' ')
          clone.setAttribute('points', newPoints)
        }
      } else if (target.tagName === 'path') {
        const d = target.getAttribute('d')
        if (d) {
          // Simple path transformation for basic paths
          const newD = d.replace(/([ML])\s*([+-]?\d*\.?\d+)\s*,?\s*([+-]?\d*\.?\d+)/g, (match, command, x, y) => {
            return `${command}${parseFloat(x) + 20},${parseFloat(y) + 20}`
          })
          clone.setAttribute('d', newD)
        }
      } else if (target.tagName === 'text') {
        const x = parseFloat(target.getAttribute('x') || 0)
        const y = parseFloat(target.getAttribute('y') || 0)
        clone.setAttribute('x', x + 20)
        clone.setAttribute('y', y + 20)
      }
      
      canvas.appendChild(clone)
    }
  }
  
  function handleFillClick(e) {
    if (toolkit.operation !== 'fill') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      if (target.tagName === 'line') {
        target.setAttribute('stroke', toolkit.color)
      } else {
        target.setAttribute('fill', toolkit.color)
      }
    }
  }
  
  function handleDeleteClick(e) {
    if (toolkit.operation !== 'delete') return
    
    const target = e.target
    if (target && target !== canvas && (
      target.tagName === 'line' || 
      target.tagName === 'rect' || 
      target.tagName === 'circle' || 
      target.tagName === 'ellipse' ||
      target.tagName === 'polygon' ||
      target.tagName === 'polyline' ||
      target.tagName === 'path' ||
      target.tagName === 'text'
    )) {
      target.remove()
    }
  }
  
  function handleMouseDown(e) {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse') return
    
    isDrawing = true
    const rect = canvas.getBoundingClientRect()
    startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
  }
  
  function handleMouseUp(e) {
    if (!isDrawing || (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle' && toolkit.operation !== 'ellipse')) return
    
    isDrawing = false
    const rect = canvas.getBoundingClientRect()
    const endPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }
    
    if (toolkit.operation === 'line') {
      // Create SVG line element
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      
      const dx = endPoint.x - startPoint.x
      const dy = endPoint.y - startPoint.y
      const length = Math.sqrt(dx * dx + dy * dy)
      
      if (length < toolkit.lineWidth) {
        // Extend line to match line width
        const angle = Math.atan2(dy, dx)
        endPoint.x = startPoint.x + Math.cos(angle) * toolkit.lineWidth
        endPoint.y = startPoint.y + Math.sin(angle) * toolkit.lineWidth
      }
      
      line.setAttribute('x1', startPoint.x)
      line.setAttribute('y1', startPoint.y)
      line.setAttribute('x2', endPoint.x)
      line.setAttribute('y2', endPoint.y)
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', toolkit.lineWidth)
      line.setAttribute('stroke-linecap', 'round')
      
      canvas.appendChild(line)
    } else if (toolkit.operation === 'rect') {
      // Create SVG rect element
      const rectElement = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      const x = Math.min(startPoint.x, endPoint.x)
      const y = Math.min(startPoint.y, endPoint.y)
      let width = Math.abs(endPoint.x - startPoint.x)
      let height = Math.abs(endPoint.y - startPoint.y)
      
      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
      }
      if (height < toolkit.lineWidth) {
        height = toolkit.lineWidth
      }
      
      rectElement.setAttribute('x', x)
      rectElement.setAttribute('y', y)
      rectElement.setAttribute('width', width)
      rectElement.setAttribute('height', height)
      rectElement.setAttribute('fill', 'white')
      rectElement.setAttribute('stroke', toolkit.color)
      rectElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(rectElement)
    } else if (toolkit.operation === 'circle') {
      // Create SVG circle element
      const circleElement = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      
      // Calculate center from original drag coordinates
      const centerX = (startPoint.x + endPoint.x) / 2
      const centerY = (startPoint.y + endPoint.y) / 2
      
      // Calculate radius from drag width
      const width = Math.abs(endPoint.x - startPoint.x)
      let radius = width / 2
      
      // Ensure radius is at least half the line width
      const minRadius = toolkit.lineWidth / 2
      if (radius < minRadius) {
        radius = minRadius
      }
      
      circleElement.setAttribute('cx', centerX)
      circleElement.setAttribute('cy', centerY)
      circleElement.setAttribute('r', radius)
      circleElement.setAttribute('fill', 'white')
      circleElement.setAttribute('stroke', toolkit.color)
      circleElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(circleElement)
    } else if (toolkit.operation === 'ellipse') {
      // Create SVG ellipse element
      const ellipseElement = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      
      // Calculate center from original drag coordinates
      const centerX = (startPoint.x + endPoint.x) / 2
      const centerY = (startPoint.y + endPoint.y) / 2
      
      // Calculate radii from drag dimensions
      const width = Math.abs(endPoint.x - startPoint.x)
      const height = Math.abs(endPoint.y - startPoint.y)
      let rx = width / 2
      let ry = height / 2
      
      // Ensure rx and ry are at least half the line width
      const minRadius = toolkit.lineWidth / 2
      if (rx < minRadius) {
        rx = minRadius
      }
      if (ry < minRadius) {
        ry = minRadius
      }
      
      ellipseElement.setAttribute('cx', centerX)
      ellipseElement.setAttribute('cy', centerY)
      ellipseElement.setAttribute('rx', rx)
      ellipseElement.setAttribute('ry', ry)
      ellipseElement.setAttribute('fill', 'white')
      ellipseElement.setAttribute('stroke', toolkit.color)
      ellipseElement.setAttribute('stroke-width', toolkit.lineWidth)
      
      canvas.appendChild(ellipseElement)
    }
  }
})
```

```scss
common/Canvas.scss
.canvas {
  flex: 1;
  background-color: #eee;

  // & > * {
  //   transform-origin: center;
  // }
}
```

```javascript
common/Toolkit.js
import { EventEmitter } from './util'

export class Toolkit extends EventEmitter {
  /**
   * @param {string} toolkitSelector
   */
  constructor(toolkitSelector) {
    super()

    // @ts-ignore
    this.root = document.querySelector(toolkitSelector)

    this.bindEvents()
  }

  bindEvents() {
    const { root } = this
    root.querySelectorAll('input[name="operation"]').forEach((el) => {
      el.addEventListener('change', () => {
        console.log('[change]', el)

        // @ts-ignore
        this.operationInput = el
        this.emit('operation-change', this.operation)
      })
    })

    const moveLabel = root.querySelector('.move')
    let prevLabel = null
    let isPressingBlankspace = false
    document.addEventListener('keydown', (e) => {
      if (!isPressingBlankspace && e.key === ' ') {
        isPressingBlankspace = true
        prevLabel = this.operationInput?.parentElement
        console.log({ isPressingBlankspace, prevLabel })
        // @ts-ignore
        moveLabel?.click()
      }
    })

    document.addEventListener('keyup', (e) => {
      if (e.key === ' ') {
        isPressingBlankspace = false
        console.log({ isPressingBlankspace, prevLabel })
        prevLabel?.click()
      }
    })
  }

  /** @type {HTMLElement} */
  root

  /** @return {string | null | undefined} */
  get operation() {
    return this.operationInput?.value
  }

  /** @return {number} */
  get lineWidth() {
    return parseFloat(this.lineWidthInput.value)
  }

  /** @return {string} */
  get color() {
    return this.colorInput.value
  }

  //////////////////////////////////////////////////////////////////////////////
  // Controls
  //////////////////////////////////////////////////////////////////////////////
  /** @return {HTMLInputElement | null} */
  get operationInput() {
    // @ts-ignore
    return this._operationInput
  }

  /** @param {HTMLInputElement} _operationInput */
  set operationInput(_operationInput) {
    this._operationInput = _operationInput
  }

  /** @return {HTMLInputElement} */
  get lineWidthInput() {
    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')
    // @ts-ignore
    return this._lineWidthInput
  }

  /** @return {HTMLInputElement} */
  get colorInput() {
    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')
    // @ts-ignore
    return this._colorInput
  }
}
```

```scss
common/Toolkit.scss
$move-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>");
$rotate-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>");
$zoom-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>");
$copy-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>");
$delete-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>");
$fill-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='-3 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>");

$rect-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>");
$circle-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>");
$ellipse-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>");
$triangle-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>");
$trapezoid-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>");
$hexagon-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>");
$line-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>");
$polyline-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>");
$curve-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>");
$text-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>");

.toolkit {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 4px;

  .shape,
  .operation {
    display: flex;
    gap: 8px;
  }

  input[type='radio'] {
    appearance: none;
    width: 0;
    height: 0;
    margin: 0;
    padding: 0;
  }

  label {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 32px;
    height: 32px;
    transition: background-color 0.2s;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;

    &:hover {
      background-color: rgba(0, 0, 0, 0.1);
    }
  }

  label:has(input[type='radio']:checked) {
    background-color: rgba(0, 0, 0, 0.2);
  }

  label.rect {
    background-image: $rect-icon;
  }

  label.circle {
    background-image: $circle-icon;
  }

  label.ellipse {
    background-image: $ellipse-icon;
  }

  label.triangle {
    background-image: $triangle-icon;
  }

  label.trapezoid {
    background-image: $trapezoid-icon;
  }

  label.hexagon {
    background-image: $hexagon-icon;
  }

  label.line {
    background-image: $line-icon;
  }

  label.polyline {
    background-image: $polyline-icon;
  }

  label.curve {
    background-image: $curve-icon;
  }

  label.text {
    background-image: $text-icon;
  }

  label.move {
    background-image: $move-icon;
  }

  label.rotate {
    background-image: $rotate-icon;
  }

  label.zoom {
    background-image: $zoom-icon;
  }

  label.copy {
    background-image: $copy-icon;
  }

  label.delete {
    background-image: $delete-icon;
  }

  label.fill {
    background-image: $fill-icon;
  }

  &:has(input[type='radio'][value='move']:checked) + .canvas > * {
    cursor: $move-icon 16 16, auto;
  }

  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {
    cursor: $zoom-icon 16 16, auto;
  }

  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {
    cursor: $rotate-icon 16 16, auto;
  }

  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {
    cursor: $copy-icon 16 16, auto;
  }

  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {
    cursor: $delete-icon 16 16, auto;
  }

  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {
    cursor: $fill-icon 16 16, auto;
  }
}
```

```scss
common/config.scss
$color: black;
$bgColor: white;

body {
  margin: 0;
  color: $color;
  background-color: $bgColor;
}

.root {
  display: flex;
  flex-direction: column;
  width: 100vw;
  height: 100vh;
  overflow: hidden;
}
```

```javascript
common/util.js
export class EventEmitter {
  constructor() {
    this.events = new Map()
  }

  /**
   * @param {string} event
   * @param {any} callback
   */
  on(event, callback) {
    if (!this.events.has(event)) {
      this.events.set(event, [])
    }
    this.events.get(event).push(callback)
    return this
  }

  /**
   * @param {string} event
   * @param {any[]} args
   */
  emit(event, ...args) {
    if (!this.events.has(event)) {
      return false
    }

    this.events.get(event).forEach((callback) => {
      callback.apply(this, args)
    })
    return true
  }

  /**
   * @param {string} event
   * @param {any} callback
   */
  once(event, callback) {
    const wrapper = (...args) => {
      callback.apply(this, args)
      this.off(event, wrapper)
    }
    return this.on(event, wrapper)
  }

  /**
   * @param {string} event
   * @param {any} callback
   */
  off(event, callback) {
    if (!this.events.has(event)) {
      return this
    }

    if (!callback) {
      this.events.delete(event)
      return this
    }

    const listeners = this.events.get(event)
    const filteredListeners = listeners.filter((cb) => cb !== callback)

    if (filteredListeners.length) {
      this.events.set(event, filteredListeners)
    } else {
      this.events.delete(event)
    }

    return this
  }

  listenerCount(event) {
    if (!this.events.has(event)) {
      return 0
    }
    return this.events.get(event).length
  }

  rawListeners(event) {
    return this.events.get(event) || []
  }
}
```

```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench Draw</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <div class="toolkit">
        <div class="shape">
          <label title="Rect" class="rect">
            <input value="rect" type="radio" name="operation" />
          </label>
          <label title="Circle" class="circle">
            <input value="circle" type="radio" name="operation" />
          </label>
          <label title="Ellipse" class="ellipse">
            <input value="ellipse" type="radio" name="operation" />
          </label>
          <label title="Triangle" class="triangle">
            <input value="triangle" type="radio" name="operation" />
          </label>
          <label title="Trapezoid" class="trapezoid">
            <input value="trapezoid" type="radio" name="operation" />
          </label>
          <label title="Hexagon" class="hexagon">
            <input value="hexagon" type="radio" name="operation" />
          </label>
          <label title="Line" class="line">
            <input value="line" type="radio" name="operation" />
          </label>
          <label title="Polyline" class="polyline">
            <input value="polyline" type="radio" name="operation" />
          </label>
          <label title="Curve" class="curve">
            <input value="curve" type="radio" name="operation" />
          </label>
          <label title="Text" class="text">
            <input value="text" type="radio" name="operation" />
          </label>
        </div>
        <div class="prop">
          <input class="line-width" type="range" value="9" max="21" min="1" step="4" />
          <input class="color" type="color" value="#000000" />
        </div>
        <div class="operation">
          <label title="Move" class="move">
            <input value="move" type="radio" name="operation" />
          </label>
          <label title="Rotate" class="rotate">
            <input value="rotate" type="radio" name="operation" />
          </label>
          <label title="Zoom" class="zoom">
            <input value="zoom" type="radio" name="operation" />
          </label>
          <label title="Copy" class="copy">
            <input value="copy" type="radio" name="operation" />
          </label>
          <label title="Delete" class="delete">
            <input value="delete" type="radio" name="operation" />
          </label>
          <label title="Fill" class="fill">
            <input value="fill" type="radio" name="operation" />
          </label>
        </div>
      </div>
      <svg class="canvas" version="1.1" xmlns="http://www.w3.org/2000/svg"></svg>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```

```scss
index.scss
@use './common/config';
@use './common/Toolkit';
@use './common/Canvas';
```
