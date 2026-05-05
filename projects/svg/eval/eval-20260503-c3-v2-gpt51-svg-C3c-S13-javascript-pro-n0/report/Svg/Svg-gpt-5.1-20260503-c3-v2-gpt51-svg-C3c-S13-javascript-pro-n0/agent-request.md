# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Key Patterns with Examples\n\n\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n})\n\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label line, use mouse in canvas to draw a svg line (line width is '.line-width' value, line color is '.color' value). The line's start point is the point when mouse pressing down and end point is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  /** @type {SVGSVGElement | null} */
  const canvas = document.querySelector('.canvas')

  if (!canvas) return

  let isDrawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  let startPoint = { x: 0, y: 0 }

  const getSVGPoint = (svg, clientX, clientY) => {
    const point = svg.createSVGPoint()
    point.x = clientX
    point.y = clientY
    const ctm = svg.getScreenCTM()
    if (!ctm) return { x: clientX, y: clientY }
    const svgPoint = point.matrixTransform(ctm.inverse())
    return { x: svgPoint.x, y: svgPoint.y }
  }

  canvas.addEventListener('mousedown', (e) => {
    if (toolkit.operation !== 'line') return

    isDrawing = true

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    startPoint = { x, y }

    const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    line.setAttribute('x1', String(x))
    line.setAttribute('y1', String(y))
    line.setAttribute('x2', String(x))
    line.setAttribute('y2', String(y))
    line.setAttribute('stroke-width', String(toolkit.lineWidth))
    line.setAttribute('stroke', toolkit.color)
    line.setAttribute('fill', 'none')

    canvas.appendChild(line)
    currentLine = line
  })

  canvas.addEventListener('mousemove', (e) => {
    if (!isDrawing || !currentLine || toolkit.operation !== 'line') return

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    currentLine.setAttribute('x2', String(x))
    currentLine.setAttribute('y2', String(y))
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !currentLine) return

    if (toolkit.operation === 'line') {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    }

    isDrawing = false
    currentLine = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', () => {
    isDrawing = false
    currentLine = null
  })
})
```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Key Patterns with Examples\n\n\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let isDrawing = false\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getSVGPoint = (svg, clientX, clientY) => {\n    const point = svg.createSVGPoint()\n    point.x = clientX\n    point.y = clientY\n    const ctm = svg.getScreenCTM()\n    if (!ctm) return { x: clientX, y: clientY }\n    const svgPoint = point.matrixTransform(ctm.inverse())\n    return { x: svgPoint.x, y: svgPoint.y }\n  }\n\n  canvas.addEventListener('mousedown', (e) => {\n    if (toolkit.operation !== 'line') return\n\n    isDrawing = true\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n    startPoint = { x, y }\n\n    const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    line.setAttribute('x1', String(x))\n    line.setAttribute('y1', String(y))\n    line.setAttribute('x2', String(x))\n    line.setAttribute('y2', String(y))\n    line.setAttribute('stroke-width', String(toolkit.lineWidth))\n    line.setAttribute('stroke', toolkit.color)\n    line.setAttribute('fill', 'none')\n\n    canvas.appendChild(line)\n    currentLine = line\n  })\n\n  canvas.addEventListener('mousemove', (e) => {\n    if (!isDrawing || !currentLine || toolkit.operation !== 'line') return\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n    currentLine.setAttribute('x2', String(x))\n    currentLine.setAttribute('y2', String(y))\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !currentLine) return\n\n    if (toolkit.operation === 'line') {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    }\n\n    isDrawing = false\n    currentLine = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', () => {\n    isDrawing = false\n    currentLine = null\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  /** @type {SVGSVGElement | null} */
  const canvas = document.querySelector('.canvas')

  if (!canvas) return

  let isDrawing = false
  /** @type {SVGLineElement | SVGRectElement | null} */
  let currentShape = null
  let startPoint = { x: 0, y: 0 }

  const getSVGPoint = (svg, clientX, clientY) => {
    const point = svg.createSVGPoint()
    point.x = clientX
    point.y = clientY
    const ctm = svg.getScreenCTM()
    if (!ctm) return { x: clientX, y: clientY }
    const svgPoint = point.matrixTransform(ctm.inverse())
    return { x: svgPoint.x, y: svgPoint.y }
  }

  canvas.addEventListener('mousedown', (e) => {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect') return

    isDrawing = true

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('fill', 'none')

      canvas.appendChild(line)
      currentShape = line
    } else if (toolkit.operation === 'rect') {
      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rect.setAttribute('x', String(x))
      rect.setAttribute('y', String(y))
      rect.setAttribute('width', '0')
      rect.setAttribute('height', '0')
      rect.setAttribute('stroke-width', String(toolkit.lineWidth))
      rect.setAttribute('stroke', toolkit.color)
      rect.setAttribute('fill', '#ffffff')

      canvas.appendChild(rect)
      currentShape = rect
    }
  })

  canvas.addEventListener('mousemove', (e) => {
    if (!isDrawing || !currentShape || (toolkit.operation !== 'line' && toolkit.operation !== 'rect')) return

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !currentShape) return

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    }

    isDrawing = false
    currentShape = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', () => {
    isDrawing = false
    currentShape = null
  })
})
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Key Patterns with Examples\n\n\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let isDrawing = false\n  /** @type {SVGLineElement | SVGRectElement | null} */\n  let currentShape = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getSVGPoint = (svg, clientX, clientY) => {\n    const point = svg.createSVGPoint()\n    point.x = clientX\n    point.y = clientY\n    const ctm = svg.getScreenCTM()\n    if (!ctm) return { x: clientX, y: clientY }\n    const svgPoint = point.matrixTransform(ctm.inverse())\n    return { x: svgPoint.x, y: svgPoint.y }\n  }\n\n  canvas.addEventListener('mousedown', (e) => {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect') return\n\n    isDrawing = true\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('fill', 'none')\n\n      canvas.appendChild(line)\n      currentShape = line\n    } else if (toolkit.operation === 'rect') {\n      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rect.setAttribute('x', String(x))\n      rect.setAttribute('y', String(y))\n      rect.setAttribute('width', '0')\n      rect.setAttribute('height', '0')\n      rect.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rect.setAttribute('stroke', toolkit.color)\n      rect.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(rect)\n      currentShape = rect\n    }\n  })\n\n  canvas.addEventListener('mousemove', (e) => {\n    if (!isDrawing || !currentShape || (toolkit.operation !== 'line' && toolkit.operation !== 'rect')) return\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !currentShape) return\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    }\n\n    isDrawing = false\n    currentShape = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', () => {\n    isDrawing = false\n    currentShape = null\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label circle, use mouse in canvas to draw a svg circle (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The circle's center is the rect center, radius is the half rect width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  /** @type {SVGSVGElement | null} */
  const canvas = document.querySelector('.canvas')

  if (!canvas) return

  let isDrawing = false
  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | null} */
  let currentShape = null
  let startPoint = { x: 0, y: 0 }

  const getSVGPoint = (svg, clientX, clientY) => {
    const point = svg.createSVGPoint()
    point.x = clientX
    point.y = clientY
    const ctm = svg.getScreenCTM()
    if (!ctm) return { x: clientX, y: clientY }
    const svgPoint = point.matrixTransform(ctm.inverse())
    return { x: svgPoint.x, y: svgPoint.y }
  }

  canvas.addEventListener('mousedown', (e) => {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle') return

    isDrawing = true

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('fill', 'none')

      canvas.appendChild(line)
      currentShape = line
    } else if (toolkit.operation === 'rect') {
      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rect.setAttribute('x', String(x))
      rect.setAttribute('y', String(y))
      rect.setAttribute('width', '0')
      rect.setAttribute('height', '0')
      rect.setAttribute('stroke-width', String(toolkit.lineWidth))
      rect.setAttribute('stroke', toolkit.color)
      rect.setAttribute('fill', '#ffffff')

      canvas.appendChild(rect)
      currentShape = rect
    } else if (toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', String(x))
      circle.setAttribute('cy', String(y))
      circle.setAttribute('r', '0')
      circle.setAttribute('stroke-width', String(toolkit.lineWidth))
      circle.setAttribute('stroke', toolkit.color)
      circle.setAttribute('fill', '#ffffff')

      canvas.appendChild(circle)
      currentShape = circle
    }
  })

  canvas.addEventListener('mousemove', (e) => {
    if (
      !isDrawing ||
      !currentShape ||
      (toolkit.operation !== 'line' &&
        toolkit.operation !== 'rect' &&
        toolkit.operation !== 'circle')
    )
      return

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !currentShape) return

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    }

    isDrawing = false
    currentShape = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', () => {
    isDrawing = false
    currentShape = null
  })
})
```
# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Key Patterns with Examples\n\n\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let isDrawing = false\n  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | null} */\n  let currentShape = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getSVGPoint = (svg, clientX, clientY) => {\n    const point = svg.createSVGPoint()\n    point.x = clientX\n    point.y = clientY\n    const ctm = svg.getScreenCTM()\n    if (!ctm) return { x: clientX, y: clientY }\n    const svgPoint = point.matrixTransform(ctm.inverse())\n    return { x: svgPoint.x, y: svgPoint.y }\n  }\n\n  canvas.addEventListener('mousedown', (e) => {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle') return\n\n    isDrawing = true\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('fill', 'none')\n\n      canvas.appendChild(line)\n      currentShape = line\n    } else if (toolkit.operation === 'rect') {\n      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rect.setAttribute('x', String(x))\n      rect.setAttribute('y', String(y))\n      rect.setAttribute('width', '0')\n      rect.setAttribute('height', '0')\n      rect.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rect.setAttribute('stroke', toolkit.color)\n      rect.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(rect)\n      currentShape = rect\n    } else if (toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', String(x))\n      circle.setAttribute('cy', String(y))\n      circle.setAttribute('r', '0')\n      circle.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circle.setAttribute('stroke', toolkit.color)\n      circle.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(circle)\n      currentShape = circle\n    }\n  })\n\n  canvas.addEventListener('mousemove', (e) => {\n    if (\n      !isDrawing ||\n      !currentShape ||\n      (toolkit.operation !== 'line' &&\n        toolkit.operation !== 'rect' &&\n        toolkit.operation !== 'circle')\n    )\n      return\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !currentShape) return\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    }\n\n    isDrawing = false\n    currentShape = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', () => {\n    isDrawing = false\n    currentShape = null\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  /** @type {SVGSVGElement | null} */
  const canvas = document.querySelector('.canvas')

  if (!canvas) return

  let isDrawing = false
  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */
  let currentShape = null
  let startPoint = { x: 0, y: 0 }

  const getSVGPoint = (svg, clientX, clientY) => {
    const point = svg.createSVGPoint()
    point.x = clientX
    point.y = clientY
    const ctm = svg.getScreenCTM()
    if (!ctm) return { x: clientX, y: clientY }
    const svgPoint = point.matrixTransform(ctm.inverse())
    return { x: svgPoint.x, y: svgPoint.y }
  }

  canvas.addEventListener('mousedown', (e) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('fill', 'none')

      canvas.appendChild(line)
      currentShape = line
    } else if (toolkit.operation === 'rect') {
      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rect.setAttribute('x', String(x))
      rect.setAttribute('y', String(y))
      rect.setAttribute('width', '0')
      rect.setAttribute('height', '0')
      rect.setAttribute('stroke-width', String(toolkit.lineWidth))
      rect.setAttribute('stroke', toolkit.color)
      rect.setAttribute('fill', '#ffffff')

      canvas.appendChild(rect)
      currentShape = rect
    } else if (toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', String(x))
      circle.setAttribute('cy', String(y))
      circle.setAttribute('r', '0')
      circle.setAttribute('stroke-width', String(toolkit.lineWidth))
      circle.setAttribute('stroke', toolkit.color)
      circle.setAttribute('fill', '#ffffff')

      canvas.appendChild(circle)
      currentShape = circle
    } else if (toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', String(x))
      ellipse.setAttribute('cy', String(y))
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipse.setAttribute('stroke', toolkit.color)
      ellipse.setAttribute('fill', '#ffffff')

      canvas.appendChild(ellipse)
      currentShape = ellipse
    }
  })

  canvas.addEventListener('mousemove', (e) => {
    if (
      !isDrawing ||
      !currentShape ||
      (toolkit.operation !== 'line' &&
        toolkit.operation !== 'rect' &&
        toolkit.operation !== 'circle' &&
        toolkit.operation !== 'ellipse')
    )
      return

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !currentShape) return

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }

    isDrawing = false
    currentShape = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', () => {
    isDrawing = false
    currentShape = null
  })
})
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Key Patterns with Examples\n\n\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let isDrawing = false\n  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */\n  let currentShape = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getSVGPoint = (svg, clientX, clientY) => {\n    const point = svg.createSVGPoint()\n    point.x = clientX\n    point.y = clientY\n    const ctm = svg.getScreenCTM()\n    if (!ctm) return { x: clientX, y: clientY }\n    const svgPoint = point.matrixTransform(ctm.inverse())\n    return { x: svgPoint.x, y: svgPoint.y }\n  }\n\n  canvas.addEventListener('mousedown', (e) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('fill', 'none')\n\n      canvas.appendChild(line)\n      currentShape = line\n    } else if (toolkit.operation === 'rect') {\n      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rect.setAttribute('x', String(x))\n      rect.setAttribute('y', String(y))\n      rect.setAttribute('width', '0')\n      rect.setAttribute('height', '0')\n      rect.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rect.setAttribute('stroke', toolkit.color)\n      rect.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(rect)\n      currentShape = rect\n    } else if (toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', String(x))\n      circle.setAttribute('cy', String(y))\n      circle.setAttribute('r', '0')\n      circle.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circle.setAttribute('stroke', toolkit.color)\n      circle.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(circle)\n      currentShape = circle\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', String(x))\n      ellipse.setAttribute('cy', String(y))\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipse.setAttribute('stroke', toolkit.color)\n      ellipse.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(ellipse)\n      currentShape = ellipse\n    }\n  })\n\n  canvas.addEventListener('mousemove', (e) => {\n    if (\n      !isDrawing ||\n      !currentShape ||\n      (toolkit.operation !== 'line' &&\n        toolkit.operation !== 'rect' &&\n        toolkit.operation !== 'circle' &&\n        toolkit.operation !== 'ellipse')\n    )\n      return\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !currentShape) return\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n\n    isDrawing = false\n    currentShape = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', () => {\n    isDrawing = false\n    currentShape = null\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  /** @type {SVGSVGElement | null} */
  const canvas = document.querySelector('.canvas')

  if (!canvas) return

  let isDrawing = false
  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */
  let currentShape = null
  let startPoint = { x: 0, y: 0 }

  const getSVGPoint = (svg, clientX, clientY) => {
    const point = svg.createSVGPoint()
    point.x = clientX
    point.y = clientY
    const ctm = svg.getScreenCTM()
    if (!ctm) return { x: clientX, y: clientY }
    const svgPoint = point.matrixTransform(ctm.inverse())
    return { x: svgPoint.x, y: svgPoint.y }
  }

  canvas.addEventListener('mousedown', (e) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('fill', 'none')

      canvas.appendChild(line)
      currentShape = line
    } else if (toolkit.operation === 'rect') {
      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rect.setAttribute('x', String(x))
      rect.setAttribute('y', String(y))
      rect.setAttribute('width', '0')
      rect.setAttribute('height', '0')
      rect.setAttribute('stroke-width', String(toolkit.lineWidth))
      rect.setAttribute('stroke', toolkit.color)
      rect.setAttribute('fill', '#ffffff')

      canvas.appendChild(rect)
      currentShape = rect
    } else if (toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', String(x))
      circle.setAttribute('cy', String(y))
      circle.setAttribute('r', '0')
      circle.setAttribute('stroke-width', String(toolkit.lineWidth))
      circle.setAttribute('stroke', toolkit.color)
      circle.setAttribute('fill', '#ffffff')

      canvas.appendChild(circle)
      currentShape = circle
    } else if (toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', String(x))
      ellipse.setAttribute('cy', String(y))
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipse.setAttribute('stroke', toolkit.color)
      ellipse.setAttribute('fill', '#ffffff')

      canvas.appendChild(ellipse)
      currentShape = ellipse
    }
  })

  canvas.addEventListener('mousemove', (e) => {
    if (
      !isDrawing ||
      !currentShape ||
      (toolkit.operation !== 'line' &&
        toolkit.operation !== 'rect' &&
        toolkit.operation !== 'circle' &&
        toolkit.operation !== 'ellipse')
    )
      return

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !currentShape) return

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }

    isDrawing = false
    currentShape = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', () => {
    isDrawing = false
    currentShape = null
  })

  canvas.addEventListener('click', (e) => {
    if (toolkit.operation !== 'delete') return
    if (!(e.target instanceof SVGElement)) return
    if (e.target === canvas) return
    e.target.remove()
  })
})
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Key Patterns with Examples\n\n\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let isDrawing = false\n  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */\n  let currentShape = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getSVGPoint = (svg, clientX, clientY) => {\n    const point = svg.createSVGPoint()\n    point.x = clientX\n    point.y = clientY\n    const ctm = svg.getScreenCTM()\n    if (!ctm) return { x: clientX, y: clientY }\n    const svgPoint = point.matrixTransform(ctm.inverse())\n    return { x: svgPoint.x, y: svgPoint.y }\n  }\n\n  canvas.addEventListener('mousedown', (e) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('fill', 'none')\n\n      canvas.appendChild(line)\n      currentShape = line\n    } else if (toolkit.operation === 'rect') {\n      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rect.setAttribute('x', String(x))\n      rect.setAttribute('y', String(y))\n      rect.setAttribute('width', '0')\n      rect.setAttribute('height', '0')\n      rect.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rect.setAttribute('stroke', toolkit.color)\n      rect.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(rect)\n      currentShape = rect\n    } else if (toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', String(x))\n      circle.setAttribute('cy', String(y))\n      circle.setAttribute('r', '0')\n      circle.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circle.setAttribute('stroke', toolkit.color)\n      circle.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(circle)\n      currentShape = circle\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', String(x))\n      ellipse.setAttribute('cy', String(y))\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipse.setAttribute('stroke', toolkit.color)\n      ellipse.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(ellipse)\n      currentShape = ellipse\n    }\n  })\n\n  canvas.addEventListener('mousemove', (e) => {\n    if (\n      !isDrawing ||\n      !currentShape ||\n      (toolkit.operation !== 'line' &&\n        toolkit.operation !== 'rect' &&\n        toolkit.operation !== 'circle' &&\n        toolkit.operation !== 'ellipse')\n    )\n      return\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !currentShape) return\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n\n    isDrawing = false\n    currentShape = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', () => {\n    isDrawing = false\n    currentShape = null\n  })\n\n  canvas.addEventListener('click', (e) => {\n    if (toolkit.operation !== 'delete') return\n    if (!(e.target instanceof SVGElement)) return\n    if (e.target === canvas) return\n    e.target.remove()\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  /** @type {SVGSVGElement | null} */
  const canvas = document.querySelector('.canvas')

  if (!canvas) return

  let isDrawing = false
  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */
  let currentShape = null
  let startPoint = { x: 0, y: 0 }

  const getSVGPoint = (svg, clientX, clientY) => {
    const point = svg.createSVGPoint()
    point.x = clientX
    point.y = clientY
    const ctm = svg.getScreenCTM()
    if (!ctm) return { x: clientX, y: clientY }
    const svgPoint = point.matrixTransform(ctm.inverse())
    return { x: svgPoint.x, y: svgPoint.y }
  }

  canvas.addEventListener('mousedown', (e) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('fill', 'none')

      canvas.appendChild(line)
      currentShape = line
    } else if (toolkit.operation === 'rect') {
      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rect.setAttribute('x', String(x))
      rect.setAttribute('y', String(y))
      rect.setAttribute('width', '0')
      rect.setAttribute('height', '0')
      rect.setAttribute('stroke-width', String(toolkit.lineWidth))
      rect.setAttribute('stroke', toolkit.color)
      rect.setAttribute('fill', '#ffffff')

      canvas.appendChild(rect)
      currentShape = rect
    } else if (toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', String(x))
      circle.setAttribute('cy', String(y))
      circle.setAttribute('r', '0')
      circle.setAttribute('stroke-width', String(toolkit.lineWidth))
      circle.setAttribute('stroke', toolkit.color)
      circle.setAttribute('fill', '#ffffff')

      canvas.appendChild(circle)
      currentShape = circle
    } else if (toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', String(x))
      ellipse.setAttribute('cy', String(y))
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipse.setAttribute('stroke', toolkit.color)
      ellipse.setAttribute('fill', '#ffffff')

      canvas.appendChild(ellipse)
      currentShape = ellipse
    }
  })

  canvas.addEventListener('mousemove', (e) => {
    if (
      !isDrawing ||
      !currentShape ||
      (toolkit.operation !== 'line' &&
        toolkit.operation !== 'rect' &&
        toolkit.operation !== 'circle' &&
        toolkit.operation !== 'ellipse')
    )
      return

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !currentShape) return

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }

    isDrawing = false
    currentShape = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', () => {
    isDrawing = false
    currentShape = null
  })

  canvas.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return
      e.target.remove()
      return
    }

    if (toolkit.operation === 'fill') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return
      if (
        e.target instanceof SVGLineElement ||
        e.target instanceof SVGPolylineElement ||
        e.target instanceof SVGPathElement
      ) {
        e.target.setAttribute('stroke', toolkit.color)
      } else {
        e.target.setAttribute('fill', toolkit.color)
      }
      return
    }
  })
})
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Key Patterns with Examples\n\n\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let isDrawing = false\n  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */\n  let currentShape = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getSVGPoint = (svg, clientX, clientY) => {\n    const point = svg.createSVGPoint()\n    point.x = clientX\n    point.y = clientY\n    const ctm = svg.getScreenCTM()\n    if (!ctm) return { x: clientX, y: clientY }\n    const svgPoint = point.matrixTransform(ctm.inverse())\n    return { x: svgPoint.x, y: svgPoint.y }\n  }\n\n  canvas.addEventListener('mousedown', (e) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('fill', 'none')\n\n      canvas.appendChild(line)\n      currentShape = line\n    } else if (toolkit.operation === 'rect') {\n      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rect.setAttribute('x', String(x))\n      rect.setAttribute('y', String(y))\n      rect.setAttribute('width', '0')\n      rect.setAttribute('height', '0')\n      rect.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rect.setAttribute('stroke', toolkit.color)\n      rect.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(rect)\n      currentShape = rect\n    } else if (toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', String(x))\n      circle.setAttribute('cy', String(y))\n      circle.setAttribute('r', '0')\n      circle.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circle.setAttribute('stroke', toolkit.color)\n      circle.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(circle)\n      currentShape = circle\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', String(x))\n      ellipse.setAttribute('cy', String(y))\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipse.setAttribute('stroke', toolkit.color)\n      ellipse.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(ellipse)\n      currentShape = ellipse\n    }\n  })\n\n  canvas.addEventListener('mousemove', (e) => {\n    if (\n      !isDrawing ||\n      !currentShape ||\n      (toolkit.operation !== 'line' &&\n        toolkit.operation !== 'rect' &&\n        toolkit.operation !== 'circle' &&\n        toolkit.operation !== 'ellipse')\n    )\n      return\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !currentShape) return\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n\n    isDrawing = false\n    currentShape = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', () => {\n    isDrawing = false\n    currentShape = null\n  })\n\n  canvas.addEventListener('click', (e) => {\n    if (toolkit.operation === 'delete') {\n      if (!(e.target instanceof SVGElement)) return\n      if (e.target === canvas) return\n      e.target.remove()\n      return\n    }\n\n    if (toolkit.operation === 'fill') {\n      if (!(e.target instanceof SVGElement)) return\n      if (e.target === canvas) return\n      if (\n        e.target instanceof SVGLineElement ||\n        e.target instanceof SVGPolylineElement ||\n        e.target instanceof SVGPathElement\n      ) {\n        e.target.setAttribute('stroke', toolkit.color)\n      } else {\n        e.target.setAttribute('fill', toolkit.color)\n      }\n      return\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 32 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:41:1 › fill ellipse ──────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse cx=\"75\" cy=\"75\" rx=\"25\" ry=\"25\" fill=\"#ffffff\" stroke-width=\"9\" stroke=\"#000000\"></ellipse>\n          - unexpected value \"#ffffff\"\n      51 |\n      52 |   // Fill\n    > 53 |   await expect(ellipse).toHaveAttribute('fill', 'white')\n         |                         ^\n      54 |   await page.locator('.fill').click()\n      55 |   await ellipse.click()\n      56 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:53:25\n    Error Context: test-results/task-6-fill-ellipse-chromium/error-context.md\n  2) [chromium] › test/task-6.spec.js:22:1 › fill rect ─────────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"50\" y=\"50\" width=\"50\" height=\"50\" fill=\"#ffffff\" stroke-width=\"9\" stroke=\"#000000\"></rect>\n          - unexpected value \"#ffffff\"\n      32 |\n      33 |   // Fill\n    > 34 |   await expect(rect).toHaveAttribute('fill', 'white')\n         |                      ^\n      35 |   await page.locator('.fill').click()\n      36 |   await rect.click()\n      37 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:34:22\n    Error Context: test-results/task-6-fill-rect-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-6.spec.js:22:1 › fill rect ──────────────────────────────────────────────\n    [chromium] › test/task-6.spec.js:41:1 › fill ellipse ───────────────────────────────────────────\n  30 passed (7.3s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```scss
/common/Canvas.scss
.canvas {
  flex: 1;
  background-color: #eee;

  // & > * {
  //   transform-origin: center;
  // }
}

```
```javascript
/common/Toolkit.js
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
/common/Toolkit.scss
$move-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>");
$rotate-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>");
$zoom-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>");
$copy-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>");
$delete-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>");
$fill-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>");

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
/common/config.scss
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
/common/util.js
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
/index.html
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
```javascript
/index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  /** @type {SVGSVGElement | null} */
  const canvas = document.querySelector('.canvas')

  if (!canvas) return

  let isDrawing = false
  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */
  let currentShape = null
  let startPoint = { x: 0, y: 0 }

  const getSVGPoint = (svg, clientX, clientY) => {
    const point = svg.createSVGPoint()
    point.x = clientX
    point.y = clientY
    const ctm = svg.getScreenCTM()
    if (!ctm) return { x: clientX, y: clientY }
    const svgPoint = point.matrixTransform(ctm.inverse())
    return { x: svgPoint.x, y: svgPoint.y }
  }

  canvas.addEventListener('mousedown', (e) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('fill', 'none')

      canvas.appendChild(line)
      currentShape = line
    } else if (toolkit.operation === 'rect') {
      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rect.setAttribute('x', String(x))
      rect.setAttribute('y', String(y))
      rect.setAttribute('width', '0')
      rect.setAttribute('height', '0')
      rect.setAttribute('stroke-width', String(toolkit.lineWidth))
      rect.setAttribute('stroke', toolkit.color)
      rect.setAttribute('fill', 'white')

      canvas.appendChild(rect)
      currentShape = rect
    } else if (toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', String(x))
      circle.setAttribute('cy', String(y))
      circle.setAttribute('r', '0')
      circle.setAttribute('stroke-width', String(toolkit.lineWidth))
      circle.setAttribute('stroke', toolkit.color)
      circle.setAttribute('fill', 'white')

      canvas.appendChild(circle)
      currentShape = circle
    } else if (toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', String(x))
      ellipse.setAttribute('cy', String(y))
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipse.setAttribute('stroke', toolkit.color)
      ellipse.setAttribute('fill', 'white')

      canvas.appendChild(ellipse)
      currentShape = ellipse
    }
  })

  canvas.addEventListener('mousemove', (e) => {
    if (
      !isDrawing ||
      !currentShape ||
      (toolkit.operation !== 'line' &&
        toolkit.operation !== 'rect' &&
        toolkit.operation !== 'circle' &&
        toolkit.operation !== 'ellipse')
    )
      return

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !currentShape) return

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }

    isDrawing = false
    currentShape = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', () => {
    isDrawing = false
    currentShape = null
  })

  canvas.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return
      e.target.remove()
      return
    }

    if (toolkit.operation === 'fill') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return
      if (
        e.target instanceof SVGLineElement ||
        e.target instanceof SVGPolylineElement ||
        e.target instanceof SVGPathElement
      ) {
        e.target.setAttribute('stroke', toolkit.color)
      } else {
        e.target.setAttribute('fill', toolkit.color)
      }
      return
    }
  })
})

```
```scss
/index.scss
@use './common/config';
@use './common/Toolkit';
@use './common/Canvas';

```
# task-7 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Key Patterns with Examples\n\n\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let isDrawing = false\n  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */\n  let currentShape = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getSVGPoint = (svg, clientX, clientY) => {\n    const point = svg.createSVGPoint()\n    point.x = clientX\n    point.y = clientY\n    const ctm = svg.getScreenCTM()\n    if (!ctm) return { x: clientX, y: clientY }\n    const svgPoint = point.matrixTransform(ctm.inverse())\n    return { x: svgPoint.x, y: svgPoint.y }\n  }\n\n  canvas.addEventListener('mousedown', (e) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('fill', 'none')\n\n      canvas.appendChild(line)\n      currentShape = line\n    } else if (toolkit.operation === 'rect') {\n      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rect.setAttribute('x', String(x))\n      rect.setAttribute('y', String(y))\n      rect.setAttribute('width', '0')\n      rect.setAttribute('height', '0')\n      rect.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rect.setAttribute('stroke', toolkit.color)\n      rect.setAttribute('fill', 'white')\n\n      canvas.appendChild(rect)\n      currentShape = rect\n    } else if (toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', String(x))\n      circle.setAttribute('cy', String(y))\n      circle.setAttribute('r', '0')\n      circle.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circle.setAttribute('stroke', toolkit.color)\n      circle.setAttribute('fill', 'white')\n\n      canvas.appendChild(circle)\n      currentShape = circle\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', String(x))\n      ellipse.setAttribute('cy', String(y))\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipse.setAttribute('stroke', toolkit.color)\n      ellipse.setAttribute('fill', 'white')\n\n      canvas.appendChild(ellipse)\n      currentShape = ellipse\n    }\n  })\n\n  canvas.addEventListener('mousemove', (e) => {\n    if (\n      !isDrawing ||\n      !currentShape ||\n      (toolkit.operation !== 'line' &&\n        toolkit.operation !== 'rect' &&\n        toolkit.operation !== 'circle' &&\n        toolkit.operation !== 'ellipse')\n    )\n      return\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !currentShape) return\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n\n    isDrawing = false\n    currentShape = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', () => {\n    isDrawing = false\n    currentShape = null\n  })\n\n  canvas.addEventListener('click', (e) => {\n    if (toolkit.operation === 'delete') {\n      if (!(e.target instanceof SVGElement)) return\n      if (e.target === canvas) return\n      e.target.remove()\n      return\n    }\n\n    if (toolkit.operation === 'fill') {\n      if (!(e.target instanceof SVGElement)) return\n      if (e.target === canvas) return\n      if (\n        e.target instanceof SVGLineElement ||\n        e.target instanceof SVGPolylineElement ||\n        e.target instanceof SVGPathElement\n      ) {\n        e.target.setAttribute('stroke', toolkit.color)\n      } else {\n        e.target.setAttribute('fill', toolkit.color)\n      }\n      return\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  /** @type {SVGSVGElement | null} */
  const canvas = document.querySelector('.canvas')

  if (!canvas) return

  let isDrawing = false
  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */
  let currentShape = null
  let startPoint = { x: 0, y: 0 }

  const getSVGPoint = (svg, clientX, clientY) => {
    const point = svg.createSVGPoint()
    point.x = clientX
    point.y = clientY
    const ctm = svg.getScreenCTM()
    if (!ctm) return { x: clientX, y: clientY }
    const svgPoint = point.matrixTransform(ctm.inverse())
    return { x: svgPoint.x, y: svgPoint.y }
  }

  canvas.addEventListener('mousedown', (e) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('fill', 'none')

      canvas.appendChild(line)
      currentShape = line
    } else if (toolkit.operation === 'rect') {
      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rect.setAttribute('x', String(x))
      rect.setAttribute('y', String(y))
      rect.setAttribute('width', '0')
      rect.setAttribute('height', '0')
      rect.setAttribute('stroke-width', String(toolkit.lineWidth))
      rect.setAttribute('stroke', toolkit.color)
      rect.setAttribute('fill', 'white')

      canvas.appendChild(rect)
      currentShape = rect
    } else if (toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', String(x))
      circle.setAttribute('cy', String(y))
      circle.setAttribute('r', '0')
      circle.setAttribute('stroke-width', String(toolkit.lineWidth))
      circle.setAttribute('stroke', toolkit.color)
      circle.setAttribute('fill', 'white')

      canvas.appendChild(circle)
      currentShape = circle
    } else if (toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', String(x))
      ellipse.setAttribute('cy', String(y))
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipse.setAttribute('stroke', toolkit.color)
      ellipse.setAttribute('fill', 'white')

      canvas.appendChild(ellipse)
      currentShape = ellipse
    }
  })

  canvas.addEventListener('mousemove', (e) => {
    if (
      !isDrawing ||
      !currentShape ||
      (toolkit.operation !== 'line' &&
        toolkit.operation !== 'rect' &&
        toolkit.operation !== 'circle' &&
        toolkit.operation !== 'ellipse')
    )
      return

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !currentShape) return

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentShape.setAttribute('x', String(rectX))
      currentShape.setAttribute('y', String(rectY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)

      const centerX = rectX + width / 2
      const centerY = rectY + Math.abs(y - startPoint.y) / 2
      const radius = width / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }

    isDrawing = false
    currentShape = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', () => {
    isDrawing = false
    currentShape = null
  })

  canvas.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return
      e.target.remove()
      return
    }

    if (toolkit.operation === 'fill') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return
      if (
        e.target instanceof SVGLineElement ||
        e.target instanceof SVGPolylineElement ||
        e.target instanceof SVGPathElement
      ) {
        e.target.setAttribute('stroke', toolkit.color)
      } else {
        e.target.setAttribute('fill', toolkit.color)
      }
      return
    }

    if (toolkit.operation === 'copy') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return

      const clone = /** @type {SVGElement} */ (e.target.cloneNode(true))
      clone.removeAttribute('id')

      const dx = 20
      const dy = 20

      if (clone instanceof SVGRectElement) {
        const x = parseFloat(clone.getAttribute('x') || '0')
        const y = parseFloat(clone.getAttribute('y') || '0')
        clone.setAttribute('x', String(x + dx))
        clone.setAttribute('y', String(y + dy))
      } else if (clone instanceof SVGCircleElement) {
        const cx = parseFloat(clone.getAttribute('cx') || '0')
        const cy = parseFloat(clone.getAttribute('cy') || '0')
        clone.setAttribute('cx', String(cx + dx))
        clone.setAttribute('cy', String(cy + dy))
      } else if (clone instanceof SVGEllipseElement) {
        const cx = parseFloat(clone.getAttribute('cx') || '0')
        const cy = parseFloat(clone.getAttribute('cy') || '0')
        clone.setAttribute('cx', String(cx + dx))
        clone.setAttribute('cy', String(cy + dy))
      } else if (clone instanceof SVGLineElement) {
        const x1 = parseFloat(clone.getAttribute('x1') || '0')
        const y1 = parseFloat(clone.getAttribute('y1') || '0')
        const x2 = parseFloat(clone.getAttribute('x2') || '0')
        const y2 = parseFloat(clone.getAttribute('y2') || '0')
        clone.setAttribute('x1', String(x1 + dx))
        clone.setAttribute('y1', String(y1 + dy))
        clone.setAttribute('x2', String(x2 + dx))
        clone.setAttribute('y2', String(y2 + dy))
      } else if (clone instanceof SVGPolylineElement) {
        const points = clone.getAttribute('points')
        if (points) {
          const newPoints = points
            .trim()
            .split(/\s+/)
            .map((pt) => {
              const [px, py] = pt.split(',').map(parseFloat)
              return `${px + dx},${py + dy}`
            })
            .join(' ')
          clone.setAttribute('points', newPoints)
        }
      } else if (clone instanceof SVGPolygonElement) {
        const points = clone.getAttribute('points')
        if (points) {
          const newPoints = points
            .trim()
            .split(/\s+/)
            .map((pt) => {
              const [px, py] = pt.split(',').map(parseFloat)
              return `${px + dx},${py + dy}`
            })
            .join(' ')
          clone.setAttribute('points', newPoints)
        }
      } else if (clone instanceof SVGPathElement) {
        const d = clone.getAttribute('d')
        if (d) {
          const newD = d.replace(/(-?\d*\.?\d+),(-?\d*\.?\d+)/g, (_, px, py) => {
            const nx = parseFloat(px) + dx
            const ny = parseFloat(py) + dy
            return `${nx},${ny}`
          })
          clone.setAttribute('d', newD)
        }
      } else if (clone instanceof SVGTextElement) {
        const x = parseFloat(clone.getAttribute('x') || '0')
        const y = parseFloat(clone.getAttribute('y') || '0')
        clone.setAttribute('x', String(x + dx))
        clone.setAttribute('y', String(y + dy))
      }

      canvas.appendChild(clone)
      return
    }
  })
})
```
# task-8 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Key Patterns with Examples\n\n\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let isDrawing = false\n  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */\n  let currentShape = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getSVGPoint = (svg, clientX, clientY) => {\n    const point = svg.createSVGPoint()\n    point.x = clientX\n    point.y = clientY\n    const ctm = svg.getScreenCTM()\n    if (!ctm) return { x: clientX, y: clientY }\n    const svgPoint = point.matrixTransform(ctm.inverse())\n    return { x: svgPoint.x, y: svgPoint.y }\n  }\n\n  canvas.addEventListener('mousedown', (e) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('fill', 'none')\n\n      canvas.appendChild(line)\n      currentShape = line\n    } else if (toolkit.operation === 'rect') {\n      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rect.setAttribute('x', String(x))\n      rect.setAttribute('y', String(y))\n      rect.setAttribute('width', '0')\n      rect.setAttribute('height', '0')\n      rect.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rect.setAttribute('stroke', toolkit.color)\n      rect.setAttribute('fill', 'white')\n\n      canvas.appendChild(rect)\n      currentShape = rect\n    } else if (toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', String(x))\n      circle.setAttribute('cy', String(y))\n      circle.setAttribute('r', '0')\n      circle.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circle.setAttribute('stroke', toolkit.color)\n      circle.setAttribute('fill', 'white')\n\n      canvas.appendChild(circle)\n      currentShape = circle\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', String(x))\n      ellipse.setAttribute('cy', String(y))\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipse.setAttribute('stroke', toolkit.color)\n      ellipse.setAttribute('fill', 'white')\n\n      canvas.appendChild(ellipse)\n      currentShape = ellipse\n    }\n  })\n\n  canvas.addEventListener('mousemove', (e) => {\n    if (\n      !isDrawing ||\n      !currentShape ||\n      (toolkit.operation !== 'line' &&\n        toolkit.operation !== 'rect' &&\n        toolkit.operation !== 'circle' &&\n        toolkit.operation !== 'ellipse')\n    )\n      return\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !currentShape) return\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentShape.setAttribute('x', String(rectX))\n      currentShape.setAttribute('y', String(rectY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + Math.abs(y - startPoint.y) / 2\n      const radius = width / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n\n    isDrawing = false\n    currentShape = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', () => {\n    isDrawing = false\n    currentShape = null\n  })\n\n  canvas.addEventListener('click', (e) => {\n    if (toolkit.operation === 'delete') {\n      if (!(e.target instanceof SVGElement)) return\n      if (e.target === canvas) return\n      e.target.remove()\n      return\n    }\n\n    if (toolkit.operation === 'fill') {\n      if (!(e.target instanceof SVGElement)) return\n      if (e.target === canvas) return\n      if (\n        e.target instanceof SVGLineElement ||\n        e.target instanceof SVGPolylineElement ||\n        e.target instanceof SVGPathElement\n      ) {\n        e.target.setAttribute('stroke', toolkit.color)\n      } else {\n        e.target.setAttribute('fill', toolkit.color)\n      }\n      return\n    }\n\n    if (toolkit.operation === 'copy') {\n      if (!(e.target instanceof SVGElement)) return\n      if (e.target === canvas) return\n\n      const clone = /** @type {SVGElement} */ (e.target.cloneNode(true))\n      clone.removeAttribute('id')\n\n      const dx = 20\n      const dy = 20\n\n      if (clone instanceof SVGRectElement) {\n        const x = parseFloat(clone.getAttribute('x') || '0')\n        const y = parseFloat(clone.getAttribute('y') || '0')\n        clone.setAttribute('x', String(x + dx))\n        clone.setAttribute('y', String(y + dy))\n      } else if (clone instanceof SVGCircleElement) {\n        const cx = parseFloat(clone.getAttribute('cx') || '0')\n        const cy = parseFloat(clone.getAttribute('cy') || '0')\n        clone.setAttribute('cx', String(cx + dx))\n        clone.setAttribute('cy', String(cy + dy))\n      } else if (clone instanceof SVGEllipseElement) {\n        const cx = parseFloat(clone.getAttribute('cx') || '0')\n        const cy = parseFloat(clone.getAttribute('cy') || '0')\n        clone.setAttribute('cx', String(cx + dx))\n        clone.setAttribute('cy', String(cy + dy))\n      } else if (clone instanceof SVGLineElement) {\n        const x1 = parseFloat(clone.getAttribute('x1') || '0')\n        const y1 = parseFloat(clone.getAttribute('y1') || '0')\n        const x2 = parseFloat(clone.getAttribute('x2') || '0')\n        const y2 = parseFloat(clone.getAttribute('y2') || '0')\n        clone.setAttribute('x1', String(x1 + dx))\n        clone.setAttribute('y1', String(y1 + dy))\n        clone.setAttribute('x2', String(x2 + dx))\n        clone.setAttribute('y2', String(y2 + dy))\n      } else if (clone instanceof SVGPolylineElement) {\n        const points = clone.getAttribute('points')\n        if (points) {\n          const newPoints = points\n            .trim()\n            .split(/\\s+/)\n            .map((pt) => {\n              const [px, py] = pt.split(',').map(parseFloat)\n              return `${px + dx},${py + dy}`\n            })\n            .join(' ')\n          clone.setAttribute('points', newPoints)\n        }\n      } else if (clone instanceof SVGPolygonElement) {\n        const points = clone.getAttribute('points')\n        if (points) {\n          const newPoints = points\n            .trim()\n            .split(/\\s+/)\n            .map((pt) => {\n              const [px, py] = pt.split(',').map(parseFloat)\n              return `${px + dx},${py + dy}`\n            })\n            .join(' ')\n          clone.setAttribute('points', newPoints)\n        }\n      } else if (clone instanceof SVGPathElement) {\n        const d = clone.getAttribute('d')\n        if (d) {\n          const newD = d.replace(/(-?\\d*\\.?\\d+),(-?\\d*\\.?\\d+)/g, (_, px, py) => {\n            const nx = parseFloat(px) + dx\n            const ny = parseFloat(py) + dy\n            return `${nx},${ny}`\n          })\n          clone.setAttribute('d', newD)\n        }\n      } else if (clone instanceof SVGTextElement) {\n        const x = parseFloat(clone.getAttribute('x') || '0')\n        const y = parseFloat(clone.getAttribute('y') || '0')\n        clone.setAttribute('x', String(x + dx))\n        clone.setAttribute('y', String(y + dy))\n      }\n\n      canvas.appendChild(clone)\n      return\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  /** @type {SVGSVGElement | null} */
  const canvas = document.querySelector('.canvas')

  if (!canvas) return

  let isDrawing = false
  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */
  let currentShape = null
  let startPoint = { x: 0, y: 0 }

  const getSVGPoint = (svg, clientX, clientY) => {
    const point = svg.createSVGPoint()
    point.x = clientX
    point.y = clientY
    const ctm = svg.getScreenCTM()
    if (!ctm) return { x: clientX, y: clientY }
    const svgPoint = point.matrixTransform(ctm.inverse())
    return { x: svgPoint.x, y: svgPoint.y }
  }

  canvas.addEventListener('mousedown', (e) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('fill', 'none')

      canvas.appendChild(line)
      currentShape = line
    } else if (toolkit.operation === 'rect') {
      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rect.setAttribute('x', String(x))
      rect.setAttribute('y', String(y))
      rect.setAttribute('width', '0')
      rect.setAttribute('height', '0')
      rect.setAttribute('stroke-width', String(toolkit.lineWidth))
      rect.setAttribute('stroke', toolkit.color)
      rect.setAttribute('fill', 'white')

      canvas.appendChild(rect)
      currentShape = rect
    } else if (toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', String(x))
      circle.setAttribute('cy', String(y))
      circle.setAttribute('r', '0')
      circle.setAttribute('stroke-width', String(toolkit.lineWidth))
      circle.setAttribute('stroke', toolkit.color)
      circle.setAttribute('fill', 'white')

      canvas.appendChild(circle)
      currentShape = circle
    } else if (toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', String(x))
      ellipse.setAttribute('cy', String(y))
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipse.setAttribute('stroke', toolkit.color)
      ellipse.setAttribute('fill', 'white')

      canvas.appendChild(ellipse)
      currentShape = ellipse
    }
  })

  canvas.addEventListener('mousemove', (e) => {
    if (
      !isDrawing ||
      !currentShape ||
      (toolkit.operation !== 'line' &&
        toolkit.operation !== 'rect' &&
        toolkit.operation !== 'circle' &&
        toolkit.operation !== 'ellipse')
    )
      return

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))

      const x1 = parseFloat(currentShape.getAttribute('x1') || '0')
      const y1 = parseFloat(currentShape.getAttribute('y1') || '0')
      let x2 = parseFloat(currentShape.getAttribute('x2') || '0')
      let y2 = parseFloat(currentShape.getAttribute('y2') || '0')

      const dx = x2 - x1
      const dy = y2 - y1
      const length = Math.sqrt(dx * dx + dy * dy)
      const minLength = toolkit.lineWidth

      if (length > 0 && length < minLength) {
        const scale = minLength / length
        x2 = x1 + dx * scale
        y2 = y1 + dy * scale
        currentShape.setAttribute('x2', String(x2))
        currentShape.setAttribute('y2', String(y2))
      }
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) {
        const centerX = startPoint.x
        width = toolkit.lineWidth
        const newRectX = centerX - width / 2
        currentShape.setAttribute('x', String(newRectX))
      } else {
        currentShape.setAttribute('x', String(rectX))
      }

      if (height < toolkit.lineWidth) {
        const centerY = startPoint.y
        height = toolkit.lineWidth
        const newRectY = centerY - height / 2
        currentShape.setAttribute('y', String(newRectY))
      } else {
        currentShape.setAttribute('y', String(rectY))
      }

      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)

      let centerX = rectX + width / 2
      let centerY = rectY + Math.abs(y - startPoint.y) / 2
      let radius = width / 2

      const minRadius = toolkit.lineWidth / 2
      if (radius < minRadius) {
        radius = minRadius
      }

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      let radiusX = width / 2
      let radiusY = height / 2

      const minRadius = toolkit.lineWidth / 2
      if (radiusX < minRadius) radiusX = minRadius
      if (radiusY < minRadius) radiusY = minRadius

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !currentShape) return

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      currentShape.setAttribute('x2', String(x))
      currentShape.setAttribute('y2', String(y))

      const x1 = parseFloat(currentShape.getAttribute('x1') || '0')
      const y1 = parseFloat(currentShape.getAttribute('y1') || '0')
      let x2 = parseFloat(currentShape.getAttribute('x2') || '0')
      let y2 = parseFloat(currentShape.getAttribute('y2') || '0')

      const dx = x2 - x1
      const dy = y2 - y1
      const length = Math.sqrt(dx * dx + dy * dy)
      const minLength = toolkit.lineWidth

      if (length > 0 && length < minLength) {
        const scale = minLength / length
        x2 = x1 + dx * scale
        y2 = y1 + dy * scale
        currentShape.setAttribute('x2', String(x2))
        currentShape.setAttribute('y2', String(y2))
      }
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      let finalX = rectX
      let finalY = rectY

      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
        const centerX = startPoint.x
        finalX = centerX - width / 2
      }

      if (height < toolkit.lineWidth) {
        height = toolkit.lineWidth
        const centerY = startPoint.y
        finalY = centerY - height / 2
      }

      currentShape.setAttribute('x', String(finalX))
      currentShape.setAttribute('y', String(finalY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)

      let centerX = rectX + width / 2
      let centerY = rectY + Math.abs(y - startPoint.y) / 2
      let radius = width / 2

      const minRadius = toolkit.lineWidth / 2
      if (radius < minRadius) {
        radius = minRadius
      }

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      let radiusX = width / 2
      let radiusY = height / 2

      const minRadius = toolkit.lineWidth / 2
      if (radiusX < minRadius) radiusX = minRadius
      if (radiusY < minRadius) radiusY = minRadius

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }

    isDrawing = false
    currentShape = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', () => {
    isDrawing = false
    currentShape = null
  })

  canvas.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return
      e.target.remove()
      return
    }

    if (toolkit.operation === 'fill') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return
      if (
        e.target instanceof SVGLineElement ||
        e.target instanceof SVGPolylineElement ||
        e.target instanceof SVGPathElement
      ) {
        e.target.setAttribute('stroke', toolkit.color)
      } else {
        e.target.setAttribute('fill', toolkit.color)
      }
      return
    }

    if (toolkit.operation === 'copy') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return

      const clone = /** @type {SVGElement} */ (e.target.cloneNode(true))
      clone.removeAttribute('id')

      const dx = 20
      const dy = 20

      if (clone instanceof SVGRectElement) {
        const x = parseFloat(clone.getAttribute('x') || '0')
        const y = parseFloat(clone.getAttribute('y') || '0')
        clone.setAttribute('x', String(x + dx))
        clone.setAttribute('y', String(y + dy))
      } else if (clone instanceof SVGCircleElement) {
        const cx = parseFloat(clone.getAttribute('cx') || '0')
        const cy = parseFloat(clone.getAttribute('cy') || '0')
        clone.setAttribute('cx', String(cx + dx))
        clone.setAttribute('cy', String(cy + dy))
      } else if (clone instanceof SVGEllipseElement) {
        const cx = parseFloat(clone.getAttribute('cx') || '0')
        const cy = parseFloat(clone.getAttribute('cy') || '0')
        clone.setAttribute('cx', String(cx + dx))
        clone.setAttribute('cy', String(cy + dy))
      } else if (clone instanceof SVGLineElement) {
        const x1 = parseFloat(clone.getAttribute('x1') || '0')
        const y1 = parseFloat(clone.getAttribute('y1') || '0')
        const x2 = parseFloat(clone.getAttribute('x2') || '0')
        const y2 = parseFloat(clone.getAttribute('y2') || '0')
        clone.setAttribute('x1', String(x1 + dx))
        clone.setAttribute('y1', String(y1 + dy))
        clone.setAttribute('x2', String(x2 + dx))
        clone.setAttribute('y2', String(y2 + dy))
      } else if (clone instanceof SVGPolylineElement) {
        const points = clone.getAttribute('points')
        if (points) {
          const newPoints = points
            .trim()
            .split(/\s+/)
            .map((pt) => {
              const [px, py] = pt.split(',').map(parseFloat)
              return `${px + dx},${py + dy}`
            })
            .join(' ')
          clone.setAttribute('points', newPoints)
        }
      } else if (clone instanceof SVGPolygonElement) {
        const points = clone.getAttribute('points')
        if (points) {
          const newPoints = points
            .trim()
            .split(/\s+/)
            .map((pt) => {
              const [px, py] = pt.split(',').map(parseFloat)
              return `${px + dx},${py + dy}`
            })
            .join(' ')
          clone.setAttribute('points', newPoints)
        }
      } else if (clone instanceof SVGPathElement) {
        const d = clone.getAttribute('d')
        if (d) {
          const newD = d.replace(/(-?\d*\.?\d+),(-?\d*\.?\d+)/g, (_, px, py) => {
            const nx = parseFloat(px) + dx
            const ny = parseFloat(py) + dy
            return `${nx},${ny}`
          })
          clone.setAttribute('d', newD)
        }
      } else if (clone instanceof SVGTextElement) {
        const x = parseFloat(clone.getAttribute('x') || '0')
        const y = parseFloat(clone.getAttribute('y') || '0')
        clone.setAttribute('x', String(x + dx))
        clone.setAttribute('y', String(y + dy))
      }

      canvas.appendChild(clone)
      return
    }
  })
})
```
# task-8 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Key Patterns with Examples\n\n\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let isDrawing = false\n  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */\n  let currentShape = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getSVGPoint = (svg, clientX, clientY) => {\n    const point = svg.createSVGPoint()\n    point.x = clientX\n    point.y = clientY\n    const ctm = svg.getScreenCTM()\n    if (!ctm) return { x: clientX, y: clientY }\n    const svgPoint = point.matrixTransform(ctm.inverse())\n    return { x: svgPoint.x, y: svgPoint.y }\n  }\n\n  canvas.addEventListener('mousedown', (e) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('fill', 'none')\n\n      canvas.appendChild(line)\n      currentShape = line\n    } else if (toolkit.operation === 'rect') {\n      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rect.setAttribute('x', String(x))\n      rect.setAttribute('y', String(y))\n      rect.setAttribute('width', '0')\n      rect.setAttribute('height', '0')\n      rect.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rect.setAttribute('stroke', toolkit.color)\n      rect.setAttribute('fill', 'white')\n\n      canvas.appendChild(rect)\n      currentShape = rect\n    } else if (toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', String(x))\n      circle.setAttribute('cy', String(y))\n      circle.setAttribute('r', '0')\n      circle.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circle.setAttribute('stroke', toolkit.color)\n      circle.setAttribute('fill', 'white')\n\n      canvas.appendChild(circle)\n      currentShape = circle\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', String(x))\n      ellipse.setAttribute('cy', String(y))\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipse.setAttribute('stroke', toolkit.color)\n      ellipse.setAttribute('fill', 'white')\n\n      canvas.appendChild(ellipse)\n      currentShape = ellipse\n    }\n  })\n\n  canvas.addEventListener('mousemove', (e) => {\n    if (\n      !isDrawing ||\n      !currentShape ||\n      (toolkit.operation !== 'line' &&\n        toolkit.operation !== 'rect' &&\n        toolkit.operation !== 'circle' &&\n        toolkit.operation !== 'ellipse')\n    )\n      return\n\n    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n\n      const x1 = parseFloat(currentShape.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentShape.getAttribute('y1') || '0')\n      let x2 = parseFloat(currentShape.getAttribute('x2') || '0')\n      let y2 = parseFloat(currentShape.getAttribute('y2') || '0')\n\n      const dx = x2 - x1\n      const dy = y2 - y1\n      const length = Math.sqrt(dx * dx + dy * dy)\n      const minLength = toolkit.lineWidth\n\n      if (length > 0 && length < minLength) {\n        const scale = minLength / length\n        x2 = x1 + dx * scale\n        y2 = y1 + dy * scale\n        currentShape.setAttribute('x2', String(x2))\n        currentShape.setAttribute('y2', String(y2))\n      }\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n      let height = Math.abs(y - startPoint.y)\n\n      if (width < toolkit.lineWidth) {\n        const centerX = startPoint.x\n        width = toolkit.lineWidth\n        const newRectX = centerX - width / 2\n        currentShape.setAttribute('x', String(newRectX))\n      } else {\n        currentShape.setAttribute('x', String(rectX))\n      }\n\n      if (height < toolkit.lineWidth) {\n        const centerY = startPoint.y\n        height = toolkit.lineWidth\n        const newRectY = centerY - height / 2\n        currentShape.setAttribute('y', String(newRectY))\n      } else {\n        currentShape.setAttribute('y', String(rectY))\n      }\n\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n\n      let centerX = rectX + width / 2\n      let centerY = rectY + Math.abs(y - startPoint.y) / 2\n      let radius = width / 2\n\n      const minRadius = toolkit.lineWidth / 2\n      if (radius < minRadius) {\n        radius = minRadius\n      }\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n      let height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      let radiusX = width / 2\n      let radiusY = height / 2\n\n      const minRadius = toolkit.lineWidth / 2\n      if (radiusX < minRadius) radiusX = minRadius\n      if (radiusY < minRadius) radiusY = minRadius\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !currentShape) return\n\n    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      currentShape.setAttribute('x2', String(x))\n      currentShape.setAttribute('y2', String(y))\n\n      const x1 = parseFloat(currentShape.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentShape.getAttribute('y1') || '0')\n      let x2 = parseFloat(currentShape.getAttribute('x2') || '0')\n      let y2 = parseFloat(currentShape.getAttribute('y2') || '0')\n\n      const dx = x2 - x1\n      const dy = y2 - y1\n      const length = Math.sqrt(dx * dx + dy * dy)\n      const minLength = toolkit.lineWidth\n\n      if (length > 0 && length < minLength) {\n        const scale = minLength / length\n        x2 = x1 + dx * scale\n        y2 = y1 + dy * scale\n        currentShape.setAttribute('x2', String(x2))\n        currentShape.setAttribute('y2', String(y2))\n      }\n    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n      let height = Math.abs(y - startPoint.y)\n\n      let finalX = rectX\n      let finalY = rectY\n\n      if (width < toolkit.lineWidth) {\n        width = toolkit.lineWidth\n        const centerX = startPoint.x\n        finalX = centerX - width / 2\n      }\n\n      if (height < toolkit.lineWidth) {\n        height = toolkit.lineWidth\n        const centerY = startPoint.y\n        finalY = centerY - height / 2\n      }\n\n      currentShape.setAttribute('x', String(finalX))\n      currentShape.setAttribute('y', String(finalY))\n      currentShape.setAttribute('width', String(width))\n      currentShape.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n\n      let centerX = rectX + width / 2\n      let centerY = rectY + Math.abs(y - startPoint.y) / 2\n      let radius = width / 2\n\n      const minRadius = toolkit.lineWidth / 2\n      if (radius < minRadius) {\n        radius = minRadius\n      }\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {\n      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n      let height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      let radiusX = width / 2\n      let radiusY = height / 2\n\n      const minRadius = toolkit.lineWidth / 2\n      if (radiusX < minRadius) radiusX = minRadius\n      if (radiusY < minRadius) radiusY = minRadius\n\n      currentShape.setAttribute('cx', String(centerX))\n      currentShape.setAttribute('cy', String(centerY))\n      currentShape.setAttribute('rx', String(radiusX))\n      currentShape.setAttribute('ry', String(radiusY))\n    }\n\n    isDrawing = false\n    currentShape = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', () => {\n    isDrawing = false\n    currentShape = null\n  })\n\n  canvas.addEventListener('click', (e) => {\n    if (toolkit.operation === 'delete') {\n      if (!(e.target instanceof SVGElement)) return\n      if (e.target === canvas) return\n      e.target.remove()\n      return\n    }\n\n    if (toolkit.operation === 'fill') {\n      if (!(e.target instanceof SVGElement)) return\n      if (e.target === canvas) return\n      if (\n        e.target instanceof SVGLineElement ||\n        e.target instanceof SVGPolylineElement ||\n        e.target instanceof SVGPathElement\n      ) {\n        e.target.setAttribute('stroke', toolkit.color)\n      } else {\n        e.target.setAttribute('fill', toolkit.color)\n      }\n      return\n    }\n\n    if (toolkit.operation === 'copy') {\n      if (!(e.target instanceof SVGElement)) return\n      if (e.target === canvas) return\n\n      const clone = /** @type {SVGElement} */ (e.target.cloneNode(true))\n      clone.removeAttribute('id')\n\n      const dx = 20\n      const dy = 20\n\n      if (clone instanceof SVGRectElement) {\n        const x = parseFloat(clone.getAttribute('x') || '0')\n        const y = parseFloat(clone.getAttribute('y') || '0')\n        clone.setAttribute('x', String(x + dx))\n        clone.setAttribute('y', String(y + dy))\n      } else if (clone instanceof SVGCircleElement) {\n        const cx = parseFloat(clone.getAttribute('cx') || '0')\n        const cy = parseFloat(clone.getAttribute('cy') || '0')\n        clone.setAttribute('cx', String(cx + dx))\n        clone.setAttribute('cy', String(cy + dy))\n      } else if (clone instanceof SVGEllipseElement) {\n        const cx = parseFloat(clone.getAttribute('cx') || '0')\n        const cy = parseFloat(clone.getAttribute('cy') || '0')\n        clone.setAttribute('cx', String(cx + dx))\n        clone.setAttribute('cy', String(cy + dy))\n      } else if (clone instanceof SVGLineElement) {\n        const x1 = parseFloat(clone.getAttribute('x1') || '0')\n        const y1 = parseFloat(clone.getAttribute('y1') || '0')\n        const x2 = parseFloat(clone.getAttribute('x2') || '0')\n        const y2 = parseFloat(clone.getAttribute('y2') || '0')\n        clone.setAttribute('x1', String(x1 + dx))\n        clone.setAttribute('y1', String(y1 + dy))\n        clone.setAttribute('x2', String(x2 + dx))\n        clone.setAttribute('y2', String(y2 + dy))\n      } else if (clone instanceof SVGPolylineElement) {\n        const points = clone.getAttribute('points')\n        if (points) {\n          const newPoints = points\n            .trim()\n            .split(/\\s+/)\n            .map((pt) => {\n              const [px, py] = pt.split(',').map(parseFloat)\n              return `${px + dx},${py + dy}`\n            })\n            .join(' ')\n          clone.setAttribute('points', newPoints)\n        }\n      } else if (clone instanceof SVGPolygonElement) {\n        const points = clone.getAttribute('points')\n        if (points) {\n          const newPoints = points\n            .trim()\n            .split(/\\s+/)\n            .map((pt) => {\n              const [px, py] = pt.split(',').map(parseFloat)\n              return `${px + dx},${py + dy}`\n            })\n            .join(' ')\n          clone.setAttribute('points', newPoints)\n        }\n      } else if (clone instanceof SVGPathElement) {\n        const d = clone.getAttribute('d')\n        if (d) {\n          const newD = d.replace(/(-?\\d*\\.?\\d+),(-?\\d*\\.?\\d+)/g, (_, px, py) => {\n            const nx = parseFloat(px) + dx\n            const ny = parseFloat(py) + dy\n            return `${nx},${ny}`\n          })\n          clone.setAttribute('d', newD)\n        }\n      } else if (clone instanceof SVGTextElement) {\n        const x = parseFloat(clone.getAttribute('x') || '0')\n        const y = parseFloat(clone.getAttribute('y') || '0')\n        clone.setAttribute('x', String(x + dx))\n        clone.setAttribute('y', String(y + dy))\n      }\n\n      canvas.appendChild(clone)\n      return\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 42 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:22:1 › create minimal line ───────────────────────────────────\n    Error: expect(received).toBeCloseTo(expected)\n    Expected: 9\n    Received: 0\n    Expected precision:    2\n    Expected difference: < 0.005\n    Received difference:   9\n      35 |\n      36 |   const offset = await getOffsetByLocator(shape)\n    > 37 |   await expect(Math.sqrt(offset.width ** 2 + offset.height ** 2)).toBeCloseTo(9)\n         |                                                                   ^\n      38 | })\n      39 |\n      40 | test('create minimal line 2', async ({ page }) => {\n        at ./task-8.spec.js:37:67\n    Error Context: test-results/task-8-create-minimal-line-chromium/error-context.md\n  2) [chromium] › test/task-8.spec.js:80:1 › create minimal rect ───────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"50\"\n    Received: \"45.5\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"45.5\" y=\"45.5\" width=\"9\" height=\"9\" fill=\"white\" stroke-width=\"9\" stroke=\"#000000\"></rect>\n          - unexpected value \"45.5\"\n      89 |   const lineWidth = parseFloat((await page.locator('.line-width').inputValue()) ?? '0')\n      90 |   await expect(shape).toBeAttached()\n    > 91 |   await expect(shape).toHaveAttribute('x', '50')\n         |                       ^\n      92 |   await expect(shape).toHaveAttribute('y', '50')\n      93 |   await expect(shape).toHaveAttribute('width', '9')\n      94 |   await expect(shape).toHaveAttribute('height', '9')\n        at ./task-8.spec.js:91:23\n    Error Context: test-results/task-8-create-minimal-rect-chromium/error-context.md\n  3) [chromium] › test/task-8.spec.js:97:1 › create minimal rect 2 ─────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"50\"\n    Received: \"45.5\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"45.5\" y=\"45.5\" width=\"9\" height=\"9\" fill=\"white\" stroke-width=\"9\" stroke=\"#000000\"></rect>\n          - unexpected value \"45.5\"\n      106 |\n      107 |   await expect(shape).toBeAttached()\n    > 108 |   await expect(shape).toHaveAttribute('x', '50')\n          |                       ^\n      109 |   await expect(shape).toHaveAttribute('y', '50')\n      110 |   await expect(shape).toHaveAttribute('width', '9')\n      111 |   await expect(shape).toHaveAttribute('height', '9')\n        at ./task-8.spec.js:108:23\n    Error Context: test-results/task-8-create-minimal-rect-2-chromium/error-context.md\n  4) [chromium] › test/task-8.spec.js:114:1 › create minimal rect 3 ────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"50\"\n    Received: \"45.5\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect y=\"50\" x=\"45.5\" width=\"9\" height=\"10\" fill=\"white\" stroke-width=\"9\" stroke=\"#000000\"></rect>\n          - unexpected value \"45.5\"\n      124 |   const lineWidth = 9\n      125 |   await expect(shape).toBeAttached()\n    > 126 |   await expect(shape).toHaveAttribute('x', '50')\n          |                       ^\n      127 |   await expect(shape).toHaveAttribute('y', '50')\n      128 |   await expect(shape).toHaveAttribute('width', '9')\n      129 |   await expect(shape).toHaveAttribute('height', '10')\n        at ./task-8.spec.js:126:23\n    Error Context: test-results/task-8-create-minimal-rect-3-chromium/error-context.md\n  5) [chromium] › test/task-8.spec.js:132:1 › create minimal rect 4 ────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"49\"\n    Received: \"45.5\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"45.5\" y=\"45.5\" width=\"9\" height=\"9\" fill=\"white\" stroke-width=\"9\" stroke=\"#000000\"></rect>\n          - unexpected value \"45.5\"\n      141 |\n      142 |   await expect(shape).toBeAttached()\n    > 143 |   await expect(shape).toHaveAttribute('x', '49')\n          |                       ^\n      144 |   await expect(shape).toHaveAttribute('y', '49')\n      145 |   await expect(shape).toHaveAttribute('width', '9')\n      146 |   await expect(shape).toHaveAttribute('height', '9')\n        at ./task-8.spec.js:143:23\n    Error Context: test-results/task-8-create-minimal-rect-4-chromium/error-context.md\n  5 failed\n    [chromium] › test/task-8.spec.js:22:1 › create minimal line ────────────────────────────────────\n    [chromium] › test/task-8.spec.js:80:1 › create minimal rect ────────────────────────────────────\n    [chromium] › test/task-8.spec.js:97:1 › create minimal rect 2 ──────────────────────────────────\n    [chromium] › test/task-8.spec.js:114:1 › create minimal rect 3 ─────────────────────────────────\n    [chromium] › test/task-8.spec.js:132:1 › create minimal rect 4 ─────────────────────────────────\n  37 passed (7.5s)"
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
/common/Canvas.scss
.canvas {
  flex: 1;
  background-color: #eee;

  // & > * {
  //   transform-origin: center;
  // }
}
/common/Toolkit.js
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
      if (e.key === 'Escape') {
        this.operationInput = null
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

  /** @param {HTMLInputElement | null} _operationInput */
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
/common/Toolkit.scss
$move-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>");
$rotate-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>");
$zoom-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>");
$copy-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>");
$delete-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>");
$fill-icon: url("data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>");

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
/common/config.scss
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
/common/util.js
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
/index.html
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
/index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  /** @type {SVGSVGElement | null} */
  const canvas = document.querySelector('.canvas')

  if (!canvas) return

  let isDrawing = false
  /** @type {SVGLineElement | SVGRectElement | SVGCircleElement | SVGEllipseElement | null} */
  let currentShape = null
  let startPoint = { x: 0, y: 0 }

  const getSVGPoint = (svg, clientX, clientY) => {
    const point = svg.createSVGPoint()
    point.x = clientX
    point.y = clientY
    const ctm = svg.getScreenCTM()
    if (!ctm) return { x: clientX, y: clientY }
    const svgPoint = point.matrixTransform(ctm.inverse())
    return { x: svgPoint.x, y: svgPoint.y }
  }

  canvas.addEventListener('mousedown', (e) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('fill', 'none')

      canvas.appendChild(line)
      currentShape = line
    } else if (toolkit.operation === 'rect') {
      const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rect.setAttribute('x', String(x))
      rect.setAttribute('y', String(y))
      rect.setAttribute('width', '0')
      rect.setAttribute('height', '0')
      rect.setAttribute('stroke-width', String(toolkit.lineWidth))
      rect.setAttribute('stroke', toolkit.color)
      rect.setAttribute('fill', 'white')

      canvas.appendChild(rect)
      currentShape = rect
    } else if (toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', String(x))
      circle.setAttribute('cy', String(y))
      circle.setAttribute('r', '0')
      circle.setAttribute('stroke-width', String(toolkit.lineWidth))
      circle.setAttribute('stroke', toolkit.color)
      circle.setAttribute('fill', 'white')

      canvas.appendChild(circle)
      currentShape = circle
    } else if (toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', String(x))
      ellipse.setAttribute('cy', String(y))
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipse.setAttribute('stroke', toolkit.color)
      ellipse.setAttribute('fill', 'white')

      canvas.appendChild(ellipse)
      currentShape = ellipse
    }
  })

  canvas.addEventListener('mousemove', (e) => {
    if (
      !isDrawing ||
      !currentShape ||
      (toolkit.operation !== 'line' &&
        toolkit.operation !== 'rect' &&
        toolkit.operation !== 'circle' &&
        toolkit.operation !== 'ellipse')
    )
      return

    const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      const x1 = startPoint.x
      const y1 = startPoint.y
      let x2 = x
      let y2 = y

      let dx = x2 - x1
      let dy = y2 - y1
      let length = Math.sqrt(dx * dx + dy * dy)
      const minLength = toolkit.lineWidth

      if (length > 0 && length < minLength) {
        const scale = minLength / length
        x2 = x1 + dx * scale
        y2 = y1 + dy * scale
        dx = x2 - x1
        dy = y2 - y1
        length = minLength
      }

      currentShape.setAttribute('x1', String(x1))
      currentShape.setAttribute('y1', String(y1))
      currentShape.setAttribute('x2', String(x2))
      currentShape.setAttribute('y2', String(y2))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
      }
      if (height < toolkit.lineWidth) {
        height = toolkit.lineWidth
      }

      const finalX = startPoint.x - width / 2
      const finalY = startPoint.y - height / 2

      currentShape.setAttribute('x', String(finalX))
      currentShape.setAttribute('y', String(finalY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)

      let centerX = rectX + width / 2
      let centerY = rectY + Math.abs(y - startPoint.y) / 2
      let radius = width / 2

      const minRadius = toolkit.lineWidth / 2
      if (radius < minRadius) {
        radius = minRadius
      }

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      const minRadius = toolkit.lineWidth / 2
      if (width / 2 < minRadius) width = minRadius * 2
      if (height / 2 < minRadius) height = minRadius * 2

      const centerX = startPoint.x
      const centerY = startPoint.y
      let radiusX = width / 2
      let radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !currentShape) return

    if (toolkit.operation === 'line' && currentShape instanceof SVGLineElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const x1 = startPoint.x
      const y1 = startPoint.y
      let x2 = x
      let y2 = y

      let dx = x2 - x1
      let dy = y2 - y1
      let length = Math.sqrt(dx * dx + dy * dy)
      const minLength = toolkit.lineWidth

      if (length > 0 && length < minLength) {
        const scale = minLength / length
        x2 = x1 + dx * scale
        y2 = y1 + dy * scale
        dx = x2 - x1
        dy = y2 - y1
        length = minLength
      }

      currentShape.setAttribute('x1', String(x1))
      currentShape.setAttribute('y1', String(y1))
      currentShape.setAttribute('x2', String(x2))
      currentShape.setAttribute('y2', String(y2))
    } else if (toolkit.operation === 'rect' && currentShape instanceof SVGRectElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
      }
      if (height < toolkit.lineWidth) {
        height = toolkit.lineWidth
      }

      const finalX = startPoint.x - width / 2
      const finalY = startPoint.y - height / 2

      currentShape.setAttribute('x', String(finalX))
      currentShape.setAttribute('y', String(finalY))
      currentShape.setAttribute('width', String(width))
      currentShape.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentShape instanceof SVGCircleElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)

      let centerX = rectX + width / 2
      let centerY = rectY + Math.abs(y - startPoint.y) / 2
      let radius = width / 2

      const minRadius = toolkit.lineWidth / 2
      if (radius < minRadius) {
        radius = minRadius
      }

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentShape instanceof SVGEllipseElement) {
      const { x, y } = getSVGPoint(canvas, e.clientX, e.clientY)
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      const minRadius = toolkit.lineWidth / 2
      if (width / 2 < minRadius) width = minRadius * 2
      if (height / 2 < minRadius) height = minRadius * 2

      const centerX = startPoint.x
      const centerY = startPoint.y
      let radiusX = width / 2
      let radiusY = height / 2

      currentShape.setAttribute('cx', String(centerX))
      currentShape.setAttribute('cy', String(centerY))
      currentShape.setAttribute('rx', String(radiusX))
      currentShape.setAttribute('ry', String(radiusY))
    }

    isDrawing = false
    currentShape = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', () => {
    isDrawing = false
    currentShape = null
  })

  canvas.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return
      e.target.remove()
      return
    }

    if (toolkit.operation === 'fill') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return
      if (
        e.target instanceof SVGLineElement ||
        e.target instanceof SVGPolylineElement ||
        e.target instanceof SVGPathElement
      ) {
        e.target.setAttribute('stroke', toolkit.color)
      } else {
        e.target.setAttribute('fill', toolkit.color)
      }
      return
    }

    if (toolkit.operation === 'copy') {
      if (!(e.target instanceof SVGElement)) return
      if (e.target === canvas) return

      const clone = /** @type {SVGElement} */ (e.target.cloneNode(true))
      clone.removeAttribute('id')

      const dx = 20
      const dy = 20

      if (clone instanceof SVGRectElement) {
        const x = parseFloat(clone.getAttribute('x') || '0')
        const y = parseFloat(clone.getAttribute('y') || '0')
        clone.setAttribute('x', String(x + dx))
        clone.setAttribute('y', String(y + dy))
      } else if (clone instanceof SVGCircleElement) {
        const cx = parseFloat(clone.getAttribute('cx') || '0')
        const cy = parseFloat(clone.getAttribute('cy') || '0')
        clone.setAttribute('cx', String(cx + dx))
        clone.setAttribute('cy', String(cy + dy))
      } else if (clone instanceof SVGEllipseElement) {
        const cx = parseFloat(clone.getAttribute('cx') || '0')
        const cy = parseFloat(clone.getAttribute('cy') || '0')
        clone.setAttribute('cx', String(cx + dx))
        clone.setAttribute('cy', String(cy + dy))
      } else if (clone instanceof SVGLineElement) {
        const x1 = parseFloat(clone.getAttribute('x1') || '0')
        const y1 = parseFloat(clone.getAttribute('y1') || '0')
        const x2 = parseFloat(clone.getAttribute('x2') || '0')
        const y2 = parseFloat(clone.getAttribute('y2') || '0')
        clone.setAttribute('x1', String(x1 + dx))
        clone.setAttribute('y1', String(y1 + dy))
        clone.setAttribute('x2', String(x2 + dx))
        clone.setAttribute('y2', String(y2 + dy))
      } else if (clone instanceof SVGPolylineElement) {
        const points = clone.getAttribute('points')
        if (points) {
          const newPoints = points
            .trim()
            .split(/\s+/)
            .map((pt) => {
              const [px, py] = pt.split(',').map(parseFloat)
              return `${px + dx},${py + dy}`
            })
            .join(' ')
          clone.setAttribute('points', newPoints)
        }
      } else if (clone instanceof SVGPolygonElement) {
        const points = clone.getAttribute('points')
        if (points) {
          const newPoints = points
            .trim()
            .split(/\s+/)
            .map((pt) => {
              const [px, py] = pt.split(',').map(parseFloat)
              return `${px + dx},${py + dy}`
            })
            .join(' ')
          clone.setAttribute('points', newPoints)
        }
      } else if (clone instanceof SVGPathElement) {
        const d = clone.getAttribute('d')
        if (d) {
          const newD = d.replace(/(-?\d*\.?\d+),(-?\d*\.?\d+)/g, (_, px, py) => {
            const nx = parseFloat(px) + dx
            const ny = parseFloat(py) + dy
            return `${nx},${ny}`
          })
          clone.setAttribute('d', newD)
        }
      } else if (clone instanceof SVGTextElement) {
        const x = parseFloat(clone.getAttribute('x') || '0')
        const y = parseFloat(clone.getAttribute('y') || '0')
        clone.setAttribute('x', String(x + dx))
        clone.setAttribute('y', String(y + dy))
      }

      canvas.appendChild(clone)
      return
    }
  })
})
/index.scss
@use './common/config';
@use './common/Toolkit';
@use './common/Canvas';
```
