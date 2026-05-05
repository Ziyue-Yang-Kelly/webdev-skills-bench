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

  const svg = document.querySelector('.canvas')
  let isDrawing = false
  let currentLine = null
  let startX = 0
  let startY = 0

  const getSVGPoint = (event) => {
    const rect = svg.getBoundingClientRect()
    const x = event.clientX - rect.left
    const y = event.clientY - rect.top
    return { x, y }
  }

  svg.addEventListener('mousedown', (event) => {
    if (toolkit.operation !== 'line') return

    isDrawing = true
    const point = getSVGPoint(event)
    startX = point.x
    startY = point.y

    currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    currentLine.setAttribute('x1', startX)
    currentLine.setAttribute('y1', startY)
    currentLine.setAttribute('x2', startX)
    currentLine.setAttribute('y2', startY)
    currentLine.setAttribute('stroke-width', toolkit.lineWidth)
    currentLine.setAttribute('stroke', toolkit.color)
    currentLine.setAttribute('fill', 'none')

    svg.appendChild(currentLine)
  })

  svg.addEventListener('mousemove', (event) => {
    if (!isDrawing || toolkit.operation !== 'line' || !currentLine) return

    const point = getSVGPoint(event)
    currentLine.setAttribute('x2', point.x)
    currentLine.setAttribute('y2', point.y)
  })

  const finishDrawing = (event) => {
    if (!isDrawing || toolkit.operation !== 'line') return
    isDrawing = false

    if (!currentLine) return

    const point = getSVGPoint(event)
    currentLine.setAttribute('x2', point.x)
    currentLine.setAttribute('y2', point.y)

    const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
    const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
    const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
    const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

    if (x1 === x2 && y1 === y2) {
      svg.removeChild(currentLine)
    }

    currentLine = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)
})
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
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let startX = 0\n  let startY = 0\n\n  const getSVGPoint = (event) => {\n    const rect = svg.getBoundingClientRect()\n    const x = event.clientX - rect.left\n    const y = event.clientY - rect.top\n    return { x, y }\n  }\n\n  svg.addEventListener('mousedown', (event) => {\n    if (toolkit.operation !== 'line') return\n\n    isDrawing = true\n    const point = getSVGPoint(event)\n    startX = point.x\n    startY = point.y\n\n    currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    currentLine.setAttribute('x1', startX)\n    currentLine.setAttribute('y1', startY)\n    currentLine.setAttribute('x2', startX)\n    currentLine.setAttribute('y2', startY)\n    currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n    currentLine.setAttribute('stroke', toolkit.color)\n    currentLine.setAttribute('fill', 'none')\n\n    svg.appendChild(currentLine)\n  })\n\n  svg.addEventListener('mousemove', (event) => {\n    if (!isDrawing || toolkit.operation !== 'line' || !currentLine) return\n\n    const point = getSVGPoint(event)\n    currentLine.setAttribute('x2', point.x)\n    currentLine.setAttribute('y2', point.y)\n  })\n\n  const finishDrawing = (event) => {\n    if (!isDrawing || toolkit.operation !== 'line') return\n    isDrawing = false\n\n    if (!currentLine) return\n\n    const point = getSVGPoint(event)\n    currentLine.setAttribute('x2', point.x)\n    currentLine.setAttribute('y2', point.y)\n\n    const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n    const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n    const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n    const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n    if (x1 === x2 && y1 === y2) {\n      svg.removeChild(currentLine)\n    }\n\n    currentLine = null\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const svg = document.querySelector('.canvas')
  let isDrawing = false
  let currentLine = null
  let currentRect = null
  let startX = 0
  let startY = 0

  const getSVGPoint = (event) => {
    const rect = svg.getBoundingClientRect()
    const x = event.clientX - rect.left
    const y = event.clientY - rect.top
    return { x, y }
  }

  svg.addEventListener('mousedown', (event) => {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect') return

    isDrawing = true
    const point = getSVGPoint(event)
    startX = point.x
    startY = point.y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('fill', 'none')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
    }
  })

  svg.addEventListener('mousemove', (event) => {
    if (!isDrawing) return

    const point = getSVGPoint(event)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)
    } else if (toolkit.operation === 'rect' && currentRect) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)
    }
  })

  const finishDrawing = (event) => {
    if (!isDrawing) return
    isDrawing = false

    if (toolkit.operation === 'line' && currentLine) {
      const point = getSVGPoint(event)
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (x1 === x2 && y1 === y2) {
        svg.removeChild(currentLine)
      }

      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      if (width === 0 && height === 0) {
        svg.removeChild(currentRect)
      }

      currentRect = null
    }
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)
})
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
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let startX = 0\n  let startY = 0\n\n  const getSVGPoint = (event) => {\n    const rect = svg.getBoundingClientRect()\n    const x = event.clientX - rect.left\n    const y = event.clientY - rect.top\n    return { x, y }\n  }\n\n  svg.addEventListener('mousedown', (event) => {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect') return\n\n    isDrawing = true\n    const point = getSVGPoint(event)\n    startX = point.x\n    startY = point.y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('fill', 'none')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n    }\n  })\n\n  svg.addEventListener('mousemove', (event) => {\n    if (!isDrawing) return\n\n    const point = getSVGPoint(event)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n    }\n  })\n\n  const finishDrawing = (event) => {\n    if (!isDrawing) return\n    isDrawing = false\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const point = getSVGPoint(event)\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n\n      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      if (x1 === x2 && y1 === y2) {\n        svg.removeChild(currentLine)\n      }\n\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentRect)\n      }\n\n      currentRect = null\n    }\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label circle, use mouse in canvas to draw a svg circle (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The circle's center is the rect center, radius is the half rect width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const svg = document.querySelector('.canvas')
  let isDrawing = false
  let currentLine = null
  let currentRect = null
  let currentCircle = null
  let startX = 0
  let startY = 0

  const getSVGPoint = (event) => {
    const rect = svg.getBoundingClientRect()
    const x = event.clientX - rect.left
    const y = event.clientY - rect.top
    return { x, y }
  }

  svg.addEventListener('mousedown', (event) => {
    if (!['line', 'rect', 'circle'].includes(toolkit.operation || '')) return

    isDrawing = true
    const point = getSVGPoint(event)
    startX = point.x
    startY = point.y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('fill', 'none')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    }
  })

  svg.addEventListener('mousemove', (event) => {
    if (!isDrawing) return

    const point = getSVGPoint(event)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    }
  })

  const finishDrawing = (event) => {
    if (!isDrawing) return
    isDrawing = false

    if (toolkit.operation === 'line' && currentLine) {
      const point = getSVGPoint(event)
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (x1 === x2 && y1 === y2) {
        svg.removeChild(currentLine)
      }

      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      if (width === 0 && height === 0) {
        svg.removeChild(currentRect)
      }

      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      if (width === 0 && height === 0) {
        svg.removeChild(currentCircle)
        svg.removeChild(currentRect)
      }

      currentCircle = null
      currentRect = null
    }
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)
})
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
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let startX = 0\n  let startY = 0\n\n  const getSVGPoint = (event) => {\n    const rect = svg.getBoundingClientRect()\n    const x = event.clientX - rect.left\n    const y = event.clientY - rect.top\n    return { x, y }\n  }\n\n  svg.addEventListener('mousedown', (event) => {\n    if (!['line', 'rect', 'circle'].includes(toolkit.operation || '')) return\n\n    isDrawing = true\n    const point = getSVGPoint(event)\n    startX = point.x\n    startY = point.y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('fill', 'none')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    }\n  })\n\n  svg.addEventListener('mousemove', (event) => {\n    if (!isDrawing) return\n\n    const point = getSVGPoint(event)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    }\n  })\n\n  const finishDrawing = (event) => {\n    if (!isDrawing) return\n    isDrawing = false\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const point = getSVGPoint(event)\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n\n      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      if (x1 === x2 && y1 === y2) {\n        svg.removeChild(currentLine)\n      }\n\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentRect)\n      }\n\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentCircle)\n        svg.removeChild(currentRect)\n      }\n\n      currentCircle = null\n      currentRect = null\n    }\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const svg = document.querySelector('.canvas')
  let isDrawing = false
  let currentLine = null
  let currentRect = null
  let currentCircle = null
  let currentEllipse = null
  let startX = 0
  let startY = 0

  const getSVGPoint = (event) => {
    const rect = svg.getBoundingClientRect()
    const x = event.clientX - rect.left
    const y = event.clientY - rect.top
    return { x, y }
  }

  svg.addEventListener('mousedown', (event) => {
    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return

    isDrawing = true
    const point = getSVGPoint(event)
    startX = point.x
    startY = point.y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('fill', 'none')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (event) => {
    if (!isDrawing) return

    const point = getSVGPoint(event)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const finishDrawing = (event) => {
    if (!isDrawing) return
    isDrawing = false

    if (toolkit.operation === 'line' && currentLine) {
      const point = getSVGPoint(event)
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (x1 === x2 && y1 === y2) {
        svg.removeChild(currentLine)
      }

      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      if (width === 0 && height === 0) {
        svg.removeChild(currentRect)
      }

      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      if (width === 0 && height === 0) {
        svg.removeChild(currentCircle)
        svg.removeChild(currentRect)
      }

      currentCircle = null
      currentRect = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      if (width === 0 && height === 0) {
        svg.removeChild(currentEllipse)
        svg.removeChild(currentRect)
      }

      currentEllipse = null
      currentRect = null
    }
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)
})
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
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getSVGPoint = (event) => {\n    const rect = svg.getBoundingClientRect()\n    const x = event.clientX - rect.left\n    const y = event.clientY - rect.top\n    return { x, y }\n  }\n\n  svg.addEventListener('mousedown', (event) => {\n    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return\n\n    isDrawing = true\n    const point = getSVGPoint(event)\n    startX = point.x\n    startY = point.y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('fill', 'none')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (event) => {\n    if (!isDrawing) return\n\n    const point = getSVGPoint(event)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const finishDrawing = (event) => {\n    if (!isDrawing) return\n    isDrawing = false\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const point = getSVGPoint(event)\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n\n      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      if (x1 === x2 && y1 === y2) {\n        svg.removeChild(currentLine)\n      }\n\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentRect)\n      }\n\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentCircle)\n        svg.removeChild(currentRect)\n      }\n\n      currentCircle = null\n      currentRect = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentEllipse)\n        svg.removeChild(currentRect)\n      }\n\n      currentEllipse = null\n      currentRect = null\n    }\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const svg = document.querySelector('.canvas')
  let isDrawing = false
  let currentLine = null
  let currentRect = null
  let currentCircle = null
  let currentEllipse = null
  let startX = 0
  let startY = 0

  const getSVGPoint = (event) => {
    const rect = svg.getBoundingClientRect()
    const x = event.clientX - rect.left
    const y = event.clientY - rect.top
    return { x, y }
  }

  svg.addEventListener('mousedown', (event) => {
    if (toolkit.operation === 'delete') return

    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return

    isDrawing = true
    const point = getSVGPoint(event)
    startX = point.x
    startY = point.y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('fill', 'none')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (event) => {
    if (!isDrawing) return

    const point = getSVGPoint(event)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const finishDrawing = (event) => {
    if (!isDrawing) return
    isDrawing = false

    if (toolkit.operation === 'line' && currentLine) {
      const point = getSVGPoint(event)
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (x1 === x2 && y1 === y2) {
        svg.removeChild(currentLine)
      }

      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      if (width === 0 && height === 0) {
        svg.removeChild(currentRect)
      }

      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      if (width === 0 && height === 0) {
        svg.removeChild(currentCircle)
        svg.removeChild(currentRect)
      }

      currentCircle = null
      currentRect = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      if (width === 0 && height === 0) {
        svg.removeChild(currentEllipse)
        svg.removeChild(currentRect)
      }

      currentEllipse = null
      currentRect = null
    }
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (event) => {
    if (toolkit.operation !== 'delete') return
    if (event.target === svg) return
    svg.removeChild(event.target)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getSVGPoint = (event) => {\n    const rect = svg.getBoundingClientRect()\n    const x = event.clientX - rect.left\n    const y = event.clientY - rect.top\n    return { x, y }\n  }\n\n  svg.addEventListener('mousedown', (event) => {\n    if (toolkit.operation === 'delete') return\n\n    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return\n\n    isDrawing = true\n    const point = getSVGPoint(event)\n    startX = point.x\n    startY = point.y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('fill', 'none')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (event) => {\n    if (!isDrawing) return\n\n    const point = getSVGPoint(event)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const finishDrawing = (event) => {\n    if (!isDrawing) return\n    isDrawing = false\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const point = getSVGPoint(event)\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n\n      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      if (x1 === x2 && y1 === y2) {\n        svg.removeChild(currentLine)\n      }\n\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentRect)\n      }\n\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentCircle)\n        svg.removeChild(currentRect)\n      }\n\n      currentCircle = null\n      currentRect = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentEllipse)\n        svg.removeChild(currentRect)\n      }\n\n      currentEllipse = null\n      currentRect = null\n    }\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n\n  svg.addEventListener('click', (event) => {\n    if (toolkit.operation !== 'delete') return\n    if (event.target === svg) return\n    svg.removeChild(event.target)\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const svg = document.querySelector('.canvas')
  let isDrawing = false
  let currentLine = null
  let currentRect = null
  let currentCircle = null
  let currentEllipse = null
  let startX = 0
  let startY = 0

  const getSVGPoint = (event) => {
    const rect = svg.getBoundingClientRect()
    const x = event.clientX - rect.left
    const y = event.clientY - rect.top
    return { x, y }
  }

  svg.addEventListener('mousedown', (event) => {
    if (toolkit.operation === 'delete') return

    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return

    isDrawing = true
    const point = getSVGPoint(event)
    startX = point.x
    startY = point.y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('fill', 'none')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (event) => {
    if (!isDrawing) return

    const point = getSVGPoint(event)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const finishDrawing = (event) => {
    if (!isDrawing) return
    isDrawing = false

    if (toolkit.operation === 'line' && currentLine) {
      const point = getSVGPoint(event)
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (x1 === x2 && y1 === y2) {
        svg.removeChild(currentLine)
      }

      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      if (width === 0 && height === 0) {
        svg.removeChild(currentRect)
      }

      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      if (width === 0 && height === 0) {
        svg.removeChild(currentCircle)
        svg.removeChild(currentRect)
      }

      currentCircle = null
      currentRect = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      if (width === 0 && height === 0) {
        svg.removeChild(currentEllipse)
        svg.removeChild(currentRect)
      }

      currentEllipse = null
      currentRect = null
    }
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (event) => {
    if (toolkit.operation === 'delete') {
      if (event.target === svg) return
      svg.removeChild(event.target)
      return
    }

    if (toolkit.operation === 'fill') {
      if (event.target === svg) return
      const target = event.target
      if (target instanceof SVGElement) {
        if (target.tagName === 'line') {
          target.setAttribute('stroke', toolkit.color)
        } else {
          target.setAttribute('fill', toolkit.color)
        }
      }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getSVGPoint = (event) => {\n    const rect = svg.getBoundingClientRect()\n    const x = event.clientX - rect.left\n    const y = event.clientY - rect.top\n    return { x, y }\n  }\n\n  svg.addEventListener('mousedown', (event) => {\n    if (toolkit.operation === 'delete') return\n\n    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return\n\n    isDrawing = true\n    const point = getSVGPoint(event)\n    startX = point.x\n    startY = point.y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('fill', 'none')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (event) => {\n    if (!isDrawing) return\n\n    const point = getSVGPoint(event)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const finishDrawing = (event) => {\n    if (!isDrawing) return\n    isDrawing = false\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const point = getSVGPoint(event)\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n\n      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      if (x1 === x2 && y1 === y2) {\n        svg.removeChild(currentLine)\n      }\n\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentRect)\n      }\n\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentCircle)\n        svg.removeChild(currentRect)\n      }\n\n      currentCircle = null\n      currentRect = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentEllipse)\n        svg.removeChild(currentRect)\n      }\n\n      currentEllipse = null\n      currentRect = null\n    }\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n\n  svg.addEventListener('click', (event) => {\n    if (toolkit.operation === 'delete') {\n      if (event.target === svg) return\n      svg.removeChild(event.target)\n      return\n    }\n\n    if (toolkit.operation === 'fill') {\n      if (event.target === svg) return\n      const target = event.target\n      if (target instanceof SVGElement) {\n        if (target.tagName === 'line') {\n          target.setAttribute('stroke', toolkit.color)\n        } else {\n          target.setAttribute('fill', toolkit.color)\n        }\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 32 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:22:1 › fill rect ─────────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"50\" y=\"50\" width=\"50\" height=\"50\" fill=\"#ffffff\" stroke-width=\"9\" stroke=\"#000000\"></rect>\n          - unexpected value \"#ffffff\"\n      32 |\n      33 |   // Fill\n    > 34 |   await expect(rect).toHaveAttribute('fill', 'white')\n         |                      ^\n      35 |   await page.locator('.fill').click()\n      36 |   await rect.click()\n      37 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:34:22\n    Error Context: test-results/task-6-fill-rect-chromium/error-context.md\n  2) [chromium] › test/task-6.spec.js:41:1 › fill ellipse ──────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse cx=\"75\" cy=\"75\" rx=\"25\" ry=\"25\" fill=\"#ffffff\" stroke-width=\"9\" stroke=\"#000000\"></ellipse>\n          - unexpected value \"#ffffff\"\n      51 |\n      52 |   // Fill\n    > 53 |   await expect(ellipse).toHaveAttribute('fill', 'white')\n         |                         ^\n      54 |   await page.locator('.fill').click()\n      55 |   await ellipse.click()\n      56 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:53:25\n    Error Context: test-results/task-6-fill-ellipse-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-6.spec.js:22:1 › fill rect ──────────────────────────────────────────────\n    [chromium] › test/task-6.spec.js:41:1 › fill ellipse ───────────────────────────────────────────\n  30 passed (7.3s)"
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

  const svg = document.querySelector('.canvas')
  let isDrawing = false
  let currentLine = null
  let currentRect = null
  let currentCircle = null
  let currentEllipse = null
  let startX = 0
  let startY = 0

  const getSVGPoint = (event) => {
    const rect = svg.getBoundingClientRect()
    const x = event.clientX - rect.left
    const y = event.clientY - rect.top
    return { x, y }
  }

  svg.addEventListener('mousedown', (event) => {
    if (toolkit.operation === 'delete' || toolkit.operation === 'fill') return

    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return

    isDrawing = true
    const point = getSVGPoint(event)
    startX = point.x
    startY = point.y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('fill', 'none')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (event) => {
    if (!isDrawing) return

    const point = getSVGPoint(event)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const finishDrawing = (event) => {
    if (!isDrawing) return
    isDrawing = false

    if (toolkit.operation === 'line' && currentLine) {
      const point = getSVGPoint(event)
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (x1 === x2 && y1 === y2) {
        svg.removeChild(currentLine)
      }

      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      if (width === 0 && height === 0) {
        svg.removeChild(currentRect)
      }

      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      if (width === 0 && height === 0) {
        svg.removeChild(currentCircle)
        svg.removeChild(currentRect)
      }

      currentCircle = null
      currentRect = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      if (width === 0 && height === 0) {
        svg.removeChild(currentEllipse)
        svg.removeChild(currentRect)
      }

      currentEllipse = null
      currentRect = null
    }
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (event) => {
    if (toolkit.operation === 'delete') {
      if (event.target === svg) return
      svg.removeChild(event.target)
      return
    }

    if (toolkit.operation === 'fill') {
      if (event.target === svg) return
      const target = event.target
      if (target instanceof SVGElement) {
        if (target.tagName === 'line') {
          target.setAttribute('stroke', toolkit.color)
        } else {
          target.setAttribute('fill', toolkit.color)
        }
      }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getSVGPoint = (event) => {\n    const rect = svg.getBoundingClientRect()\n    const x = event.clientX - rect.left\n    const y = event.clientY - rect.top\n    return { x, y }\n  }\n\n  svg.addEventListener('mousedown', (event) => {\n    if (toolkit.operation === 'delete' || toolkit.operation === 'fill') return\n\n    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return\n\n    isDrawing = true\n    const point = getSVGPoint(event)\n    startX = point.x\n    startY = point.y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('fill', 'none')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (event) => {\n    if (!isDrawing) return\n\n    const point = getSVGPoint(event)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const finishDrawing = (event) => {\n    if (!isDrawing) return\n    isDrawing = false\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const point = getSVGPoint(event)\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n\n      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      if (x1 === x2 && y1 === y2) {\n        svg.removeChild(currentLine)\n      }\n\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentRect)\n      }\n\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentCircle)\n        svg.removeChild(currentRect)\n      }\n\n      currentCircle = null\n      currentRect = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentEllipse)\n        svg.removeChild(currentRect)\n      }\n\n      currentEllipse = null\n      currentRect = null\n    }\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n\n  svg.addEventListener('click', (event) => {\n    if (toolkit.operation === 'delete') {\n      if (event.target === svg) return\n      svg.removeChild(event.target)\n      return\n    }\n\n    if (toolkit.operation === 'fill') {\n      if (event.target === svg) return\n      const target = event.target\n      if (target instanceof SVGElement) {\n        if (target.tagName === 'line') {\n          target.setAttribute('stroke', toolkit.color)\n        } else {\n          target.setAttribute('fill', toolkit.color)\n        }\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const svg = document.querySelector('.canvas')
  let isDrawing = false
  let currentLine = null
  let currentRect = null
  let currentCircle = null
  let currentEllipse = null
  let startX = 0
  let startY = 0

  const getSVGPoint = (event) => {
    const rect = svg.getBoundingClientRect()
    const x = event.clientX - rect.left
    const y = event.clientY - rect.top
    return { x, y }
  }

  const copyShape = (target) => {
    if (!(target instanceof SVGElement)) return

    const tag = target.tagName.toLowerCase()
    const ns = 'http://www.w3.org/2000/svg'
    const offset = 20
    let clone = null

    if (tag === 'line') {
      const x1 = parseFloat(target.getAttribute('x1') || '0') + offset
      const y1 = parseFloat(target.getAttribute('y1') || '0') + offset
      const x2 = parseFloat(target.getAttribute('x2') || '0') + offset
      const y2 = parseFloat(target.getAttribute('y2') || '0') + offset

      clone = document.createElementNS(ns, 'line')
      clone.setAttribute('x1', x1)
      clone.setAttribute('y1', y1)
      clone.setAttribute('x2', x2)
      clone.setAttribute('y2', y2)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
    } else if (tag === 'rect') {
      const x = parseFloat(target.getAttribute('x') || '0') + offset
      const y = parseFloat(target.getAttribute('y') || '0') + offset
      const width = parseFloat(target.getAttribute('width') || '0')
      const height = parseFloat(target.getAttribute('height') || '0')

      clone = document.createElementNS(ns, 'rect')
      clone.setAttribute('x', x)
      clone.setAttribute('y', y)
      clone.setAttribute('width', width)
      clone.setAttribute('height', height)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
    } else if (tag === 'circle') {
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      const r = parseFloat(target.getAttribute('r') || '0')

      clone = document.createElementNS(ns, 'circle')
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
      clone.setAttribute('r', r)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
    } else if (tag === 'ellipse') {
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      const rx = parseFloat(target.getAttribute('rx') || '0')
      const ry = parseFloat(target.getAttribute('ry') || '0')

      clone = document.createElementNS(ns, 'ellipse')
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
      clone.setAttribute('rx', rx)
      clone.setAttribute('ry', ry)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
    }

    if (clone) {
      svg.appendChild(clone)
    }
  }

  svg.addEventListener('mousedown', (event) => {
    if (toolkit.operation === 'delete' || toolkit.operation === 'fill' || toolkit.operation === 'copy') return

    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return

    isDrawing = true
    const point = getSVGPoint(event)
    startX = point.x
    startY = point.y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('fill', 'none')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (event) => {
    if (!isDrawing) return

    const point = getSVGPoint(event)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const finishDrawing = (event) => {
    if (!isDrawing) return
    isDrawing = false

    if (toolkit.operation === 'line' && currentLine) {
      const point = getSVGPoint(event)
      currentLine.setAttribute('x2', point.x)
      currentLine.setAttribute('y2', point.y)

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (x1 === x2 && y1 === y2) {
        svg.removeChild(currentLine)
      }

      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      if (width === 0 && height === 0) {
        svg.removeChild(currentRect)
      }

      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      if (width === 0 && height === 0) {
        svg.removeChild(currentCircle)
        svg.removeChild(currentRect)
      }

      currentCircle = null
      currentRect = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      const width = Math.abs(point.x - startX)
      const height = Math.abs(point.y - startY)

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      if (width === 0 && height === 0) {
        svg.removeChild(currentEllipse)
        svg.removeChild(currentRect)
      }

      currentEllipse = null
      currentRect = null
    }
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (event) => {
    if (toolkit.operation === 'delete') {
      if (event.target === svg) return
      svg.removeChild(event.target)
      return
    }

    if (toolkit.operation === 'fill') {
      if (event.target === svg) return
      const target = /** @type {EventTarget & SVGElement} */ (event.target)
      if (target instanceof SVGElement) {
        if (target.tagName === 'line') {
          target.setAttribute('stroke', toolkit.color)
        } else {
          target.setAttribute('fill', toolkit.color)
        }
      }
      return
    }

    if (toolkit.operation === 'copy') {
      if (event.target === svg) return
      const target = /** @type {EventTarget & SVGElement} */ (event.target)
      copyShape(target)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getSVGPoint = (event) => {\n    const rect = svg.getBoundingClientRect()\n    const x = event.clientX - rect.left\n    const y = event.clientY - rect.top\n    return { x, y }\n  }\n\n  const copyShape = (target) => {\n    if (!(target instanceof SVGElement)) return\n\n    const tag = target.tagName.toLowerCase()\n    const ns = 'http://www.w3.org/2000/svg'\n    const offset = 20\n    let clone = null\n\n    if (tag === 'line') {\n      const x1 = parseFloat(target.getAttribute('x1') || '0') + offset\n      const y1 = parseFloat(target.getAttribute('y1') || '0') + offset\n      const x2 = parseFloat(target.getAttribute('x2') || '0') + offset\n      const y2 = parseFloat(target.getAttribute('y2') || '0') + offset\n\n      clone = document.createElementNS(ns, 'line')\n      clone.setAttribute('x1', x1)\n      clone.setAttribute('y1', y1)\n      clone.setAttribute('x2', x2)\n      clone.setAttribute('y2', y2)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')\n      clone.setAttribute('fill', target.getAttribute('fill') || 'none')\n    } else if (tag === 'rect') {\n      const x = parseFloat(target.getAttribute('x') || '0') + offset\n      const y = parseFloat(target.getAttribute('y') || '0') + offset\n      const width = parseFloat(target.getAttribute('width') || '0')\n      const height = parseFloat(target.getAttribute('height') || '0')\n\n      clone = document.createElementNS(ns, 'rect')\n      clone.setAttribute('x', x)\n      clone.setAttribute('y', y)\n      clone.setAttribute('width', width)\n      clone.setAttribute('height', height)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n    } else if (tag === 'circle') {\n      const cx = parseFloat(target.getAttribute('cx') || '0') + offset\n      const cy = parseFloat(target.getAttribute('cy') || '0') + offset\n      const r = parseFloat(target.getAttribute('r') || '0')\n\n      clone = document.createElementNS(ns, 'circle')\n      clone.setAttribute('cx', cx)\n      clone.setAttribute('cy', cy)\n      clone.setAttribute('r', r)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n    } else if (tag === 'ellipse') {\n      const cx = parseFloat(target.getAttribute('cx') || '0') + offset\n      const cy = parseFloat(target.getAttribute('cy') || '0') + offset\n      const rx = parseFloat(target.getAttribute('rx') || '0')\n      const ry = parseFloat(target.getAttribute('ry') || '0')\n\n      clone = document.createElementNS(ns, 'ellipse')\n      clone.setAttribute('cx', cx)\n      clone.setAttribute('cy', cy)\n      clone.setAttribute('rx', rx)\n      clone.setAttribute('ry', ry)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n    }\n\n    if (clone) {\n      svg.appendChild(clone)\n    }\n  }\n\n  svg.addEventListener('mousedown', (event) => {\n    if (toolkit.operation === 'delete' || toolkit.operation === 'fill' || toolkit.operation === 'copy') return\n\n    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return\n\n    isDrawing = true\n    const point = getSVGPoint(event)\n    startX = point.x\n    startY = point.y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('fill', 'none')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (event) => {\n    if (!isDrawing) return\n\n    const point = getSVGPoint(event)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const finishDrawing = (event) => {\n    if (!isDrawing) return\n    isDrawing = false\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const point = getSVGPoint(event)\n      currentLine.setAttribute('x2', point.x)\n      currentLine.setAttribute('y2', point.y)\n\n      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      if (x1 === x2 && y1 === y2) {\n        svg.removeChild(currentLine)\n      }\n\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentRect)\n      }\n\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentCircle)\n        svg.removeChild(currentRect)\n      }\n\n      currentCircle = null\n      currentRect = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      const width = Math.abs(point.x - startX)\n      const height = Math.abs(point.y - startY)\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentEllipse)\n        svg.removeChild(currentRect)\n      }\n\n      currentEllipse = null\n      currentRect = null\n    }\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n\n  svg.addEventListener('click', (event) => {\n    if (toolkit.operation === 'delete') {\n      if (event.target === svg) return\n      svg.removeChild(event.target)\n      return\n    }\n\n    if (toolkit.operation === 'fill') {\n      if (event.target === svg) return\n      const target = /** @type {EventTarget & SVGElement} */ (event.target)\n      if (target instanceof SVGElement) {\n        if (target.tagName === 'line') {\n          target.setAttribute('stroke', toolkit.color)\n        } else {\n          target.setAttribute('fill', toolkit.color)\n        }\n      }\n      return\n    }\n\n    if (toolkit.operation === 'copy') {\n      if (event.target === svg) return\n      const target = /** @type {EventTarget & SVGElement} */ (event.target)\n      copyShape(target)\n      return\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const svg = document.querySelector('.canvas')
  let isDrawing = false
  let currentLine = null
  let currentRect = null
  let currentCircle = null
  let currentEllipse = null
  let startX = 0
  let startY = 0

  const getSVGPoint = (event) => {
    const rect = svg.getBoundingClientRect()
    const x = event.clientX - rect.left
    const y = event.clientY - rect.top
    return { x, y }
  }

  const copyShape = (target) => {
    if (!(target instanceof SVGElement)) return

    const tag = target.tagName.toLowerCase()
    const ns = 'http://www.w3.org/2000/svg'
    const offset = 20
    let clone = null

    if (tag === 'line') {
      const x1 = parseFloat(target.getAttribute('x1') || '0') + offset
      const y1 = parseFloat(target.getAttribute('y1') || '0') + offset
      const x2 = parseFloat(target.getAttribute('x2') || '0') + offset
      const y2 = parseFloat(target.getAttribute('y2') || '0') + offset

      clone = document.createElementNS(ns, 'line')
      clone.setAttribute('x1', x1)
      clone.setAttribute('y1', y1)
      clone.setAttribute('x2', x2)
      clone.setAttribute('y2', y2)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
    } else if (tag === 'rect') {
      const x = parseFloat(target.getAttribute('x') || '0') + offset
      const y = parseFloat(target.getAttribute('y') || '0') + offset
      const width = parseFloat(target.getAttribute('width') || '0')
      const height = parseFloat(target.getAttribute('height') || '0')

      clone = document.createElementNS(ns, 'rect')
      clone.setAttribute('x', x)
      clone.setAttribute('y', y)
      clone.setAttribute('width', width)
      clone.setAttribute('height', height)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
    } else if (tag === 'circle') {
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      const r = parseFloat(target.getAttribute('r') || '0')

      clone = document.createElementNS(ns, 'circle')
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
      clone.setAttribute('r', r)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
    } else if (tag === 'ellipse') {
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      const rx = parseFloat(target.getAttribute('rx') || '0')
      const ry = parseFloat(target.getAttribute('ry') || '0')

      clone = document.createElementNS(ns, 'ellipse')
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
      clone.setAttribute('rx', rx)
      clone.setAttribute('ry', ry)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
    }

    if (clone) {
      svg.appendChild(clone)
    }
  }

  svg.addEventListener('mousedown', (event) => {
    if (toolkit.operation === 'delete' || toolkit.operation === 'fill' || toolkit.operation === 'copy') return

    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return

    isDrawing = true
    const point = getSVGPoint(event)
    startX = point.x
    startY = point.y

    if (toolkit.operation === 'line') {
      const minLength = toolkit.lineWidth

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX + minLength)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('fill', 'none')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      const minSize = toolkit.lineWidth

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', minSize)
      currentRect.setAttribute('height', minSize)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (event) => {
    if (!isDrawing) return

    const point = getSVGPoint(event)

    if (toolkit.operation === 'line' && currentLine) {
      const dx = point.x - startX
      const dy = point.y - startY
      const length = Math.hypot(dx, dy)
      const minLength = toolkit.lineWidth

      if (length < minLength) {
        const scale = minLength / (length || 1)
        const newX = startX + dx * scale
        const newY = startY + dy * scale
        currentLine.setAttribute('x2', newX)
        currentLine.setAttribute('y2', newY)
      } else {
        currentLine.setAttribute('x2', point.x)
        currentLine.setAttribute('y2', point.y)
      }
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      let x = Math.min(startX, point.x)
      let y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      if (width < minSize) {
        width = minSize
        x = startX <= point.x ? startX : startX - minSize
      }
      if (height < minSize) {
        height = minSize
        y = startY <= point.y ? startY : startY - minSize
      }

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      if (width < minSize) width = minSize
      if (height < minSize) height = minSize

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = Math.max(width, height) / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      if (width < minSize) width = minSize
      if (height < minSize) height = minSize

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const finishDrawing = (event) => {
    if (!isDrawing) return
    isDrawing = false

    if (toolkit.operation === 'line' && currentLine) {
      const point = getSVGPoint(event)
      const dx = point.x - startX
      const dy = point.y - startY
      const length = Math.hypot(dx, dy)
      const minLength = toolkit.lineWidth

      if (length < minLength) {
        const scale = minLength / (length || 1)
        const newX = startX + dx * scale
        const newY = startY + dy * scale
        currentLine.setAttribute('x2', newX)
        currentLine.setAttribute('y2', newY)
      } else {
        currentLine.setAttribute('x2', point.x)
        currentLine.setAttribute('y2', point.y)
      }

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (x1 === x2 && y1 === y2) {
        svg.removeChild(currentLine)
      }

      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const point = getSVGPoint(event)
      let x = Math.min(startX, point.x)
      let y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      if (width < minSize) {
        width = minSize
        x = startX <= point.x ? startX : startX - minSize
      }
      if (height < minSize) {
        height = minSize
        y = startY <= point.y ? startY : startY - minSize
      }

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      if (width === 0 && height === 0) {
        svg.removeChild(currentRect)
      }

      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      if (width < minSize) width = minSize
      if (height < minSize) height = minSize

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radius = Math.max(width, height) / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      if (width === 0 && height === 0) {
        svg.removeChild(currentCircle)
        svg.removeChild(currentRect)
      }

      currentCircle = null
      currentRect = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      if (width < minSize) width = minSize
      if (height < minSize) height = minSize

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      if (width === 0 && height === 0) {
        svg.removeChild(currentEllipse)
        svg.removeChild(currentRect)
      }

      currentEllipse = null
      currentRect = null
    }
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (event) => {
    if (toolkit.operation === 'delete') {
      if (event.target === svg) return
      svg.removeChild(event.target)
      return
    }

    if (toolkit.operation === 'fill') {
      if (event.target === svg) return
      const target = /** @type {EventTarget & SVGElement} */ (event.target)
      if (target instanceof SVGElement) {
        if (target.tagName === 'line') {
          target.setAttribute('stroke', toolkit.color)
        } else {
          target.setAttribute('fill', toolkit.color)
        }
      }
      return
    }

    if (toolkit.operation === 'copy') {
      if (event.target === svg) return
      const target = /** @type {EventTarget & SVGElement} */ (event.target)
      copyShape(target)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Constraints (Anti-Patterns)\n\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getSVGPoint = (event) => {\n    const rect = svg.getBoundingClientRect()\n    const x = event.clientX - rect.left\n    const y = event.clientY - rect.top\n    return { x, y }\n  }\n\n  const copyShape = (target) => {\n    if (!(target instanceof SVGElement)) return\n\n    const tag = target.tagName.toLowerCase()\n    const ns = 'http://www.w3.org/2000/svg'\n    const offset = 20\n    let clone = null\n\n    if (tag === 'line') {\n      const x1 = parseFloat(target.getAttribute('x1') || '0') + offset\n      const y1 = parseFloat(target.getAttribute('y1') || '0') + offset\n      const x2 = parseFloat(target.getAttribute('x2') || '0') + offset\n      const y2 = parseFloat(target.getAttribute('y2') || '0') + offset\n\n      clone = document.createElementNS(ns, 'line')\n      clone.setAttribute('x1', x1)\n      clone.setAttribute('y1', y1)\n      clone.setAttribute('x2', x2)\n      clone.setAttribute('y2', y2)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')\n      clone.setAttribute('fill', target.getAttribute('fill') || 'none')\n    } else if (tag === 'rect') {\n      const x = parseFloat(target.getAttribute('x') || '0') + offset\n      const y = parseFloat(target.getAttribute('y') || '0') + offset\n      const width = parseFloat(target.getAttribute('width') || '0')\n      const height = parseFloat(target.getAttribute('height') || '0')\n\n      clone = document.createElementNS(ns, 'rect')\n      clone.setAttribute('x', x)\n      clone.setAttribute('y', y)\n      clone.setAttribute('width', width)\n      clone.setAttribute('height', height)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n    } else if (tag === 'circle') {\n      const cx = parseFloat(target.getAttribute('cx') || '0') + offset\n      const cy = parseFloat(target.getAttribute('cy') || '0') + offset\n      const r = parseFloat(target.getAttribute('r') || '0')\n\n      clone = document.createElementNS(ns, 'circle')\n      clone.setAttribute('cx', cx)\n      clone.setAttribute('cy', cy)\n      clone.setAttribute('r', r)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n    } else if (tag === 'ellipse') {\n      const cx = parseFloat(target.getAttribute('cx') || '0') + offset\n      const cy = parseFloat(target.getAttribute('cy') || '0') + offset\n      const rx = parseFloat(target.getAttribute('rx') || '0')\n      const ry = parseFloat(target.getAttribute('ry') || '0')\n\n      clone = document.createElementNS(ns, 'ellipse')\n      clone.setAttribute('cx', cx)\n      clone.setAttribute('cy', cy)\n      clone.setAttribute('rx', rx)\n      clone.setAttribute('ry', ry)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n    }\n\n    if (clone) {\n      svg.appendChild(clone)\n    }\n  }\n\n  svg.addEventListener('mousedown', (event) => {\n    if (toolkit.operation === 'delete' || toolkit.operation === 'fill' || toolkit.operation === 'copy') return\n\n    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return\n\n    isDrawing = true\n    const point = getSVGPoint(event)\n    startX = point.x\n    startY = point.y\n\n    if (toolkit.operation === 'line') {\n      const minLength = toolkit.lineWidth\n\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX + minLength)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('fill', 'none')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      const minSize = toolkit.lineWidth\n\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', minSize)\n      currentRect.setAttribute('height', minSize)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke-width', 1)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (event) => {\n    if (!isDrawing) return\n\n    const point = getSVGPoint(event)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const dx = point.x - startX\n      const dy = point.y - startY\n      const length = Math.hypot(dx, dy)\n      const minLength = toolkit.lineWidth\n\n      if (length < minLength) {\n        const scale = minLength / (length || 1)\n        const newX = startX + dx * scale\n        const newY = startY + dy * scale\n        currentLine.setAttribute('x2', newX)\n        currentLine.setAttribute('y2', newY)\n      } else {\n        currentLine.setAttribute('x2', point.x)\n        currentLine.setAttribute('y2', point.y)\n      }\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      let x = Math.min(startX, point.x)\n      let y = Math.min(startY, point.y)\n      let width = Math.abs(point.x - startX)\n      let height = Math.abs(point.y - startY)\n\n      const minSize = toolkit.lineWidth\n      if (width < minSize) {\n        width = minSize\n        x = startX <= point.x ? startX : startX - minSize\n      }\n      if (height < minSize) {\n        height = minSize\n        y = startY <= point.y ? startY : startY - minSize\n      }\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      let width = Math.abs(point.x - startX)\n      let height = Math.abs(point.y - startY)\n\n      const minSize = toolkit.lineWidth\n      if (width < minSize) width = minSize\n      if (height < minSize) height = minSize\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = Math.max(width, height) / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      let width = Math.abs(point.x - startX)\n      let height = Math.abs(point.y - startY)\n\n      const minSize = toolkit.lineWidth\n      if (width < minSize) width = minSize\n      if (height < minSize) height = minSize\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const finishDrawing = (event) => {\n    if (!isDrawing) return\n    isDrawing = false\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const point = getSVGPoint(event)\n      const dx = point.x - startX\n      const dy = point.y - startY\n      const length = Math.hypot(dx, dy)\n      const minLength = toolkit.lineWidth\n\n      if (length < minLength) {\n        const scale = minLength / (length || 1)\n        const newX = startX + dx * scale\n        const newY = startY + dy * scale\n        currentLine.setAttribute('x2', newX)\n        currentLine.setAttribute('y2', newY)\n      } else {\n        currentLine.setAttribute('x2', point.x)\n        currentLine.setAttribute('y2', point.y)\n      }\n\n      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      if (x1 === x2 && y1 === y2) {\n        svg.removeChild(currentLine)\n      }\n\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      const point = getSVGPoint(event)\n      let x = Math.min(startX, point.x)\n      let y = Math.min(startY, point.y)\n      let width = Math.abs(point.x - startX)\n      let height = Math.abs(point.y - startY)\n\n      const minSize = toolkit.lineWidth\n      if (width < minSize) {\n        width = minSize\n        x = startX <= point.x ? startX : startX - minSize\n      }\n      if (height < minSize) {\n        height = minSize\n        y = startY <= point.y ? startY : startY - minSize\n      }\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentRect)\n      }\n\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      let width = Math.abs(point.x - startX)\n      let height = Math.abs(point.y - startY)\n\n      const minSize = toolkit.lineWidth\n      if (width < minSize) width = minSize\n      if (height < minSize) height = minSize\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radius = Math.max(width, height) / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentCircle)\n        svg.removeChild(currentRect)\n      }\n\n      currentCircle = null\n      currentRect = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const point = getSVGPoint(event)\n      const x = Math.min(startX, point.x)\n      const y = Math.min(startY, point.y)\n      let width = Math.abs(point.x - startX)\n      let height = Math.abs(point.y - startY)\n\n      const minSize = toolkit.lineWidth\n      if (width < minSize) width = minSize\n      if (height < minSize) height = minSize\n\n      currentRect.setAttribute('x', x)\n      currentRect.setAttribute('y', y)\n      currentRect.setAttribute('width', width)\n      currentRect.setAttribute('height', height)\n\n      const centerX = x + width / 2\n      const centerY = y + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      if (width === 0 && height === 0) {\n        svg.removeChild(currentEllipse)\n        svg.removeChild(currentRect)\n      }\n\n      currentEllipse = null\n      currentRect = null\n    }\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n\n  svg.addEventListener('click', (event) => {\n    if (toolkit.operation === 'delete') {\n      if (event.target === svg) return\n      svg.removeChild(event.target)\n      return\n    }\n\n    if (toolkit.operation === 'fill') {\n      if (event.target === svg) return\n      const target = /** @type {EventTarget & SVGElement} */ (event.target)\n      if (target instanceof SVGElement) {\n        if (target.tagName === 'line') {\n          target.setAttribute('stroke', toolkit.color)\n        } else {\n          target.setAttribute('fill', toolkit.color)\n        }\n      }\n      return\n    }\n\n    if (toolkit.operation === 'copy') {\n      if (event.target === svg) return\n      const target = /** @type {EventTarget & SVGElement} */ (event.target)\n      copyShape(target)\n      return\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 42 tests using 9 workers\n  1) [chromium] › test/task-3.spec.js:79:1 › create circle | width < height ────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('circle')\n    Expected: \"25\"\n    Received: \"30\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('circle')\n        9 × locator resolved to <circle r=\"30\" cx=\"75\" cy=\"80\" fill=\"white\" stroke-width=\"9\" stroke=\"#000000\"></circle>\n          - unexpected value \"30\"\n      92 |   await expect(shape).toHaveAttribute('cx', '75')\n      93 |   await expect(shape).toHaveAttribute('cy', '80')\n    > 94 |   await expect(shape).toHaveAttribute('r', '25')\n         |                       ^\n      95 |   const offsetCanvas = await getOffsetByLocator(canvas)\n      96 |   const offset = await getOffsetByLocator(shape)\n      97 |\n        at ./task-3.spec.js:94:23\n    Error Context: test-results/task-3-create-circle-width-height-chromium/error-context.md\n  2) [chromium] › test/task-8.spec.js:22:1 › create minimal line ───────────────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('.canvas').locator('line')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('line')\n      29 |   await page.mouse.up()\n      30 |\n    > 31 |   await expect(shape).toBeAttached()\n         |                       ^\n      32 |   // await expect(line).toBeVisible() // playwright, height = 0, hidden\n      33 |   await expect(shape).toHaveAttribute('x1', '50')\n      34 |   await expect(shape).toHaveAttribute('y1', '50')\n        at ./task-8.spec.js:31:23\n    Error Context: test-results/task-8-create-minimal-line-chromium/error-context.md\n  3) [chromium] › test/task-8.spec.js:132:1 › create minimal rect 4 ────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"49\"\n    Received: \"41\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"41\" y=\"41\" width=\"9\" height=\"9\" fill=\"white\" stroke-width=\"9\" stroke=\"#000000\"></rect>\n          - unexpected value \"41\"\n      141 |\n      142 |   await expect(shape).toBeAttached()\n    > 143 |   await expect(shape).toHaveAttribute('x', '49')\n          |                       ^\n      144 |   await expect(shape).toHaveAttribute('y', '49')\n      145 |   await expect(shape).toHaveAttribute('width', '9')\n      146 |   await expect(shape).toHaveAttribute('height', '9')\n        at ./task-8.spec.js:143:23\n    Error Context: test-results/task-8-create-minimal-rect-4-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-3.spec.js:79:1 › create circle | width < height ─────────────────────────\n    [chromium] › test/task-8.spec.js:22:1 › create minimal line ────────────────────────────────────\n    [chromium] › test/task-8.spec.js:132:1 › create minimal rect 4 ─────────────────────────────────\n  39 passed (7.5s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```common/Canvas.scss
/common/Canvas.scss
.canvas {
  flex: 1;
  background-color: #eee;

  // & > * {
  //   transform-origin: center;
  // }
}
```
```common/Toolkit.js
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
        e.preventDefault()
        isPressingBlankspace = true
        prevLabel = this.operationInput?.parentElement
        console.log({ isPressingBlankspace, prevLabel })
        // @ts-ignore
        moveLabel?.click()
      }
    })

    document.addEventListener('keyup', (e) => {
      if (e.key === ' ') {
        e.preventDefault()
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
```common/Toolkit.scss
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
```common/config.scss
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
```common/util.js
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
```index.html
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
```index.js
/index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  const svg = document.querySelector('.canvas')
  let isDrawing = false
  let currentLine = null
  let currentRect = null
  let currentCircle = null
  let currentEllipse = null
  let startX = 0
  let startY = 0

  const getSVGPoint = (event) => {
    const rect = svg.getBoundingClientRect()
    const x = event.clientX - rect.left
    const y = event.clientY - rect.top
    return { x, y }
  }

  const copyShape = (target) => {
    if (!(target instanceof SVGElement)) return

    const tag = target.tagName.toLowerCase()
    const ns = 'http://www.w3.org/2000/svg'
    const offset = 20
    let clone = null

    if (tag === 'line') {
      const x1 = parseFloat(target.getAttribute('x1') || '0') + offset
      const y1 = parseFloat(target.getAttribute('y1') || '0') + offset
      const x2 = parseFloat(target.getAttribute('x2') || '0') + offset
      const y2 = parseFloat(target.getAttribute('y2') || '0') + offset

      clone = document.createElementNS(ns, 'line')
      clone.setAttribute('x1', x1)
      clone.setAttribute('y1', y1)
      clone.setAttribute('x2', x2)
      clone.setAttribute('y2', y2)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
    } else if (tag === 'rect') {
      const x = parseFloat(target.getAttribute('x') || '0') + offset
      const y = parseFloat(target.getAttribute('y') || '0') + offset
      const width = parseFloat(target.getAttribute('width') || '0')
      const height = parseFloat(target.getAttribute('height') || '0')

      clone = document.createElementNS(ns, 'rect')
      clone.setAttribute('x', x)
      clone.setAttribute('y', y)
      clone.setAttribute('width', width)
      clone.setAttribute('height', height)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
    } else if (tag === 'circle') {
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      const r = parseFloat(target.getAttribute('r') || '0')

      clone = document.createElementNS(ns, 'circle')
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
      clone.setAttribute('r', r)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
    } else if (tag === 'ellipse') {
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      const rx = parseFloat(target.getAttribute('rx') || '0')
      const ry = parseFloat(target.getAttribute('ry') || '0')

      clone = document.createElementNS(ns, 'ellipse')
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
      clone.setAttribute('rx', rx)
      clone.setAttribute('ry', ry)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || '1')
      clone.setAttribute('stroke', target.getAttribute('stroke') || '#000')
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
    }

    if (clone) {
      svg.appendChild(clone)
    }
  }

  svg.addEventListener('mousedown', (event) => {
    if (toolkit.operation === 'delete' || toolkit.operation === 'fill' || toolkit.operation === 'copy') return

    if (!['line', 'rect', 'circle', 'ellipse'].includes(toolkit.operation || '')) return

    isDrawing = true
    const point = getSVGPoint(event)
    startX = point.x
    startY = point.y

    if (toolkit.operation === 'line') {
      const minLength = toolkit.lineWidth

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX + minLength)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('fill', 'none')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      const minSize = toolkit.lineWidth

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', minSize)
      currentRect.setAttribute('height', minSize)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke-width', 1)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (event) => {
    if (!isDrawing) return

    const point = getSVGPoint(event)

    if (toolkit.operation === 'line' && currentLine) {
      const dx = point.x - startX
      const dy = point.y - startY
      const length = Math.hypot(dx, dy)
      const minLength = toolkit.lineWidth

      if (length < minLength) {
        const scale = minLength / (length || 1)
        const newX = startX + dx * scale
        const newY = startY + dy * scale
        currentLine.setAttribute('x2', newX)
        currentLine.setAttribute('y2', newY)
      } else {
        currentLine.setAttribute('x2', point.x)
        currentLine.setAttribute('y2', point.y)
      }
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      let x = Math.min(startX, point.x)
      let y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      if (width < minSize) {
        width = minSize
        x = startX <= point.x ? startX : startX - minSize
      }
      if (height < minSize) {
        height = minSize
        y = startY <= point.y ? startY : startY - minSize
      }

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      width = Math.max(width, minSize)
      height = Math.max(height, minSize)

      const size = Math.max(width, height)
      const centerX = startX
      const centerY = startY
      const radius = size / 2

      currentRect.setAttribute('x', centerX - radius)
      currentRect.setAttribute('y', centerY - radius)
      currentRect.setAttribute('width', size)
      currentRect.setAttribute('height', size)

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      if (width < minSize) width = minSize
      if (height < minSize) height = minSize

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const finishDrawing = (event) => {
    if (!isDrawing) return
    isDrawing = false

    if (toolkit.operation === 'line' && currentLine) {
      const point = getSVGPoint(event)
      const dx = point.x - startX
      const dy = point.y - startY
      const length = Math.hypot(dx, dy)
      const minLength = toolkit.lineWidth

      if (length < minLength) {
        const scale = minLength / (length || 1)
        const newX = startX + dx * scale
        const newY = startY + dy * scale
        currentLine.setAttribute('x2', newX)
        currentLine.setAttribute('y2', newY)
      } else {
        currentLine.setAttribute('x2', point.x)
        currentLine.setAttribute('y2', point.y)
      }

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (x1 === x2 && y1 === y2) {
        svg.removeChild(currentLine)
      }

      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      const point = getSVGPoint(event)
      let x = Math.min(startX, point.x)
      let y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      if (width < minSize) {
        width = minSize
        x = startX <= point.x ? startX : startX - minSize
      }
      if (height < minSize) {
        height = minSize
        y = startY <= point.y ? startY : startY - minSize
      }

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      if (width === 0 && height === 0) {
        svg.removeChild(currentRect)
      }

      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const point = getSVGPoint(event)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      width = Math.max(width, minSize)
      height = Math.max(height, minSize)

      const size = Math.max(width, height)
      const centerX = startX
      const centerY = startY
      const radius = size / 2

      currentRect.setAttribute('x', centerX - radius)
      currentRect.setAttribute('y', centerY - radius)
      currentRect.setAttribute('width', size)
      currentRect.setAttribute('height', size)

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      if (size === 0) {
        svg.removeChild(currentCircle)
        svg.removeChild(currentRect)
      }

      currentCircle = null
      currentRect = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const point = getSVGPoint(event)
      const x = Math.min(startX, point.x)
      const y = Math.min(startY, point.y)
      let width = Math.abs(point.x - startX)
      let height = Math.abs(point.y - startY)

      const minSize = toolkit.lineWidth
      if (width < minSize) width = minSize
      if (height < minSize) height = minSize

      currentRect.setAttribute('x', x)
      currentRect.setAttribute('y', y)
      currentRect.setAttribute('width', width)
      currentRect.setAttribute('height', height)

      const centerX = x + width / 2
      const centerY = y + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      if (width === 0 && height === 0) {
        svg.removeChild(currentEllipse)
        svg.removeChild(currentRect)
      }

      currentEllipse = null
      currentRect = null
    }
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (event) => {
    if (toolkit.operation === 'delete') {
      if (event.target === svg) return
      svg.removeChild(event.target)
      return
    }

    if (toolkit.operation === 'fill') {
      if (event.target === svg) return
      const target = /** @type {EventTarget & SVGElement} */ (event.target)
      if (target instanceof SVGElement) {
        if (target.tagName === 'line') {
          target.setAttribute('stroke', toolkit.color)
        } else {
          target.setAttribute('fill', toolkit.color)
        }
      }
      return
    }

    if (toolkit.operation === 'copy') {
      if (event.target === svg) return
      const target = /** @type {EventTarget & SVGElement} */ (event.target)
      copyShape(target)
      return
    }
  })
})
```
```index.scss
/index.scss
@use './common/config';
@use './common/Toolkit';
@use './common/Canvas';
```
