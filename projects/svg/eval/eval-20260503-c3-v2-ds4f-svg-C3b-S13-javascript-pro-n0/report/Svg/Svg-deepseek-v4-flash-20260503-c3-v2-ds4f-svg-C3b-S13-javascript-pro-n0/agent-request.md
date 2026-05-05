# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n})\n\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label line, use mouse in canvas to draw a svg line (line width is '.line-width' value, line color is '.color' value). The line's start point is the point when mouse pressing down and end point is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "deepseek-chat",
  "max_tokens": 102400,
  "temperature": 0,
  "stream": false
}
```

## Response
```javascript
index.js
import { Toolkit } from './common/Toolkit'
import { Canvas } from './common/Canvas'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = new Canvas('.canvas', toolkit)
})
```

```javascript
common/Canvas.js
import { EventEmitter } from './util'

export class Canvas extends EventEmitter {
  /**
   * @param {string} canvasSelector
   * @param {import('./Toolkit').Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    super()

    /** @type {SVGSVGElement} */
    this.svg = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentElement = null

    this.bindEvents()
  }

  bindEvents() {
    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))
    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))
    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))
    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseDown(e) {
    if (this.toolkit.operation !== 'line') return

    this.isDrawing = true
    const rect = this.svg.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    line.setAttribute('x1', this.startPoint.x.toString())
    line.setAttribute('y1', this.startPoint.y.toString())
    line.setAttribute('x2', this.startPoint.x.toString())
    line.setAttribute('y2', this.startPoint.y.toString())
    line.setAttribute('stroke', this.toolkit.color)
    line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
    line.setAttribute('stroke-linecap', 'round')
    this.svg.appendChild(line)
    this.currentElement = line
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseMove(e) {
    if (!this.isDrawing || !this.currentElement) return

    const rect = this.svg.getBoundingClientRect()
    const x = e.clientX - rect.left
    const y = e.clientY - rect.top

    this.currentElement.setAttribute('x2', x.toString())
    this.currentElement.setAttribute('y2', y.toString())
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseUp(e) {
    if (!this.isDrawing) return

    this.isDrawing = false
    this.currentElement = null
    this.startPoint = null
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { EventEmitter } from './util'\n\nexport class Canvas extends EventEmitter {\n  /**\n   * @param {string} canvasSelector\n   * @param {import('./Toolkit').Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    super()\n\n    /** @type {SVGSVGElement} */\n    this.svg = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentElement = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))\n    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))\n    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))\n    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseDown(e) {\n    if (this.toolkit.operation !== 'line') return\n\n    this.isDrawing = true\n    const rect = this.svg.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    line.setAttribute('x1', this.startPoint.x.toString())\n    line.setAttribute('y1', this.startPoint.y.toString())\n    line.setAttribute('x2', this.startPoint.x.toString())\n    line.setAttribute('y2', this.startPoint.y.toString())\n    line.setAttribute('stroke', this.toolkit.color)\n    line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n    line.setAttribute('stroke-linecap', 'round')\n    this.svg.appendChild(line)\n    this.currentElement = line\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseMove(e) {\n    if (!this.isDrawing || !this.currentElement) return\n\n    const rect = this.svg.getBoundingClientRect()\n    const x = e.clientX - rect.left\n    const y = e.clientY - rect.top\n\n    this.currentElement.setAttribute('x2', x.toString())\n    this.currentElement.setAttribute('y2', y.toString())\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseUp(e) {\n    if (!this.isDrawing) return\n\n    this.isDrawing = false\n    this.currentElement = null\n    this.startPoint = null\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "deepseek-chat",
  "max_tokens": 102400,
  "temperature": 0,
  "stream": false
}
```

## Response
```javascript
common/Canvas.js
import { EventEmitter } from './util'

export class Canvas extends EventEmitter {
  /**
   * @param {string} canvasSelector
   * @param {import('./Toolkit').Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    super()

    /** @type {SVGSVGElement} */
    this.svg = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentElement = null

    this.bindEvents()
  }

  bindEvents() {
    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))
    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))
    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))
    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseDown(e) {
    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect') return

    this.isDrawing = true
    const rect = this.svg.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    if (this.toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', this.startPoint.x.toString())
      line.setAttribute('y1', this.startPoint.y.toString())
      line.setAttribute('x2', this.startPoint.x.toString())
      line.setAttribute('y2', this.startPoint.y.toString())
      line.setAttribute('stroke', this.toolkit.color)
      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      line.setAttribute('stroke-linecap', 'round')
      this.svg.appendChild(line)
      this.currentElement = line
    } else if (this.toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', this.startPoint.x.toString())
      rectEl.setAttribute('y', this.startPoint.y.toString())
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('fill', 'white')
      rectEl.setAttribute('stroke', this.toolkit.color)
      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(rectEl)
      this.currentElement = rectEl
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseMove(e) {
    if (!this.isDrawing || !this.currentElement) return

    const rect = this.svg.getBoundingClientRect()
    const x = e.clientX - rect.left
    const y = e.clientY - rect.top

    if (this.toolkit.operation === 'line') {
      this.currentElement.setAttribute('x2', x.toString())
      this.currentElement.setAttribute('y2', y.toString())
    } else if (this.toolkit.operation === 'rect') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY

      if (width >= 0) {
        this.currentElement.setAttribute('x', startX.toString())
        this.currentElement.setAttribute('width', width.toString())
      } else {
        this.currentElement.setAttribute('x', x.toString())
        this.currentElement.setAttribute('width', Math.abs(width).toString())
      }

      if (height >= 0) {
        this.currentElement.setAttribute('y', startY.toString())
        this.currentElement.setAttribute('height', height.toString())
      } else {
        this.currentElement.setAttribute('y', y.toString())
        this.currentElement.setAttribute('height', Math.abs(height).toString())
      }
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseUp(e) {
    if (!this.isDrawing) return

    this.isDrawing = false
    this.currentElement = null
    this.startPoint = null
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { EventEmitter } from './util'\n\nexport class Canvas extends EventEmitter {\n  /**\n   * @param {string} canvasSelector\n   * @param {import('./Toolkit').Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    super()\n\n    /** @type {SVGSVGElement} */\n    this.svg = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentElement = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))\n    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))\n    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))\n    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseDown(e) {\n    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect') return\n\n    this.isDrawing = true\n    const rect = this.svg.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    if (this.toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', this.startPoint.x.toString())\n      line.setAttribute('y1', this.startPoint.y.toString())\n      line.setAttribute('x2', this.startPoint.x.toString())\n      line.setAttribute('y2', this.startPoint.y.toString())\n      line.setAttribute('stroke', this.toolkit.color)\n      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      line.setAttribute('stroke-linecap', 'round')\n      this.svg.appendChild(line)\n      this.currentElement = line\n    } else if (this.toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', this.startPoint.x.toString())\n      rectEl.setAttribute('y', this.startPoint.y.toString())\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('fill', 'white')\n      rectEl.setAttribute('stroke', this.toolkit.color)\n      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(rectEl)\n      this.currentElement = rectEl\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseMove(e) {\n    if (!this.isDrawing || !this.currentElement) return\n\n    const rect = this.svg.getBoundingClientRect()\n    const x = e.clientX - rect.left\n    const y = e.clientY - rect.top\n\n    if (this.toolkit.operation === 'line') {\n      this.currentElement.setAttribute('x2', x.toString())\n      this.currentElement.setAttribute('y2', y.toString())\n    } else if (this.toolkit.operation === 'rect') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n\n      if (width >= 0) {\n        this.currentElement.setAttribute('x', startX.toString())\n        this.currentElement.setAttribute('width', width.toString())\n      } else {\n        this.currentElement.setAttribute('x', x.toString())\n        this.currentElement.setAttribute('width', Math.abs(width).toString())\n      }\n\n      if (height >= 0) {\n        this.currentElement.setAttribute('y', startY.toString())\n        this.currentElement.setAttribute('height', height.toString())\n      } else {\n        this.currentElement.setAttribute('y', y.toString())\n        this.currentElement.setAttribute('height', Math.abs(height).toString())\n      }\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseUp(e) {\n    if (!this.isDrawing) return\n\n    this.isDrawing = false\n    this.currentElement = null\n    this.startPoint = null\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label circle, use mouse in canvas to draw a svg circle (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The circle's center is the rect center, radius is the half rect width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "deepseek-chat",
  "max_tokens": 102400,
  "temperature": 0,
  "stream": false
}
```

## Response
```javascript
common/Canvas.js
import { EventEmitter } from './util'

export class Canvas extends EventEmitter {
  /**
   * @param {string} canvasSelector
   * @param {import('./Toolkit').Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    super()

    /** @type {SVGSVGElement} */
    this.svg = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentElement = null

    this.bindEvents()
  }

  bindEvents() {
    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))
    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))
    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))
    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseDown(e) {
    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle') return

    this.isDrawing = true
    const rect = this.svg.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    if (this.toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', this.startPoint.x.toString())
      line.setAttribute('y1', this.startPoint.y.toString())
      line.setAttribute('x2', this.startPoint.x.toString())
      line.setAttribute('y2', this.startPoint.y.toString())
      line.setAttribute('stroke', this.toolkit.color)
      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      line.setAttribute('stroke-linecap', 'round')
      this.svg.appendChild(line)
      this.currentElement = line
    } else if (this.toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', this.startPoint.x.toString())
      rectEl.setAttribute('y', this.startPoint.y.toString())
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('fill', 'white')
      rectEl.setAttribute('stroke', this.toolkit.color)
      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(rectEl)
      this.currentElement = rectEl
    } else if (this.toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', this.startPoint.x.toString())
      circle.setAttribute('cy', this.startPoint.y.toString())
      circle.setAttribute('r', '0')
      circle.setAttribute('fill', 'white')
      circle.setAttribute('stroke', this.toolkit.color)
      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(circle)
      this.currentElement = circle
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseMove(e) {
    if (!this.isDrawing || !this.currentElement) return

    const rect = this.svg.getBoundingClientRect()
    const x = e.clientX - rect.left
    const y = e.clientY - rect.top

    if (this.toolkit.operation === 'line') {
      this.currentElement.setAttribute('x2', x.toString())
      this.currentElement.setAttribute('y2', y.toString())
    } else if (this.toolkit.operation === 'rect') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY

      if (width >= 0) {
        this.currentElement.setAttribute('x', startX.toString())
        this.currentElement.setAttribute('width', width.toString())
      } else {
        this.currentElement.setAttribute('x', x.toString())
        this.currentElement.setAttribute('width', Math.abs(width).toString())
      }

      if (height >= 0) {
        this.currentElement.setAttribute('y', startY.toString())
        this.currentElement.setAttribute('height', height.toString())
      } else {
        this.currentElement.setAttribute('y', y.toString())
        this.currentElement.setAttribute('height', Math.abs(height).toString())
      }
    } else if (this.toolkit.operation === 'circle') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      const radius = Math.abs(width) / 2

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('r', radius.toString())
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseUp(e) {
    if (!this.isDrawing) return

    this.isDrawing = false
    this.currentElement = null
    this.startPoint = null
  }
}
```
# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { EventEmitter } from './util'\n\nexport class Canvas extends EventEmitter {\n  /**\n   * @param {string} canvasSelector\n   * @param {import('./Toolkit').Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    super()\n\n    /** @type {SVGSVGElement} */\n    this.svg = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentElement = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))\n    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))\n    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))\n    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseDown(e) {\n    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle') return\n\n    this.isDrawing = true\n    const rect = this.svg.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    if (this.toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', this.startPoint.x.toString())\n      line.setAttribute('y1', this.startPoint.y.toString())\n      line.setAttribute('x2', this.startPoint.x.toString())\n      line.setAttribute('y2', this.startPoint.y.toString())\n      line.setAttribute('stroke', this.toolkit.color)\n      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      line.setAttribute('stroke-linecap', 'round')\n      this.svg.appendChild(line)\n      this.currentElement = line\n    } else if (this.toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', this.startPoint.x.toString())\n      rectEl.setAttribute('y', this.startPoint.y.toString())\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('fill', 'white')\n      rectEl.setAttribute('stroke', this.toolkit.color)\n      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(rectEl)\n      this.currentElement = rectEl\n    } else if (this.toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', this.startPoint.x.toString())\n      circle.setAttribute('cy', this.startPoint.y.toString())\n      circle.setAttribute('r', '0')\n      circle.setAttribute('fill', 'white')\n      circle.setAttribute('stroke', this.toolkit.color)\n      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(circle)\n      this.currentElement = circle\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseMove(e) {\n    if (!this.isDrawing || !this.currentElement) return\n\n    const rect = this.svg.getBoundingClientRect()\n    const x = e.clientX - rect.left\n    const y = e.clientY - rect.top\n\n    if (this.toolkit.operation === 'line') {\n      this.currentElement.setAttribute('x2', x.toString())\n      this.currentElement.setAttribute('y2', y.toString())\n    } else if (this.toolkit.operation === 'rect') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n\n      if (width >= 0) {\n        this.currentElement.setAttribute('x', startX.toString())\n        this.currentElement.setAttribute('width', width.toString())\n      } else {\n        this.currentElement.setAttribute('x', x.toString())\n        this.currentElement.setAttribute('width', Math.abs(width).toString())\n      }\n\n      if (height >= 0) {\n        this.currentElement.setAttribute('y', startY.toString())\n        this.currentElement.setAttribute('height', height.toString())\n      } else {\n        this.currentElement.setAttribute('y', y.toString())\n        this.currentElement.setAttribute('height', Math.abs(height).toString())\n      }\n    } else if (this.toolkit.operation === 'circle') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      const radius = Math.abs(width) / 2\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('r', radius.toString())\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseUp(e) {\n    if (!this.isDrawing) return\n\n    this.isDrawing = false\n    this.currentElement = null\n    this.startPoint = null\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "deepseek-chat",
  "max_tokens": 102400,
  "temperature": 0,
  "stream": false
}
```

## Response
```javascript
common/Canvas.js
import { EventEmitter } from './util'

export class Canvas extends EventEmitter {
  /**
   * @param {string} canvasSelector
   * @param {import('./Toolkit').Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    super()

    /** @type {SVGSVGElement} */
    this.svg = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentElement = null

    this.bindEvents()
  }

  bindEvents() {
    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))
    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))
    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))
    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseDown(e) {
    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return

    this.isDrawing = true
    const rect = this.svg.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    if (this.toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', this.startPoint.x.toString())
      line.setAttribute('y1', this.startPoint.y.toString())
      line.setAttribute('x2', this.startPoint.x.toString())
      line.setAttribute('y2', this.startPoint.y.toString())
      line.setAttribute('stroke', this.toolkit.color)
      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      line.setAttribute('stroke-linecap', 'round')
      this.svg.appendChild(line)
      this.currentElement = line
    } else if (this.toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', this.startPoint.x.toString())
      rectEl.setAttribute('y', this.startPoint.y.toString())
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('fill', 'white')
      rectEl.setAttribute('stroke', this.toolkit.color)
      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(rectEl)
      this.currentElement = rectEl
    } else if (this.toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', this.startPoint.x.toString())
      circle.setAttribute('cy', this.startPoint.y.toString())
      circle.setAttribute('r', '0')
      circle.setAttribute('fill', 'white')
      circle.setAttribute('stroke', this.toolkit.color)
      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(circle)
      this.currentElement = circle
    } else if (this.toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', this.startPoint.x.toString())
      ellipse.setAttribute('cy', this.startPoint.y.toString())
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('fill', 'white')
      ellipse.setAttribute('stroke', this.toolkit.color)
      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(ellipse)
      this.currentElement = ellipse
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseMove(e) {
    if (!this.isDrawing || !this.currentElement) return

    const rect = this.svg.getBoundingClientRect()
    const x = e.clientX - rect.left
    const y = e.clientY - rect.top

    if (this.toolkit.operation === 'line') {
      this.currentElement.setAttribute('x2', x.toString())
      this.currentElement.setAttribute('y2', y.toString())
    } else if (this.toolkit.operation === 'rect') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY

      if (width >= 0) {
        this.currentElement.setAttribute('x', startX.toString())
        this.currentElement.setAttribute('width', width.toString())
      } else {
        this.currentElement.setAttribute('x', x.toString())
        this.currentElement.setAttribute('width', Math.abs(width).toString())
      }

      if (height >= 0) {
        this.currentElement.setAttribute('y', startY.toString())
        this.currentElement.setAttribute('height', height.toString())
      } else {
        this.currentElement.setAttribute('y', y.toString())
        this.currentElement.setAttribute('height', Math.abs(height).toString())
      }
    } else if (this.toolkit.operation === 'circle') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      const radius = Math.abs(width) / 2

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('r', radius.toString())
    } else if (this.toolkit.operation === 'ellipse') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      const rx = Math.abs(width) / 2
      const ry = Math.abs(height) / 2

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('rx', rx.toString())
      this.currentElement.setAttribute('ry', ry.toString())
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseUp(e) {
    if (!this.isDrawing) return

    this.isDrawing = false
    this.currentElement = null
    this.startPoint = null
  }
}
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { EventEmitter } from './util'\n\nexport class Canvas extends EventEmitter {\n  /**\n   * @param {string} canvasSelector\n   * @param {import('./Toolkit').Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    super()\n\n    /** @type {SVGSVGElement} */\n    this.svg = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentElement = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))\n    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))\n    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))\n    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseDown(e) {\n    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return\n\n    this.isDrawing = true\n    const rect = this.svg.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    if (this.toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', this.startPoint.x.toString())\n      line.setAttribute('y1', this.startPoint.y.toString())\n      line.setAttribute('x2', this.startPoint.x.toString())\n      line.setAttribute('y2', this.startPoint.y.toString())\n      line.setAttribute('stroke', this.toolkit.color)\n      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      line.setAttribute('stroke-linecap', 'round')\n      this.svg.appendChild(line)\n      this.currentElement = line\n    } else if (this.toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', this.startPoint.x.toString())\n      rectEl.setAttribute('y', this.startPoint.y.toString())\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('fill', 'white')\n      rectEl.setAttribute('stroke', this.toolkit.color)\n      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(rectEl)\n      this.currentElement = rectEl\n    } else if (this.toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', this.startPoint.x.toString())\n      circle.setAttribute('cy', this.startPoint.y.toString())\n      circle.setAttribute('r', '0')\n      circle.setAttribute('fill', 'white')\n      circle.setAttribute('stroke', this.toolkit.color)\n      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(circle)\n      this.currentElement = circle\n    } else if (this.toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', this.startPoint.x.toString())\n      ellipse.setAttribute('cy', this.startPoint.y.toString())\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('fill', 'white')\n      ellipse.setAttribute('stroke', this.toolkit.color)\n      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(ellipse)\n      this.currentElement = ellipse\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseMove(e) {\n    if (!this.isDrawing || !this.currentElement) return\n\n    const rect = this.svg.getBoundingClientRect()\n    const x = e.clientX - rect.left\n    const y = e.clientY - rect.top\n\n    if (this.toolkit.operation === 'line') {\n      this.currentElement.setAttribute('x2', x.toString())\n      this.currentElement.setAttribute('y2', y.toString())\n    } else if (this.toolkit.operation === 'rect') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n\n      if (width >= 0) {\n        this.currentElement.setAttribute('x', startX.toString())\n        this.currentElement.setAttribute('width', width.toString())\n      } else {\n        this.currentElement.setAttribute('x', x.toString())\n        this.currentElement.setAttribute('width', Math.abs(width).toString())\n      }\n\n      if (height >= 0) {\n        this.currentElement.setAttribute('y', startY.toString())\n        this.currentElement.setAttribute('height', height.toString())\n      } else {\n        this.currentElement.setAttribute('y', y.toString())\n        this.currentElement.setAttribute('height', Math.abs(height).toString())\n      }\n    } else if (this.toolkit.operation === 'circle') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      const radius = Math.abs(width) / 2\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('r', radius.toString())\n    } else if (this.toolkit.operation === 'ellipse') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      const rx = Math.abs(width) / 2\n      const ry = Math.abs(height) / 2\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('rx', rx.toString())\n      this.currentElement.setAttribute('ry', ry.toString())\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseUp(e) {\n    if (!this.isDrawing) return\n\n    this.isDrawing = false\n    this.currentElement = null\n    this.startPoint = null\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "deepseek-chat",
  "max_tokens": 102400,
  "temperature": 0,
  "stream": false
}
```

## Response
```javascript
common/Canvas.js
import { EventEmitter } from './util'

export class Canvas extends EventEmitter {
  /**
   * @param {string} canvasSelector
   * @param {import('./Toolkit').Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    super()

    /** @type {SVGSVGElement} */
    this.svg = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentElement = null

    this.bindEvents()
  }

  bindEvents() {
    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))
    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))
    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))
    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseDown(e) {
    if (this.toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        this.svg.removeChild(target)
      }
      return
    }

    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return

    this.isDrawing = true
    const rect = this.svg.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    if (this.toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', this.startPoint.x.toString())
      line.setAttribute('y1', this.startPoint.y.toString())
      line.setAttribute('x2', this.startPoint.x.toString())
      line.setAttribute('y2', this.startPoint.y.toString())
      line.setAttribute('stroke', this.toolkit.color)
      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      line.setAttribute('stroke-linecap', 'round')
      this.svg.appendChild(line)
      this.currentElement = line
    } else if (this.toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', this.startPoint.x.toString())
      rectEl.setAttribute('y', this.startPoint.y.toString())
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('fill', 'white')
      rectEl.setAttribute('stroke', this.toolkit.color)
      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(rectEl)
      this.currentElement = rectEl
    } else if (this.toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', this.startPoint.x.toString())
      circle.setAttribute('cy', this.startPoint.y.toString())
      circle.setAttribute('r', '0')
      circle.setAttribute('fill', 'white')
      circle.setAttribute('stroke', this.toolkit.color)
      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(circle)
      this.currentElement = circle
    } else if (this.toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', this.startPoint.x.toString())
      ellipse.setAttribute('cy', this.startPoint.y.toString())
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('fill', 'white')
      ellipse.setAttribute('stroke', this.toolkit.color)
      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(ellipse)
      this.currentElement = ellipse
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseMove(e) {
    if (!this.isDrawing || !this.currentElement) return

    const rect = this.svg.getBoundingClientRect()
    const x = e.clientX - rect.left
    const y = e.clientY - rect.top

    if (this.toolkit.operation === 'line') {
      this.currentElement.setAttribute('x2', x.toString())
      this.currentElement.setAttribute('y2', y.toString())
    } else if (this.toolkit.operation === 'rect') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY

      if (width >= 0) {
        this.currentElement.setAttribute('x', startX.toString())
        this.currentElement.setAttribute('width', width.toString())
      } else {
        this.currentElement.setAttribute('x', x.toString())
        this.currentElement.setAttribute('width', Math.abs(width).toString())
      }

      if (height >= 0) {
        this.currentElement.setAttribute('y', startY.toString())
        this.currentElement.setAttribute('height', height.toString())
      } else {
        this.currentElement.setAttribute('y', y.toString())
        this.currentElement.setAttribute('height', Math.abs(height).toString())
      }
    } else if (this.toolkit.operation === 'circle') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      const radius = Math.abs(width) / 2

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('r', radius.toString())
    } else if (this.toolkit.operation === 'ellipse') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      const rx = Math.abs(width) / 2
      const ry = Math.abs(height) / 2

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('rx', rx.toString())
      this.currentElement.setAttribute('ry', ry.toString())
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseUp(e) {
    if (!this.isDrawing) return

    this.isDrawing = false
    this.currentElement = null
    this.startPoint = null
  }
}
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { EventEmitter } from './util'\n\nexport class Canvas extends EventEmitter {\n  /**\n   * @param {string} canvasSelector\n   * @param {import('./Toolkit').Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    super()\n\n    /** @type {SVGSVGElement} */\n    this.svg = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentElement = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))\n    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))\n    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))\n    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseDown(e) {\n    if (this.toolkit.operation === 'delete') {\n      const target = e.target\n      if (target && target !== this.svg && target.parentNode === this.svg) {\n        this.svg.removeChild(target)\n      }\n      return\n    }\n\n    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return\n\n    this.isDrawing = true\n    const rect = this.svg.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    if (this.toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', this.startPoint.x.toString())\n      line.setAttribute('y1', this.startPoint.y.toString())\n      line.setAttribute('x2', this.startPoint.x.toString())\n      line.setAttribute('y2', this.startPoint.y.toString())\n      line.setAttribute('stroke', this.toolkit.color)\n      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      line.setAttribute('stroke-linecap', 'round')\n      this.svg.appendChild(line)\n      this.currentElement = line\n    } else if (this.toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', this.startPoint.x.toString())\n      rectEl.setAttribute('y', this.startPoint.y.toString())\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('fill', 'white')\n      rectEl.setAttribute('stroke', this.toolkit.color)\n      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(rectEl)\n      this.currentElement = rectEl\n    } else if (this.toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', this.startPoint.x.toString())\n      circle.setAttribute('cy', this.startPoint.y.toString())\n      circle.setAttribute('r', '0')\n      circle.setAttribute('fill', 'white')\n      circle.setAttribute('stroke', this.toolkit.color)\n      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(circle)\n      this.currentElement = circle\n    } else if (this.toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', this.startPoint.x.toString())\n      ellipse.setAttribute('cy', this.startPoint.y.toString())\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('fill', 'white')\n      ellipse.setAttribute('stroke', this.toolkit.color)\n      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(ellipse)\n      this.currentElement = ellipse\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseMove(e) {\n    if (!this.isDrawing || !this.currentElement) return\n\n    const rect = this.svg.getBoundingClientRect()\n    const x = e.clientX - rect.left\n    const y = e.clientY - rect.top\n\n    if (this.toolkit.operation === 'line') {\n      this.currentElement.setAttribute('x2', x.toString())\n      this.currentElement.setAttribute('y2', y.toString())\n    } else if (this.toolkit.operation === 'rect') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n\n      if (width >= 0) {\n        this.currentElement.setAttribute('x', startX.toString())\n        this.currentElement.setAttribute('width', width.toString())\n      } else {\n        this.currentElement.setAttribute('x', x.toString())\n        this.currentElement.setAttribute('width', Math.abs(width).toString())\n      }\n\n      if (height >= 0) {\n        this.currentElement.setAttribute('y', startY.toString())\n        this.currentElement.setAttribute('height', height.toString())\n      } else {\n        this.currentElement.setAttribute('y', y.toString())\n        this.currentElement.setAttribute('height', Math.abs(height).toString())\n      }\n    } else if (this.toolkit.operation === 'circle') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      const radius = Math.abs(width) / 2\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('r', radius.toString())\n    } else if (this.toolkit.operation === 'ellipse') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      const rx = Math.abs(width) / 2\n      const ry = Math.abs(height) / 2\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('rx', rx.toString())\n      this.currentElement.setAttribute('ry', ry.toString())\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseUp(e) {\n    if (!this.isDrawing) return\n\n    this.isDrawing = false\n    this.currentElement = null\n    this.startPoint = null\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "deepseek-chat",
  "max_tokens": 102400,
  "temperature": 0,
  "stream": false
}
```

## Response
```javascript
common/Canvas.js
import { EventEmitter } from './util'

export class Canvas extends EventEmitter {
  /**
   * @param {string} canvasSelector
   * @param {import('./Toolkit').Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    super()

    /** @type {SVGSVGElement} */
    this.svg = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentElement = null

    this.bindEvents()
  }

  bindEvents() {
    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))
    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))
    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))
    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseDown(e) {
    if (this.toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        this.svg.removeChild(target)
      }
      return
    }

    if (this.toolkit.operation === 'fill') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        target.setAttribute('fill', this.toolkit.color)
      }
      return
    }

    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return

    this.isDrawing = true
    const rect = this.svg.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    if (this.toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', this.startPoint.x.toString())
      line.setAttribute('y1', this.startPoint.y.toString())
      line.setAttribute('x2', this.startPoint.x.toString())
      line.setAttribute('y2', this.startPoint.y.toString())
      line.setAttribute('stroke', this.toolkit.color)
      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      line.setAttribute('stroke-linecap', 'round')
      this.svg.appendChild(line)
      this.currentElement = line
    } else if (this.toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', this.startPoint.x.toString())
      rectEl.setAttribute('y', this.startPoint.y.toString())
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('fill', 'white')
      rectEl.setAttribute('stroke', this.toolkit.color)
      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(rectEl)
      this.currentElement = rectEl
    } else if (this.toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', this.startPoint.x.toString())
      circle.setAttribute('cy', this.startPoint.y.toString())
      circle.setAttribute('r', '0')
      circle.setAttribute('fill', 'white')
      circle.setAttribute('stroke', this.toolkit.color)
      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(circle)
      this.currentElement = circle
    } else if (this.toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', this.startPoint.x.toString())
      ellipse.setAttribute('cy', this.startPoint.y.toString())
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('fill', 'white')
      ellipse.setAttribute('stroke', this.toolkit.color)
      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(ellipse)
      this.currentElement = ellipse
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseMove(e) {
    if (!this.isDrawing || !this.currentElement) return

    const rect = this.svg.getBoundingClientRect()
    const x = e.clientX - rect.left
    const y = e.clientY - rect.top

    if (this.toolkit.operation === 'line') {
      this.currentElement.setAttribute('x2', x.toString())
      this.currentElement.setAttribute('y2', y.toString())
    } else if (this.toolkit.operation === 'rect') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY

      if (width >= 0) {
        this.currentElement.setAttribute('x', startX.toString())
        this.currentElement.setAttribute('width', width.toString())
      } else {
        this.currentElement.setAttribute('x', x.toString())
        this.currentElement.setAttribute('width', Math.abs(width).toString())
      }

      if (height >= 0) {
        this.currentElement.setAttribute('y', startY.toString())
        this.currentElement.setAttribute('height', height.toString())
      } else {
        this.currentElement.setAttribute('y', y.toString())
        this.currentElement.setAttribute('height', Math.abs(height).toString())
      }
    } else if (this.toolkit.operation === 'circle') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      const radius = Math.abs(width) / 2

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('r', radius.toString())
    } else if (this.toolkit.operation === 'ellipse') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      const rx = Math.abs(width) / 2
      const ry = Math.abs(height) / 2

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('rx', rx.toString())
      this.currentElement.setAttribute('ry', ry.toString())
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseUp(e) {
    if (!this.isDrawing) return

    this.isDrawing = false
    this.currentElement = null
    this.startPoint = null
  }
}
```
# task-7 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { EventEmitter } from './util'\n\nexport class Canvas extends EventEmitter {\n  /**\n   * @param {string} canvasSelector\n   * @param {import('./Toolkit').Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    super()\n\n    /** @type {SVGSVGElement} */\n    this.svg = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentElement = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))\n    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))\n    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))\n    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseDown(e) {\n    if (this.toolkit.operation === 'delete') {\n      const target = e.target\n      if (target && target !== this.svg && target.parentNode === this.svg) {\n        this.svg.removeChild(target)\n      }\n      return\n    }\n\n    if (this.toolkit.operation === 'fill') {\n      const target = e.target\n      if (target && target !== this.svg && target.parentNode === this.svg) {\n        target.setAttribute('fill', this.toolkit.color)\n      }\n      return\n    }\n\n    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return\n\n    this.isDrawing = true\n    const rect = this.svg.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    if (this.toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', this.startPoint.x.toString())\n      line.setAttribute('y1', this.startPoint.y.toString())\n      line.setAttribute('x2', this.startPoint.x.toString())\n      line.setAttribute('y2', this.startPoint.y.toString())\n      line.setAttribute('stroke', this.toolkit.color)\n      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      line.setAttribute('stroke-linecap', 'round')\n      this.svg.appendChild(line)\n      this.currentElement = line\n    } else if (this.toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', this.startPoint.x.toString())\n      rectEl.setAttribute('y', this.startPoint.y.toString())\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('fill', 'white')\n      rectEl.setAttribute('stroke', this.toolkit.color)\n      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(rectEl)\n      this.currentElement = rectEl\n    } else if (this.toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', this.startPoint.x.toString())\n      circle.setAttribute('cy', this.startPoint.y.toString())\n      circle.setAttribute('r', '0')\n      circle.setAttribute('fill', 'white')\n      circle.setAttribute('stroke', this.toolkit.color)\n      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(circle)\n      this.currentElement = circle\n    } else if (this.toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', this.startPoint.x.toString())\n      ellipse.setAttribute('cy', this.startPoint.y.toString())\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('fill', 'white')\n      ellipse.setAttribute('stroke', this.toolkit.color)\n      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(ellipse)\n      this.currentElement = ellipse\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseMove(e) {\n    if (!this.isDrawing || !this.currentElement) return\n\n    const rect = this.svg.getBoundingClientRect()\n    const x = e.clientX - rect.left\n    const y = e.clientY - rect.top\n\n    if (this.toolkit.operation === 'line') {\n      this.currentElement.setAttribute('x2', x.toString())\n      this.currentElement.setAttribute('y2', y.toString())\n    } else if (this.toolkit.operation === 'rect') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n\n      if (width >= 0) {\n        this.currentElement.setAttribute('x', startX.toString())\n        this.currentElement.setAttribute('width', width.toString())\n      } else {\n        this.currentElement.setAttribute('x', x.toString())\n        this.currentElement.setAttribute('width', Math.abs(width).toString())\n      }\n\n      if (height >= 0) {\n        this.currentElement.setAttribute('y', startY.toString())\n        this.currentElement.setAttribute('height', height.toString())\n      } else {\n        this.currentElement.setAttribute('y', y.toString())\n        this.currentElement.setAttribute('height', Math.abs(height).toString())\n      }\n    } else if (this.toolkit.operation === 'circle') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      const radius = Math.abs(width) / 2\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('r', radius.toString())\n    } else if (this.toolkit.operation === 'ellipse') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      const rx = Math.abs(width) / 2\n      const ry = Math.abs(height) / 2\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('rx', rx.toString())\n      this.currentElement.setAttribute('ry', ry.toString())\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseUp(e) {\n    if (!this.isDrawing) return\n\n    this.isDrawing = false\n    this.currentElement = null\n    this.startPoint = null\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "deepseek-chat",
  "max_tokens": 102400,
  "temperature": 0,
  "stream": false
}
```

## Response
```javascript
common/Canvas.js
import { EventEmitter } from './util'

export class Canvas extends EventEmitter {
  /**
   * @param {string} canvasSelector
   * @param {import('./Toolkit').Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    super()

    /** @type {SVGSVGElement} */
    this.svg = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentElement = null

    this.bindEvents()
  }

  bindEvents() {
    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))
    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))
    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))
    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseDown(e) {
    if (this.toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        this.svg.removeChild(target)
      }
      return
    }

    if (this.toolkit.operation === 'fill') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        target.setAttribute('fill', this.toolkit.color)
      }
      return
    }

    if (this.toolkit.operation === 'copy') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        const cloned = target.cloneNode(true)
        const x = parseFloat(cloned.getAttribute('x') || cloned.getAttribute('cx') || '0')
        const y = parseFloat(cloned.getAttribute('y') || cloned.getAttribute('cy') || '0')
        const tagName = cloned.tagName

        if (tagName === 'rect') {
          cloned.setAttribute('x', (x + 20).toString())
          cloned.setAttribute('y', (y + 20).toString())
        } else if (tagName === 'circle') {
          cloned.setAttribute('cx', (x + 20).toString())
          cloned.setAttribute('cy', (y + 20).toString())
        } else if (tagName === 'ellipse') {
          cloned.setAttribute('cx', (x + 20).toString())
          cloned.setAttribute('cy', (y + 20).toString())
        } else if (tagName === 'line') {
          const x1 = parseFloat(cloned.getAttribute('x1') || '0')
          const y1 = parseFloat(cloned.getAttribute('y1') || '0')
          const x2 = parseFloat(cloned.getAttribute('x2') || '0')
          const y2 = parseFloat(cloned.getAttribute('y2') || '0')
          cloned.setAttribute('x1', (x1 + 20).toString())
          cloned.setAttribute('y1', (y1 + 20).toString())
          cloned.setAttribute('x2', (x2 + 20).toString())
          cloned.setAttribute('y2', (y2 + 20).toString())
        } else if (tagName === 'polygon' || tagName === 'polyline') {
          const points = cloned.getAttribute('points')
          if (points) {
            const newPoints = points.split(' ').map(p => {
              const [px, py] = p.split(',').map(Number)
              return `${px + 20},${py + 20}`
            }).join(' ')
            cloned.setAttribute('points', newPoints)
          }
        } else if (tagName === 'path') {
          const d = cloned.getAttribute('d')
          if (d) {
            const newD = d.replace(/([MLCQASZ])\s*([\d.-]+)\s*([\d.-]+)/g, (match, cmd, px, py) => {
              return `${cmd} ${parseFloat(px) + 20} ${parseFloat(py) + 20}`
            })
            cloned.setAttribute('d', newD)
          }
        } else if (tagName === 'text') {
          const tx = parseFloat(cloned.getAttribute('x') || '0')
          const ty = parseFloat(cloned.getAttribute('y') || '0')
          cloned.setAttribute('x', (tx + 20).toString())
          cloned.setAttribute('y', (ty + 20).toString())
        }

        this.svg.appendChild(cloned)
      }
      return
    }

    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return

    this.isDrawing = true
    const rect = this.svg.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    if (this.toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', this.startPoint.x.toString())
      line.setAttribute('y1', this.startPoint.y.toString())
      line.setAttribute('x2', this.startPoint.x.toString())
      line.setAttribute('y2', this.startPoint.y.toString())
      line.setAttribute('stroke', this.toolkit.color)
      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      line.setAttribute('stroke-linecap', 'round')
      this.svg.appendChild(line)
      this.currentElement = line
    } else if (this.toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', this.startPoint.x.toString())
      rectEl.setAttribute('y', this.startPoint.y.toString())
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('fill', 'white')
      rectEl.setAttribute('stroke', this.toolkit.color)
      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(rectEl)
      this.currentElement = rectEl
    } else if (this.toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', this.startPoint.x.toString())
      circle.setAttribute('cy', this.startPoint.y.toString())
      circle.setAttribute('r', '0')
      circle.setAttribute('fill', 'white')
      circle.setAttribute('stroke', this.toolkit.color)
      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(circle)
      this.currentElement = circle
    } else if (this.toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', this.startPoint.x.toString())
      ellipse.setAttribute('cy', this.startPoint.y.toString())
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('fill', 'white')
      ellipse.setAttribute('stroke', this.toolkit.color)
      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(ellipse)
      this.currentElement = ellipse
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseMove(e) {
    if (!this.isDrawing || !this.currentElement) return

    const rect = this.svg.getBoundingClientRect()
    const x = e.clientX - rect.left
    const y = e.clientY - rect.top

    if (this.toolkit.operation === 'line') {
      this.currentElement.setAttribute('x2', x.toString())
      this.currentElement.setAttribute('y2', y.toString())
    } else if (this.toolkit.operation === 'rect') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY

      if (width >= 0) {
        this.currentElement.setAttribute('x', startX.toString())
        this.currentElement.setAttribute('width', width.toString())
      } else {
        this.currentElement.setAttribute('x', x.toString())
        this.currentElement.setAttribute('width', Math.abs(width).toString())
      }

      if (height >= 0) {
        this.currentElement.setAttribute('y', startY.toString())
        this.currentElement.setAttribute('height', height.toString())
      } else {
        this.currentElement.setAttribute('y', y.toString())
        this.currentElement.setAttribute('height', Math.abs(height).toString())
      }
    } else if (this.toolkit.operation === 'circle') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      const radius = Math.abs(width) / 2

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('r', radius.toString())
    } else if (this.toolkit.operation === 'ellipse') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      const rx = Math.abs(width) / 2
      const ry = Math.abs(height) / 2

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('rx', rx.toString())
      this.currentElement.setAttribute('ry', ry.toString())
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseUp(e) {
    if (!this.isDrawing) return

    this.isDrawing = false
    this.currentElement = null
    this.startPoint = null
  }
}
```
# task-8 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { EventEmitter } from './util'\n\nexport class Canvas extends EventEmitter {\n  /**\n   * @param {string} canvasSelector\n   * @param {import('./Toolkit').Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    super()\n\n    /** @type {SVGSVGElement} */\n    this.svg = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentElement = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))\n    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))\n    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))\n    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseDown(e) {\n    if (this.toolkit.operation === 'delete') {\n      const target = e.target\n      if (target && target !== this.svg && target.parentNode === this.svg) {\n        this.svg.removeChild(target)\n      }\n      return\n    }\n\n    if (this.toolkit.operation === 'fill') {\n      const target = e.target\n      if (target && target !== this.svg && target.parentNode === this.svg) {\n        target.setAttribute('fill', this.toolkit.color)\n      }\n      return\n    }\n\n    if (this.toolkit.operation === 'copy') {\n      const target = e.target\n      if (target && target !== this.svg && target.parentNode === this.svg) {\n        const cloned = target.cloneNode(true)\n        const x = parseFloat(cloned.getAttribute('x') || cloned.getAttribute('cx') || '0')\n        const y = parseFloat(cloned.getAttribute('y') || cloned.getAttribute('cy') || '0')\n        const tagName = cloned.tagName\n\n        if (tagName === 'rect') {\n          cloned.setAttribute('x', (x + 20).toString())\n          cloned.setAttribute('y', (y + 20).toString())\n        } else if (tagName === 'circle') {\n          cloned.setAttribute('cx', (x + 20).toString())\n          cloned.setAttribute('cy', (y + 20).toString())\n        } else if (tagName === 'ellipse') {\n          cloned.setAttribute('cx', (x + 20).toString())\n          cloned.setAttribute('cy', (y + 20).toString())\n        } else if (tagName === 'line') {\n          const x1 = parseFloat(cloned.getAttribute('x1') || '0')\n          const y1 = parseFloat(cloned.getAttribute('y1') || '0')\n          const x2 = parseFloat(cloned.getAttribute('x2') || '0')\n          const y2 = parseFloat(cloned.getAttribute('y2') || '0')\n          cloned.setAttribute('x1', (x1 + 20).toString())\n          cloned.setAttribute('y1', (y1 + 20).toString())\n          cloned.setAttribute('x2', (x2 + 20).toString())\n          cloned.setAttribute('y2', (y2 + 20).toString())\n        } else if (tagName === 'polygon' || tagName === 'polyline') {\n          const points = cloned.getAttribute('points')\n          if (points) {\n            const newPoints = points.split(' ').map(p => {\n              const [px, py] = p.split(',').map(Number)\n              return `${px + 20},${py + 20}`\n            }).join(' ')\n            cloned.setAttribute('points', newPoints)\n          }\n        } else if (tagName === 'path') {\n          const d = cloned.getAttribute('d')\n          if (d) {\n            const newD = d.replace(/([MLCQASZ])\\s*([\\d.-]+)\\s*([\\d.-]+)/g, (match, cmd, px, py) => {\n              return `${cmd} ${parseFloat(px) + 20} ${parseFloat(py) + 20}`\n            })\n            cloned.setAttribute('d', newD)\n          }\n        } else if (tagName === 'text') {\n          const tx = parseFloat(cloned.getAttribute('x') || '0')\n          const ty = parseFloat(cloned.getAttribute('y') || '0')\n          cloned.setAttribute('x', (tx + 20).toString())\n          cloned.setAttribute('y', (ty + 20).toString())\n        }\n\n        this.svg.appendChild(cloned)\n      }\n      return\n    }\n\n    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return\n\n    this.isDrawing = true\n    const rect = this.svg.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    if (this.toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', this.startPoint.x.toString())\n      line.setAttribute('y1', this.startPoint.y.toString())\n      line.setAttribute('x2', this.startPoint.x.toString())\n      line.setAttribute('y2', this.startPoint.y.toString())\n      line.setAttribute('stroke', this.toolkit.color)\n      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      line.setAttribute('stroke-linecap', 'round')\n      this.svg.appendChild(line)\n      this.currentElement = line\n    } else if (this.toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', this.startPoint.x.toString())\n      rectEl.setAttribute('y', this.startPoint.y.toString())\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('fill', 'white')\n      rectEl.setAttribute('stroke', this.toolkit.color)\n      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(rectEl)\n      this.currentElement = rectEl\n    } else if (this.toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', this.startPoint.x.toString())\n      circle.setAttribute('cy', this.startPoint.y.toString())\n      circle.setAttribute('r', '0')\n      circle.setAttribute('fill', 'white')\n      circle.setAttribute('stroke', this.toolkit.color)\n      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(circle)\n      this.currentElement = circle\n    } else if (this.toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', this.startPoint.x.toString())\n      ellipse.setAttribute('cy', this.startPoint.y.toString())\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('fill', 'white')\n      ellipse.setAttribute('stroke', this.toolkit.color)\n      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(ellipse)\n      this.currentElement = ellipse\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseMove(e) {\n    if (!this.isDrawing || !this.currentElement) return\n\n    const rect = this.svg.getBoundingClientRect()\n    const x = e.clientX - rect.left\n    const y = e.clientY - rect.top\n\n    if (this.toolkit.operation === 'line') {\n      this.currentElement.setAttribute('x2', x.toString())\n      this.currentElement.setAttribute('y2', y.toString())\n    } else if (this.toolkit.operation === 'rect') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n\n      if (width >= 0) {\n        this.currentElement.setAttribute('x', startX.toString())\n        this.currentElement.setAttribute('width', width.toString())\n      } else {\n        this.currentElement.setAttribute('x', x.toString())\n        this.currentElement.setAttribute('width', Math.abs(width).toString())\n      }\n\n      if (height >= 0) {\n        this.currentElement.setAttribute('y', startY.toString())\n        this.currentElement.setAttribute('height', height.toString())\n      } else {\n        this.currentElement.setAttribute('y', y.toString())\n        this.currentElement.setAttribute('height', Math.abs(height).toString())\n      }\n    } else if (this.toolkit.operation === 'circle') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      const radius = Math.abs(width) / 2\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('r', radius.toString())\n    } else if (this.toolkit.operation === 'ellipse') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      const rx = Math.abs(width) / 2\n      const ry = Math.abs(height) / 2\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('rx', rx.toString())\n      this.currentElement.setAttribute('ry', ry.toString())\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseUp(e) {\n    if (!this.isDrawing) return\n\n    this.isDrawing = false\n    this.currentElement = null\n    this.startPoint = null\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "deepseek-chat",
  "max_tokens": 102400,
  "temperature": 0,
  "stream": false
}
```

## Response
```javascript
common/Canvas.js
import { EventEmitter } from './util'

export class Canvas extends EventEmitter {
  /**
   * @param {string} canvasSelector
   * @param {import('./Toolkit').Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    super()

    /** @type {SVGSVGElement} */
    this.svg = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentElement = null

    this.bindEvents()
  }

  bindEvents() {
    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))
    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))
    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))
    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseDown(e) {
    if (this.toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        this.svg.removeChild(target)
      }
      return
    }

    if (this.toolkit.operation === 'fill') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        target.setAttribute('fill', this.toolkit.color)
      }
      return
    }

    if (this.toolkit.operation === 'copy') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        const cloned = target.cloneNode(true)
        const x = parseFloat(cloned.getAttribute('x') || cloned.getAttribute('cx') || '0')
        const y = parseFloat(cloned.getAttribute('y') || cloned.getAttribute('cy') || '0')
        const tagName = cloned.tagName

        if (tagName === 'rect') {
          cloned.setAttribute('x', (x + 20).toString())
          cloned.setAttribute('y', (y + 20).toString())
        } else if (tagName === 'circle') {
          cloned.setAttribute('cx', (x + 20).toString())
          cloned.setAttribute('cy', (y + 20).toString())
        } else if (tagName === 'ellipse') {
          cloned.setAttribute('cx', (x + 20).toString())
          cloned.setAttribute('cy', (y + 20).toString())
        } else if (tagName === 'line') {
          const x1 = parseFloat(cloned.getAttribute('x1') || '0')
          const y1 = parseFloat(cloned.getAttribute('y1') || '0')
          const x2 = parseFloat(cloned.getAttribute('x2') || '0')
          const y2 = parseFloat(cloned.getAttribute('y2') || '0')
          cloned.setAttribute('x1', (x1 + 20).toString())
          cloned.setAttribute('y1', (y1 + 20).toString())
          cloned.setAttribute('x2', (x2 + 20).toString())
          cloned.setAttribute('y2', (y2 + 20).toString())
        } else if (tagName === 'polygon' || tagName === 'polyline') {
          const points = cloned.getAttribute('points')
          if (points) {
            const newPoints = points.split(' ').map(p => {
              const [px, py] = p.split(',').map(Number)
              return `${px + 20},${py + 20}`
            }).join(' ')
            cloned.setAttribute('points', newPoints)
          }
        } else if (tagName === 'path') {
          const d = cloned.getAttribute('d')
          if (d) {
            const newD = d.replace(/([MLCQASZ])\s*([\d.-]+)\s*([\d.-]+)/g, (match, cmd, px, py) => {
              return `${cmd} ${parseFloat(px) + 20} ${parseFloat(py) + 20}`
            })
            cloned.setAttribute('d', newD)
          }
        } else if (tagName === 'text') {
          const tx = parseFloat(cloned.getAttribute('x') || '0')
          const ty = parseFloat(cloned.getAttribute('y') || '0')
          cloned.setAttribute('x', (tx + 20).toString())
          cloned.setAttribute('y', (ty + 20).toString())
        }

        this.svg.appendChild(cloned)
      }
      return
    }

    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return

    this.isDrawing = true
    const rect = this.svg.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    if (this.toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', this.startPoint.x.toString())
      line.setAttribute('y1', this.startPoint.y.toString())
      line.setAttribute('x2', this.startPoint.x.toString())
      line.setAttribute('y2', this.startPoint.y.toString())
      line.setAttribute('stroke', this.toolkit.color)
      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      line.setAttribute('stroke-linecap', 'round')
      this.svg.appendChild(line)
      this.currentElement = line
    } else if (this.toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', this.startPoint.x.toString())
      rectEl.setAttribute('y', this.startPoint.y.toString())
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('fill', 'white')
      rectEl.setAttribute('stroke', this.toolkit.color)
      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(rectEl)
      this.currentElement = rectEl
    } else if (this.toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', this.startPoint.x.toString())
      circle.setAttribute('cy', this.startPoint.y.toString())
      circle.setAttribute('r', '0')
      circle.setAttribute('fill', 'white')
      circle.setAttribute('stroke', this.toolkit.color)
      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(circle)
      this.currentElement = circle
    } else if (this.toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', this.startPoint.x.toString())
      ellipse.setAttribute('cy', this.startPoint.y.toString())
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('fill', 'white')
      ellipse.setAttribute('stroke', this.toolkit.color)
      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(ellipse)
      this.currentElement = ellipse
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseMove(e) {
    if (!this.isDrawing || !this.currentElement) return

    const rect = this.svg.getBoundingClientRect()
    const x = e.clientX - rect.left
    const y = e.clientY - rect.top

    if (this.toolkit.operation === 'line') {
      const dx = x - this.startPoint.x
      const dy = y - this.startPoint.y
      const length = Math.sqrt(dx * dx + dy * dy)
      const minLength = this.toolkit.lineWidth

      if (length < minLength) {
        const angle = Math.atan2(dy, dx)
        const clampedX = this.startPoint.x + Math.cos(angle) * minLength
        const clampedY = this.startPoint.y + Math.sin(angle) * minLength
        this.currentElement.setAttribute('x2', clampedX.toString())
        this.currentElement.setAttribute('y2', clampedY.toString())
      } else {
        this.currentElement.setAttribute('x2', x.toString())
        this.currentElement.setAttribute('y2', y.toString())
      }
    } else if (this.toolkit.operation === 'rect') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      let width = x - startX
      let height = y - startY
      const minSize = this.toolkit.lineWidth

      if (Math.abs(width) < minSize) {
        width = width >= 0 ? minSize : -minSize
      }
      if (Math.abs(height) < minSize) {
        height = height >= 0 ? minSize : -minSize
      }

      if (width >= 0) {
        this.currentElement.setAttribute('x', startX.toString())
        this.currentElement.setAttribute('width', width.toString())
      } else {
        this.currentElement.setAttribute('x', (startX + width).toString())
        this.currentElement.setAttribute('width', Math.abs(width).toString())
      }

      if (height >= 0) {
        this.currentElement.setAttribute('y', startY.toString())
        this.currentElement.setAttribute('height', height.toString())
      } else {
        this.currentElement.setAttribute('y', (startY + height).toString())
        this.currentElement.setAttribute('height', Math.abs(height).toString())
      }
    } else if (this.toolkit.operation === 'circle') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      let radius = Math.abs(width) / 2
      const minRadius = this.toolkit.lineWidth / 2

      if (radius < minRadius) {
        radius = minRadius
      }

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('r', radius.toString())
    } else if (this.toolkit.operation === 'ellipse') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      let rx = Math.abs(width) / 2
      let ry = Math.abs(height) / 2
      const minRx = this.toolkit.lineWidth / 2
      const minRy = this.toolkit.lineWidth / 2

      if (rx < minRx) {
        rx = minRx
      }
      if (ry < minRy) {
        ry = minRy
      }

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('rx', rx.toString())
      this.currentElement.setAttribute('ry', ry.toString())
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseUp(e) {
    if (!this.isDrawing) return

    this.isDrawing = false
    this.currentElement = null
    this.startPoint = null
  }
}
```
# task-8 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { EventEmitter } from './util'\n\nexport class Canvas extends EventEmitter {\n  /**\n   * @param {string} canvasSelector\n   * @param {import('./Toolkit').Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    super()\n\n    /** @type {SVGSVGElement} */\n    this.svg = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentElement = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))\n    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))\n    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))\n    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseDown(e) {\n    if (this.toolkit.operation === 'delete') {\n      const target = e.target\n      if (target && target !== this.svg && target.parentNode === this.svg) {\n        this.svg.removeChild(target)\n      }\n      return\n    }\n\n    if (this.toolkit.operation === 'fill') {\n      const target = e.target\n      if (target && target !== this.svg && target.parentNode === this.svg) {\n        target.setAttribute('fill', this.toolkit.color)\n      }\n      return\n    }\n\n    if (this.toolkit.operation === 'copy') {\n      const target = e.target\n      if (target && target !== this.svg && target.parentNode === this.svg) {\n        const cloned = target.cloneNode(true)\n        const x = parseFloat(cloned.getAttribute('x') || cloned.getAttribute('cx') || '0')\n        const y = parseFloat(cloned.getAttribute('y') || cloned.getAttribute('cy') || '0')\n        const tagName = cloned.tagName\n\n        if (tagName === 'rect') {\n          cloned.setAttribute('x', (x + 20).toString())\n          cloned.setAttribute('y', (y + 20).toString())\n        } else if (tagName === 'circle') {\n          cloned.setAttribute('cx', (x + 20).toString())\n          cloned.setAttribute('cy', (y + 20).toString())\n        } else if (tagName === 'ellipse') {\n          cloned.setAttribute('cx', (x + 20).toString())\n          cloned.setAttribute('cy', (y + 20).toString())\n        } else if (tagName === 'line') {\n          const x1 = parseFloat(cloned.getAttribute('x1') || '0')\n          const y1 = parseFloat(cloned.getAttribute('y1') || '0')\n          const x2 = parseFloat(cloned.getAttribute('x2') || '0')\n          const y2 = parseFloat(cloned.getAttribute('y2') || '0')\n          cloned.setAttribute('x1', (x1 + 20).toString())\n          cloned.setAttribute('y1', (y1 + 20).toString())\n          cloned.setAttribute('x2', (x2 + 20).toString())\n          cloned.setAttribute('y2', (y2 + 20).toString())\n        } else if (tagName === 'polygon' || tagName === 'polyline') {\n          const points = cloned.getAttribute('points')\n          if (points) {\n            const newPoints = points.split(' ').map(p => {\n              const [px, py] = p.split(',').map(Number)\n              return `${px + 20},${py + 20}`\n            }).join(' ')\n            cloned.setAttribute('points', newPoints)\n          }\n        } else if (tagName === 'path') {\n          const d = cloned.getAttribute('d')\n          if (d) {\n            const newD = d.replace(/([MLCQASZ])\\s*([\\d.-]+)\\s*([\\d.-]+)/g, (match, cmd, px, py) => {\n              return `${cmd} ${parseFloat(px) + 20} ${parseFloat(py) + 20}`\n            })\n            cloned.setAttribute('d', newD)\n          }\n        } else if (tagName === 'text') {\n          const tx = parseFloat(cloned.getAttribute('x') || '0')\n          const ty = parseFloat(cloned.getAttribute('y') || '0')\n          cloned.setAttribute('x', (tx + 20).toString())\n          cloned.setAttribute('y', (ty + 20).toString())\n        }\n\n        this.svg.appendChild(cloned)\n      }\n      return\n    }\n\n    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return\n\n    this.isDrawing = true\n    const rect = this.svg.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    if (this.toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', this.startPoint.x.toString())\n      line.setAttribute('y1', this.startPoint.y.toString())\n      line.setAttribute('x2', this.startPoint.x.toString())\n      line.setAttribute('y2', this.startPoint.y.toString())\n      line.setAttribute('stroke', this.toolkit.color)\n      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      line.setAttribute('stroke-linecap', 'round')\n      this.svg.appendChild(line)\n      this.currentElement = line\n    } else if (this.toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', this.startPoint.x.toString())\n      rectEl.setAttribute('y', this.startPoint.y.toString())\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('fill', 'white')\n      rectEl.setAttribute('stroke', this.toolkit.color)\n      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(rectEl)\n      this.currentElement = rectEl\n    } else if (this.toolkit.operation === 'circle') {\n      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circle.setAttribute('cx', this.startPoint.x.toString())\n      circle.setAttribute('cy', this.startPoint.y.toString())\n      circle.setAttribute('r', '0')\n      circle.setAttribute('fill', 'white')\n      circle.setAttribute('stroke', this.toolkit.color)\n      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(circle)\n      this.currentElement = circle\n    } else if (this.toolkit.operation === 'ellipse') {\n      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipse.setAttribute('cx', this.startPoint.x.toString())\n      ellipse.setAttribute('cy', this.startPoint.y.toString())\n      ellipse.setAttribute('rx', '0')\n      ellipse.setAttribute('ry', '0')\n      ellipse.setAttribute('fill', 'white')\n      ellipse.setAttribute('stroke', this.toolkit.color)\n      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())\n      this.svg.appendChild(ellipse)\n      this.currentElement = ellipse\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseMove(e) {\n    if (!this.isDrawing || !this.currentElement) return\n\n    const rect = this.svg.getBoundingClientRect()\n    const x = e.clientX - rect.left\n    const y = e.clientY - rect.top\n\n    if (this.toolkit.operation === 'line') {\n      const dx = x - this.startPoint.x\n      const dy = y - this.startPoint.y\n      const length = Math.sqrt(dx * dx + dy * dy)\n      const minLength = this.toolkit.lineWidth\n\n      if (length < minLength) {\n        const angle = Math.atan2(dy, dx)\n        const clampedX = this.startPoint.x + Math.cos(angle) * minLength\n        const clampedY = this.startPoint.y + Math.sin(angle) * minLength\n        this.currentElement.setAttribute('x2', clampedX.toString())\n        this.currentElement.setAttribute('y2', clampedY.toString())\n      } else {\n        this.currentElement.setAttribute('x2', x.toString())\n        this.currentElement.setAttribute('y2', y.toString())\n      }\n    } else if (this.toolkit.operation === 'rect') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      let width = x - startX\n      let height = y - startY\n      const minSize = this.toolkit.lineWidth\n\n      if (Math.abs(width) < minSize) {\n        width = width >= 0 ? minSize : -minSize\n      }\n      if (Math.abs(height) < minSize) {\n        height = height >= 0 ? minSize : -minSize\n      }\n\n      if (width >= 0) {\n        this.currentElement.setAttribute('x', startX.toString())\n        this.currentElement.setAttribute('width', width.toString())\n      } else {\n        this.currentElement.setAttribute('x', (startX + width).toString())\n        this.currentElement.setAttribute('width', Math.abs(width).toString())\n      }\n\n      if (height >= 0) {\n        this.currentElement.setAttribute('y', startY.toString())\n        this.currentElement.setAttribute('height', height.toString())\n      } else {\n        this.currentElement.setAttribute('y', (startY + height).toString())\n        this.currentElement.setAttribute('height', Math.abs(height).toString())\n      }\n    } else if (this.toolkit.operation === 'circle') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      let radius = Math.abs(width) / 2\n      const minRadius = this.toolkit.lineWidth / 2\n\n      if (radius < minRadius) {\n        radius = minRadius\n      }\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('r', radius.toString())\n    } else if (this.toolkit.operation === 'ellipse') {\n      const startX = this.startPoint.x\n      const startY = this.startPoint.y\n      const width = x - startX\n      const height = y - startY\n      const centerX = startX + width / 2\n      const centerY = startY + height / 2\n      let rx = Math.abs(width) / 2\n      let ry = Math.abs(height) / 2\n      const minRx = this.toolkit.lineWidth / 2\n      const minRy = this.toolkit.lineWidth / 2\n\n      if (rx < minRx) {\n        rx = minRx\n      }\n      if (ry < minRy) {\n        ry = minRy\n      }\n\n      this.currentElement.setAttribute('cx', centerX.toString())\n      this.currentElement.setAttribute('cy', centerY.toString())\n      this.currentElement.setAttribute('rx', rx.toString())\n      this.currentElement.setAttribute('ry', ry.toString())\n    }\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  onMouseUp(e) {\n    if (!this.isDrawing) return\n\n    this.isDrawing = false\n    this.currentElement = null\n    this.startPoint = null\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.js,common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 42 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:22:1 › create minimal line ───────────────────────────────────\n    Error: expect(received).toBeCloseTo(expected)\n    Expected: 9\n    Received: 0\n    Expected precision:    2\n    Expected difference: < 0.005\n    Received difference:   9\n      35 |\n      36 |   const offset = await getOffsetByLocator(shape)\n    > 37 |   await expect(Math.sqrt(offset.width ** 2 + offset.height ** 2)).toBeCloseTo(9)\n         |                                                                   ^\n      38 | })\n      39 |\n      40 | test('create minimal line 2', async ({ page }) => {\n        at ./task-8.spec.js:37:67\n    Error Context: test-results/task-8-create-minimal-line-chromium/error-context.md\n  2) [chromium] › test/task-8.spec.js:80:1 › create minimal rect ───────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"9\"\n    Received: \"0\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"50\" y=\"50\" width=\"0\" height=\"0\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></rect>\n          - unexpected value \"0\"\n      91 |   await expect(shape).toHaveAttribute('x', '50')\n      92 |   await expect(shape).toHaveAttribute('y', '50')\n    > 93 |   await expect(shape).toHaveAttribute('width', '9')\n         |                       ^\n      94 |   await expect(shape).toHaveAttribute('height', '9')\n      95 | })\n      96 |\n        at ./task-8.spec.js:93:23\n    Error Context: test-results/task-8-create-minimal-rect-chromium/error-context.md\n  3) [chromium] › test/task-8.spec.js:132:1 › create minimal rect 4 ────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"49\"\n    Received: \"41\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"41\" y=\"41\" width=\"9\" height=\"9\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></rect>\n          - unexpected value \"41\"\n      141 |\n      142 |   await expect(shape).toBeAttached()\n    > 143 |   await expect(shape).toHaveAttribute('x', '49')\n          |                       ^\n      144 |   await expect(shape).toHaveAttribute('y', '49')\n      145 |   await expect(shape).toHaveAttribute('width', '9')\n      146 |   await expect(shape).toHaveAttribute('height', '9')\n        at ./task-8.spec.js:143:23\n    Error Context: test-results/task-8-create-minimal-rect-4-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-8.spec.js:22:1 › create minimal line ────────────────────────────────────\n    [chromium] › test/task-8.spec.js:80:1 › create minimal rect ────────────────────────────────────\n    [chromium] › test/task-8.spec.js:132:1 › create minimal rect 4 ─────────────────────────────────\n  39 passed (7.6s)"
    }
  ],
  "model": "deepseek-chat",
  "max_tokens": 102400,
  "temperature": 0,
  "stream": false
}
```

## Response
```javascript
common/Canvas.js
import { EventEmitter } from './util'

export class Canvas extends EventEmitter {
  /**
   * @param {string} canvasSelector
   * @param {import('./Toolkit').Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    super()

    /** @type {SVGSVGElement} */
    this.svg = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentElement = null

    this.bindEvents()
  }

  bindEvents() {
    this.svg.addEventListener('mousedown', (e) => this.onMouseDown(e))
    this.svg.addEventListener('mousemove', (e) => this.onMouseMove(e))
    this.svg.addEventListener('mouseup', (e) => this.onMouseUp(e))
    this.svg.addEventListener('mouseleave', (e) => this.onMouseUp(e))
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseDown(e) {
    if (this.toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        this.svg.removeChild(target)
      }
      return
    }

    if (this.toolkit.operation === 'fill') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        target.setAttribute('fill', this.toolkit.color)
      }
      return
    }

    if (this.toolkit.operation === 'copy') {
      const target = e.target
      if (target && target !== this.svg && target.parentNode === this.svg) {
        const cloned = target.cloneNode(true)
        const x = parseFloat(cloned.getAttribute('x') || cloned.getAttribute('cx') || '0')
        const y = parseFloat(cloned.getAttribute('y') || cloned.getAttribute('cy') || '0')
        const tagName = cloned.tagName

        if (tagName === 'rect') {
          cloned.setAttribute('x', (x + 20).toString())
          cloned.setAttribute('y', (y + 20).toString())
        } else if (tagName === 'circle') {
          cloned.setAttribute('cx', (x + 20).toString())
          cloned.setAttribute('cy', (y + 20).toString())
        } else if (tagName === 'ellipse') {
          cloned.setAttribute('cx', (x + 20).toString())
          cloned.setAttribute('cy', (y + 20).toString())
        } else if (tagName === 'line') {
          const x1 = parseFloat(cloned.getAttribute('x1') || '0')
          const y1 = parseFloat(cloned.getAttribute('y1') || '0')
          const x2 = parseFloat(cloned.getAttribute('x2') || '0')
          const y2 = parseFloat(cloned.getAttribute('y2') || '0')
          cloned.setAttribute('x1', (x1 + 20).toString())
          cloned.setAttribute('y1', (y1 + 20).toString())
          cloned.setAttribute('x2', (x2 + 20).toString())
          cloned.setAttribute('y2', (y2 + 20).toString())
        } else if (tagName === 'polygon' || tagName === 'polyline') {
          const points = cloned.getAttribute('points')
          if (points) {
            const newPoints = points.split(' ').map(p => {
              const [px, py] = p.split(',').map(Number)
              return `${px + 20},${py + 20}`
            }).join(' ')
            cloned.setAttribute('points', newPoints)
          }
        } else if (tagName === 'path') {
          const d = cloned.getAttribute('d')
          if (d) {
            const newD = d.replace(/([MLCQASZ])\s*([\d.-]+)\s*([\d.-]+)/g, (match, cmd, px, py) => {
              return `${cmd} ${parseFloat(px) + 20} ${parseFloat(py) + 20}`
            })
            cloned.setAttribute('d', newD)
          }
        } else if (tagName === 'text') {
          const tx = parseFloat(cloned.getAttribute('x') || '0')
          const ty = parseFloat(cloned.getAttribute('y') || '0')
          cloned.setAttribute('x', (tx + 20).toString())
          cloned.setAttribute('y', (ty + 20).toString())
        }

        this.svg.appendChild(cloned)
      }
      return
    }

    if (this.toolkit.operation !== 'line' && this.toolkit.operation !== 'rect' && this.toolkit.operation !== 'circle' && this.toolkit.operation !== 'ellipse') return

    this.isDrawing = true
    const rect = this.svg.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    if (this.toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', this.startPoint.x.toString())
      line.setAttribute('y1', this.startPoint.y.toString())
      line.setAttribute('x2', this.startPoint.x.toString())
      line.setAttribute('y2', this.startPoint.y.toString())
      line.setAttribute('stroke', this.toolkit.color)
      line.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      line.setAttribute('stroke-linecap', 'round')
      this.svg.appendChild(line)
      this.currentElement = line
    } else if (this.toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', this.startPoint.x.toString())
      rectEl.setAttribute('y', this.startPoint.y.toString())
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('fill', 'white')
      rectEl.setAttribute('stroke', this.toolkit.color)
      rectEl.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(rectEl)
      this.currentElement = rectEl
    } else if (this.toolkit.operation === 'circle') {
      const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circle.setAttribute('cx', this.startPoint.x.toString())
      circle.setAttribute('cy', this.startPoint.y.toString())
      circle.setAttribute('r', '0')
      circle.setAttribute('fill', 'white')
      circle.setAttribute('stroke', this.toolkit.color)
      circle.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(circle)
      this.currentElement = circle
    } else if (this.toolkit.operation === 'ellipse') {
      const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipse.setAttribute('cx', this.startPoint.x.toString())
      ellipse.setAttribute('cy', this.startPoint.y.toString())
      ellipse.setAttribute('rx', '0')
      ellipse.setAttribute('ry', '0')
      ellipse.setAttribute('fill', 'white')
      ellipse.setAttribute('stroke', this.toolkit.color)
      ellipse.setAttribute('stroke-width', this.toolkit.lineWidth.toString())
      this.svg.appendChild(ellipse)
      this.currentElement = ellipse
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseMove(e) {
    if (!this.isDrawing || !this.currentElement) return

    const rect = this.svg.getBoundingClientRect()
    const x = e.clientX - rect.left
    const y = e.clientY - rect.top

    if (this.toolkit.operation === 'line') {
      const dx = x - this.startPoint.x
      const dy = y - this.startPoint.y
      const length = Math.sqrt(dx * dx + dy * dy)
      const minLength = this.toolkit.lineWidth

      if (length < minLength) {
        const angle = Math.atan2(dy, dx)
        const clampedX = this.startPoint.x + Math.cos(angle) * minLength
        const clampedY = this.startPoint.y + Math.sin(angle) * minLength
        this.currentElement.setAttribute('x2', clampedX.toString())
        this.currentElement.setAttribute('y2', clampedY.toString())
      } else {
        this.currentElement.setAttribute('x2', x.toString())
        this.currentElement.setAttribute('y2', y.toString())
      }
    } else if (this.toolkit.operation === 'rect') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      let width = x - startX
      let height = y - startY
      const minSize = this.toolkit.lineWidth

      if (Math.abs(width) < minSize) {
        width = width >= 0 ? minSize : -minSize
      }
      if (Math.abs(height) < minSize) {
        height = height >= 0 ? minSize : -minSize
      }

      if (width >= 0) {
        this.currentElement.setAttribute('x', startX.toString())
        this.currentElement.setAttribute('width', width.toString())
      } else {
        this.currentElement.setAttribute('x', (startX + width).toString())
        this.currentElement.setAttribute('width', Math.abs(width).toString())
      }

      if (height >= 0) {
        this.currentElement.setAttribute('y', startY.toString())
        this.currentElement.setAttribute('height', height.toString())
      } else {
        this.currentElement.setAttribute('y', (startY + height).toString())
        this.currentElement.setAttribute('height', Math.abs(height).toString())
      }
    } else if (this.toolkit.operation === 'circle') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      let radius = Math.abs(width) / 2
      const minRadius = this.toolkit.lineWidth / 2

      if (radius < minRadius) {
        radius = minRadius
      }

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('r', radius.toString())
    } else if (this.toolkit.operation === 'ellipse') {
      const startX = this.startPoint.x
      const startY = this.startPoint.y
      const width = x - startX
      const height = y - startY
      const centerX = startX + width / 2
      const centerY = startY + height / 2
      let rx = Math.abs(width) / 2
      let ry = Math.abs(height) / 2
      const minRx = this.toolkit.lineWidth / 2
      const minRy = this.toolkit.lineWidth / 2

      if (rx < minRx) {
        rx = minRx
      }
      if (ry < minRy) {
        ry = minRy
      }

      this.currentElement.setAttribute('cx', centerX.toString())
      this.currentElement.setAttribute('cy', centerY.toString())
      this.currentElement.setAttribute('rx', rx.toString())
      this.currentElement.setAttribute('ry', ry.toString())
    }
  }

  /**
   * @param {MouseEvent} e
   */
  onMouseUp(e) {
    if (!this.isDrawing) return

    this.isDrawing = false
    this.currentElement = null
    this.startPoint = null
  }
}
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

```javascript
index.js
import { Toolkit } from './common/Toolkit'
import { Canvas } from './common/Canvas'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = new Canvas('.canvas', toolkit)
})
```

```scss
index.scss
@use './common/config';
@use './common/Toolkit';
@use './common/Canvas';
```
