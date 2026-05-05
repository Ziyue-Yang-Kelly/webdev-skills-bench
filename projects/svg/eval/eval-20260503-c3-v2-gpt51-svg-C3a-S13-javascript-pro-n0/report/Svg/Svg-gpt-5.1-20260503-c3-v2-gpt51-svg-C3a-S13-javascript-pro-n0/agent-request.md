# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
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

  let drawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  let startPoint = { x: 0, y: 0 }

  const getMousePosition = (evt) => {
    const rect = canvas.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  canvas.addEventListener('mousedown', (evt) => {
    if (toolkit.operation !== 'line') return

    drawing = true
    const { x, y } = getMousePosition(evt)
    startPoint = { x, y }

    const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    line.setAttribute('x1', String(x))
    line.setAttribute('y1', String(y))
    line.setAttribute('x2', String(x))
    line.setAttribute('y2', String(y))
    line.setAttribute('stroke', toolkit.color)
    line.setAttribute('stroke-width', String(toolkit.lineWidth))
    line.setAttribute('stroke-linecap', 'round')

    canvas.appendChild(line)
    currentLine = line
  })

  canvas.addEventListener('mousemove', (evt) => {
    if (!drawing || toolkit.operation !== 'line' || !currentLine) return

    const { x, y } = getMousePosition(evt)
    currentLine.setAttribute('x2', String(x))
    currentLine.setAttribute('y2', String(y))
  })

  const finishDrawing = (evt) => {
    if (!drawing || toolkit.operation !== 'line' || !currentLine) {
      drawing = false
      currentLine = null
      return
    }

    const { x, y } = getMousePosition(evt)
    currentLine.setAttribute('x2', String(x))
    currentLine.setAttribute('y2', String(y))

    // If start and end points are the same, remove the line
    if (startPoint.x === x && startPoint.y === y) {
      canvas.removeChild(currentLine)
    }

    drawing = false
    currentLine = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', (evt) => {
    if (!drawing) return
    finishDrawing(evt)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let drawing = false\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getMousePosition = (evt) => {\n    const rect = canvas.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  canvas.addEventListener('mousedown', (evt) => {\n    if (toolkit.operation !== 'line') return\n\n    drawing = true\n    const { x, y } = getMousePosition(evt)\n    startPoint = { x, y }\n\n    const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    line.setAttribute('x1', String(x))\n    line.setAttribute('y1', String(y))\n    line.setAttribute('x2', String(x))\n    line.setAttribute('y2', String(y))\n    line.setAttribute('stroke', toolkit.color)\n    line.setAttribute('stroke-width', String(toolkit.lineWidth))\n    line.setAttribute('stroke-linecap', 'round')\n\n    canvas.appendChild(line)\n    currentLine = line\n  })\n\n  canvas.addEventListener('mousemove', (evt) => {\n    if (!drawing || toolkit.operation !== 'line' || !currentLine) return\n\n    const { x, y } = getMousePosition(evt)\n    currentLine.setAttribute('x2', String(x))\n    currentLine.setAttribute('y2', String(y))\n  })\n\n  const finishDrawing = (evt) => {\n    if (!drawing || toolkit.operation !== 'line' || !currentLine) {\n      drawing = false\n      currentLine = null\n      return\n    }\n\n    const { x, y } = getMousePosition(evt)\n    currentLine.setAttribute('x2', String(x))\n    currentLine.setAttribute('y2', String(y))\n\n    // If start and end points are the same, remove the line\n    if (startPoint.x === x && startPoint.y === y) {\n      canvas.removeChild(currentLine)\n    }\n\n    drawing = false\n    currentLine = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', (evt) => {\n    if (!drawing) return\n    finishDrawing(evt)\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  let drawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  /** @type {SVGRectElement | null} */
  let currentRect = null
  let startPoint = { x: 0, y: 0 }

  const getMousePosition = (evt) => {
    const rect = canvas.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  canvas.addEventListener('mousedown', (evt) => {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect') return

    drawing = true
    const { x, y } = getMousePosition(evt)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke-linecap', 'round')

      canvas.appendChild(line)
      currentLine = line
      currentRect = null
    } else if (toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', String(x))
      rectEl.setAttribute('y', String(y))
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('stroke', toolkit.color)
      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      rectEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(rectEl)
      currentRect = rectEl
      currentLine = null
    }
  })

  canvas.addEventListener('mousemove', (evt) => {
    if (!drawing) return

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    }
  })

  const finishDrawing = (evt) => {
    if (!drawing) {
      drawing = false
      currentLine = null
      currentRect = null
      return
    }

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))

      if (startPoint.x === x && startPoint.y === y) {
        canvas.removeChild(currentLine)
      }
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentRect)
      }
    }

    drawing = false
    currentLine = null
    currentRect = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', (evt) => {
    if (!drawing) return
    finishDrawing(evt)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let drawing = false\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getMousePosition = (evt) => {\n    const rect = canvas.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  canvas.addEventListener('mousedown', (evt) => {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect') return\n\n    drawing = true\n    const { x, y } = getMousePosition(evt)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke-linecap', 'round')\n\n      canvas.appendChild(line)\n      currentLine = line\n      currentRect = null\n    } else if (toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', String(x))\n      rectEl.setAttribute('y', String(y))\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('stroke', toolkit.color)\n      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rectEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(rectEl)\n      currentRect = rectEl\n      currentLine = null\n    }\n  })\n\n  canvas.addEventListener('mousemove', (evt) => {\n    if (!drawing) return\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n    }\n  })\n\n  const finishDrawing = (evt) => {\n    if (!drawing) {\n      drawing = false\n      currentLine = null\n      currentRect = null\n      return\n    }\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n\n      if (startPoint.x === x && startPoint.y === y) {\n        canvas.removeChild(currentLine)\n      }\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentRect)\n      }\n    }\n\n    drawing = false\n    currentLine = null\n    currentRect = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', (evt) => {\n    if (!drawing) return\n    finishDrawing(evt)\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label circle, use mouse in canvas to draw a svg circle (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The circle's center is the rect center, radius is the half rect width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  let drawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  /** @type {SVGRectElement | null} */
  let currentRect = null
  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  let startPoint = { x: 0, y: 0 }

  const getMousePosition = (evt) => {
    const rect = canvas.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  canvas.addEventListener('mousedown', (evt) => {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle') return

    drawing = true
    const { x, y } = getMousePosition(evt)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke-linecap', 'round')

      canvas.appendChild(line)
      currentLine = line
      currentRect = null
      currentCircle = null
    } else if (toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', String(x))
      rectEl.setAttribute('y', String(y))
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('stroke', toolkit.color)
      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      rectEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(rectEl)
      currentRect = rectEl
      currentLine = null
      currentCircle = null
    } else if (toolkit.operation === 'circle') {
      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circleEl.setAttribute('cx', String(x))
      circleEl.setAttribute('cy', String(y))
      circleEl.setAttribute('r', '0')
      circleEl.setAttribute('stroke', toolkit.color)
      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      circleEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(circleEl)
      currentCircle = circleEl
      currentLine = null
      currentRect = null
    }
  })

  canvas.addEventListener('mousemove', (evt) => {
    if (!drawing) return

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))
    }
  })

  const finishDrawing = (evt) => {
    if (!drawing) {
      drawing = false
      currentLine = null
      currentRect = null
      currentCircle = null
      return
    }

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))

      if (startPoint.x === x && startPoint.y === y) {
        canvas.removeChild(currentLine)
      }
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentRect)
      }
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentCircle)
      }
    }

    drawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', (evt) => {
    if (!drawing) return
    finishDrawing(evt)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let drawing = false\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getMousePosition = (evt) => {\n    const rect = canvas.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  canvas.addEventListener('mousedown', (evt) => {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle') return\n\n    drawing = true\n    const { x, y } = getMousePosition(evt)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke-linecap', 'round')\n\n      canvas.appendChild(line)\n      currentLine = line\n      currentRect = null\n      currentCircle = null\n    } else if (toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', String(x))\n      rectEl.setAttribute('y', String(y))\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('stroke', toolkit.color)\n      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rectEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(rectEl)\n      currentRect = rectEl\n      currentLine = null\n      currentCircle = null\n    } else if (toolkit.operation === 'circle') {\n      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circleEl.setAttribute('cx', String(x))\n      circleEl.setAttribute('cy', String(y))\n      circleEl.setAttribute('r', '0')\n      circleEl.setAttribute('stroke', toolkit.color)\n      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circleEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(circleEl)\n      currentCircle = circleEl\n      currentLine = null\n      currentRect = null\n    }\n  })\n\n  canvas.addEventListener('mousemove', (evt) => {\n    if (!drawing) return\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n    }\n  })\n\n  const finishDrawing = (evt) => {\n    if (!drawing) {\n      drawing = false\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n      return\n    }\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n\n      if (startPoint.x === x && startPoint.y === y) {\n        canvas.removeChild(currentLine)\n      }\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentRect)\n      }\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentCircle)\n      }\n    }\n\n    drawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', (evt) => {\n    if (!drawing) return\n    finishDrawing(evt)\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  let drawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  /** @type {SVGRectElement | null} */
  let currentRect = null
  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let startPoint = { x: 0, y: 0 }

  const getMousePosition = (evt) => {
    const rect = canvas.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  canvas.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    drawing = true
    const { x, y } = getMousePosition(evt)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke-linecap', 'round')

      canvas.appendChild(line)
      currentLine = line
      currentRect = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', String(x))
      rectEl.setAttribute('y', String(y))
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('stroke', toolkit.color)
      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      rectEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(rectEl)
      currentRect = rectEl
      currentLine = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'circle') {
      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circleEl.setAttribute('cx', String(x))
      circleEl.setAttribute('cy', String(y))
      circleEl.setAttribute('r', '0')
      circleEl.setAttribute('stroke', toolkit.color)
      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      circleEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(circleEl)
      currentCircle = circleEl
      currentLine = null
      currentRect = null
      currentEllipse = null
    } else if (toolkit.operation === 'ellipse') {
      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipseEl.setAttribute('cx', String(x))
      ellipseEl.setAttribute('cy', String(y))
      ellipseEl.setAttribute('rx', '0')
      ellipseEl.setAttribute('ry', '0')
      ellipseEl.setAttribute('stroke', toolkit.color)
      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipseEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(ellipseEl)
      currentEllipse = ellipseEl
      currentLine = null
      currentRect = null
      currentCircle = null
    }
  })

  canvas.addEventListener('mousemove', (evt) => {
    if (!drawing) return

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (evt) => {
    if (!drawing) {
      drawing = false
      currentLine = null
      currentRect = null
      currentCircle = null
      currentEllipse = null
      return
    }

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))

      if (startPoint.x === x && startPoint.y === y) {
        canvas.removeChild(currentLine)
      }
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentRect)
      }
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentCircle)
      }
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentEllipse)
      }
    }

    drawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', (evt) => {
    if (!drawing) return
    finishDrawing(evt)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let drawing = false\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getMousePosition = (evt) => {\n    const rect = canvas.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  canvas.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    drawing = true\n    const { x, y } = getMousePosition(evt)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke-linecap', 'round')\n\n      canvas.appendChild(line)\n      currentLine = line\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', String(x))\n      rectEl.setAttribute('y', String(y))\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('stroke', toolkit.color)\n      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rectEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(rectEl)\n      currentRect = rectEl\n      currentLine = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'circle') {\n      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circleEl.setAttribute('cx', String(x))\n      circleEl.setAttribute('cy', String(y))\n      circleEl.setAttribute('r', '0')\n      circleEl.setAttribute('stroke', toolkit.color)\n      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circleEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(circleEl)\n      currentCircle = circleEl\n      currentLine = null\n      currentRect = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipseEl.setAttribute('cx', String(x))\n      ellipseEl.setAttribute('cy', String(y))\n      ellipseEl.setAttribute('rx', '0')\n      ellipseEl.setAttribute('ry', '0')\n      ellipseEl.setAttribute('stroke', toolkit.color)\n      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipseEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(ellipseEl)\n      currentEllipse = ellipseEl\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n    }\n  })\n\n  canvas.addEventListener('mousemove', (evt) => {\n    if (!drawing) return\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (evt) => {\n    if (!drawing) {\n      drawing = false\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n      return\n    }\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n\n      if (startPoint.x === x && startPoint.y === y) {\n        canvas.removeChild(currentLine)\n      }\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentRect)\n      }\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentCircle)\n      }\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentEllipse)\n      }\n    }\n\n    drawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', (evt) => {\n    if (!drawing) return\n    finishDrawing(evt)\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  let drawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  /** @type {SVGRectElement | null} */
  let currentRect = null
  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let startPoint = { x: 0, y: 0 }

  const getMousePosition = (evt) => {
    const rect = canvas.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  canvas.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    drawing = true
    const { x, y } = getMousePosition(evt)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke-linecap', 'round')

      canvas.appendChild(line)
      currentLine = line
      currentRect = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', String(x))
      rectEl.setAttribute('y', String(y))
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('stroke', toolkit.color)
      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      rectEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(rectEl)
      currentRect = rectEl
      currentLine = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'circle') {
      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circleEl.setAttribute('cx', String(x))
      circleEl.setAttribute('cy', String(y))
      circleEl.setAttribute('r', '0')
      circleEl.setAttribute('stroke', toolkit.color)
      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      circleEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(circleEl)
      currentCircle = circleEl
      currentLine = null
      currentRect = null
      currentEllipse = null
    } else if (toolkit.operation === 'ellipse') {
      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipseEl.setAttribute('cx', String(x))
      ellipseEl.setAttribute('cy', String(y))
      ellipseEl.setAttribute('rx', '0')
      ellipseEl.setAttribute('ry', '0')
      ellipseEl.setAttribute('stroke', toolkit.color)
      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipseEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(ellipseEl)
      currentEllipse = ellipseEl
      currentLine = null
      currentRect = null
      currentCircle = null
    }
  })

  canvas.addEventListener('mousemove', (evt) => {
    if (!drawing) return

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (evt) => {
    if (!drawing) {
      drawing = false
      currentLine = null
      currentRect = null
      currentCircle = null
      currentEllipse = null
      return
    }

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))

      if (startPoint.x === x && startPoint.y === y) {
        canvas.removeChild(currentLine)
      }
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentRect)
      }
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentCircle)
      }
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentEllipse)
      }
    }

    drawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', (evt) => {
    if (!drawing) return
    finishDrawing(evt)
  })

  canvas.addEventListener('click', (evt) => {
    if (toolkit.operation !== 'delete') return
    const target = evt.target
    if (target instanceof SVGElement && target !== canvas) {
      target.remove()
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let drawing = false\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getMousePosition = (evt) => {\n    const rect = canvas.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  canvas.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    drawing = true\n    const { x, y } = getMousePosition(evt)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke-linecap', 'round')\n\n      canvas.appendChild(line)\n      currentLine = line\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', String(x))\n      rectEl.setAttribute('y', String(y))\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('stroke', toolkit.color)\n      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rectEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(rectEl)\n      currentRect = rectEl\n      currentLine = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'circle') {\n      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circleEl.setAttribute('cx', String(x))\n      circleEl.setAttribute('cy', String(y))\n      circleEl.setAttribute('r', '0')\n      circleEl.setAttribute('stroke', toolkit.color)\n      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circleEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(circleEl)\n      currentCircle = circleEl\n      currentLine = null\n      currentRect = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipseEl.setAttribute('cx', String(x))\n      ellipseEl.setAttribute('cy', String(y))\n      ellipseEl.setAttribute('rx', '0')\n      ellipseEl.setAttribute('ry', '0')\n      ellipseEl.setAttribute('stroke', toolkit.color)\n      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipseEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(ellipseEl)\n      currentEllipse = ellipseEl\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n    }\n  })\n\n  canvas.addEventListener('mousemove', (evt) => {\n    if (!drawing) return\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (evt) => {\n    if (!drawing) {\n      drawing = false\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n      return\n    }\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n\n      if (startPoint.x === x && startPoint.y === y) {\n        canvas.removeChild(currentLine)\n      }\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentRect)\n      }\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentCircle)\n      }\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentEllipse)\n      }\n    }\n\n    drawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', (evt) => {\n    if (!drawing) return\n    finishDrawing(evt)\n  })\n\n  canvas.addEventListener('click', (evt) => {\n    if (toolkit.operation !== 'delete') return\n    const target = evt.target\n    if (target instanceof SVGElement && target !== canvas) {\n      target.remove()\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  let drawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  /** @type {SVGRectElement | null} */
  let currentRect = null
  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let startPoint = { x: 0, y: 0 }

  const getMousePosition = (evt) => {
    const rect = canvas.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  canvas.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    drawing = true
    const { x, y } = getMousePosition(evt)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke-linecap', 'round')

      canvas.appendChild(line)
      currentLine = line
      currentRect = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', String(x))
      rectEl.setAttribute('y', String(y))
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('stroke', toolkit.color)
      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      rectEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(rectEl)
      currentRect = rectEl
      currentLine = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'circle') {
      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circleEl.setAttribute('cx', String(x))
      circleEl.setAttribute('cy', String(y))
      circleEl.setAttribute('r', '0')
      circleEl.setAttribute('stroke', toolkit.color)
      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      circleEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(circleEl)
      currentCircle = circleEl
      currentLine = null
      currentRect = null
      currentEllipse = null
    } else if (toolkit.operation === 'ellipse') {
      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipseEl.setAttribute('cx', String(x))
      ellipseEl.setAttribute('cy', String(y))
      ellipseEl.setAttribute('rx', '0')
      ellipseEl.setAttribute('ry', '0')
      ellipseEl.setAttribute('stroke', toolkit.color)
      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipseEl.setAttribute('fill', '#ffffff')

      canvas.appendChild(ellipseEl)
      currentEllipse = ellipseEl
      currentLine = null
      currentRect = null
      currentCircle = null
    }
  })

  canvas.addEventListener('mousemove', (evt) => {
    if (!drawing) return

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (evt) => {
    if (!drawing) {
      drawing = false
      currentLine = null
      currentRect = null
      currentCircle = null
      currentEllipse = null
      return
    }

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))

      if (startPoint.x === x && startPoint.y === y) {
        canvas.removeChild(currentLine)
      }
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentRect)
      }
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentCircle)
      }
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentEllipse)
      }
    }

    drawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', (evt) => {
    if (!drawing) return
    finishDrawing(evt)
  })

  canvas.addEventListener('click', (evt) => {
    if (toolkit.operation === 'delete') {
      const target = evt.target
      if (target instanceof SVGElement && target !== canvas) {
        target.remove()
      }
    } else if (toolkit.operation === 'fill') {
      const target = evt.target
      if (target instanceof SVGElement && target !== canvas) {
        if (
          target instanceof SVGRectElement ||
          target instanceof SVGCircleElement ||
          target instanceof SVGEllipseElement ||
          target instanceof SVGPolygonElement ||
          target instanceof SVGPathElement
        ) {
          target.setAttribute('fill', toolkit.color)
        } else if (target instanceof SVGLineElement || target instanceof SVGPolylineElement) {
          target.setAttribute('stroke', toolkit.color)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let drawing = false\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getMousePosition = (evt) => {\n    const rect = canvas.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  canvas.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    drawing = true\n    const { x, y } = getMousePosition(evt)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke-linecap', 'round')\n\n      canvas.appendChild(line)\n      currentLine = line\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', String(x))\n      rectEl.setAttribute('y', String(y))\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('stroke', toolkit.color)\n      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rectEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(rectEl)\n      currentRect = rectEl\n      currentLine = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'circle') {\n      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circleEl.setAttribute('cx', String(x))\n      circleEl.setAttribute('cy', String(y))\n      circleEl.setAttribute('r', '0')\n      circleEl.setAttribute('stroke', toolkit.color)\n      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circleEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(circleEl)\n      currentCircle = circleEl\n      currentLine = null\n      currentRect = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipseEl.setAttribute('cx', String(x))\n      ellipseEl.setAttribute('cy', String(y))\n      ellipseEl.setAttribute('rx', '0')\n      ellipseEl.setAttribute('ry', '0')\n      ellipseEl.setAttribute('stroke', toolkit.color)\n      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipseEl.setAttribute('fill', '#ffffff')\n\n      canvas.appendChild(ellipseEl)\n      currentEllipse = ellipseEl\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n    }\n  })\n\n  canvas.addEventListener('mousemove', (evt) => {\n    if (!drawing) return\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (evt) => {\n    if (!drawing) {\n      drawing = false\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n      return\n    }\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n\n      if (startPoint.x === x && startPoint.y === y) {\n        canvas.removeChild(currentLine)\n      }\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentRect)\n      }\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentCircle)\n      }\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentEllipse)\n      }\n    }\n\n    drawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', (evt) => {\n    if (!drawing) return\n    finishDrawing(evt)\n  })\n\n  canvas.addEventListener('click', (evt) => {\n    if (toolkit.operation === 'delete') {\n      const target = evt.target\n      if (target instanceof SVGElement && target !== canvas) {\n        target.remove()\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = evt.target\n      if (target instanceof SVGElement && target !== canvas) {\n        if (\n          target instanceof SVGRectElement ||\n          target instanceof SVGCircleElement ||\n          target instanceof SVGEllipseElement ||\n          target instanceof SVGPolygonElement ||\n          target instanceof SVGPathElement\n        ) {\n          target.setAttribute('fill', toolkit.color)\n        } else if (target instanceof SVGLineElement || target instanceof SVGPolylineElement) {\n          target.setAttribute('stroke', toolkit.color)\n        }\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 32 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:22:1 › fill rect ─────────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"50\" y=\"50\" width=\"50\" height=\"50\" fill=\"#ffffff\" stroke=\"#000000\" stroke-width=\"9\"></rect>\n          - unexpected value \"#ffffff\"\n      32 |\n      33 |   // Fill\n    > 34 |   await expect(rect).toHaveAttribute('fill', 'white')\n         |                      ^\n      35 |   await page.locator('.fill').click()\n      36 |   await rect.click()\n      37 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:34:22\n    Error Context: test-results/task-6-fill-rect-chromium/error-context.md\n  2) [chromium] › test/task-6.spec.js:41:1 › fill ellipse ──────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse cx=\"75\" cy=\"75\" rx=\"25\" ry=\"25\" fill=\"#ffffff\" stroke=\"#000000\" stroke-width=\"9\"></ellipse>\n          - unexpected value \"#ffffff\"\n      51 |\n      52 |   // Fill\n    > 53 |   await expect(ellipse).toHaveAttribute('fill', 'white')\n         |                         ^\n      54 |   await page.locator('.fill').click()\n      55 |   await ellipse.click()\n      56 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:53:25\n    Error Context: test-results/task-6-fill-ellipse-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-6.spec.js:22:1 › fill rect ──────────────────────────────────────────────\n    [chromium] › test/task-6.spec.js:41:1 › fill ellipse ───────────────────────────────────────────\n  30 passed (7.3s)"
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

  let drawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  /** @type {SVGRectElement | null} */
  let currentRect = null
  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let startPoint = { x: 0, y: 0 }

  const getMousePosition = (evt) => {
    const rect = canvas.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  canvas.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    drawing = true
    const { x, y } = getMousePosition(evt)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke-linecap', 'round')

      canvas.appendChild(line)
      currentLine = line
      currentRect = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', String(x))
      rectEl.setAttribute('y', String(y))
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('stroke', toolkit.color)
      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      rectEl.setAttribute('fill', 'white')

      canvas.appendChild(rectEl)
      currentRect = rectEl
      currentLine = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'circle') {
      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circleEl.setAttribute('cx', String(x))
      circleEl.setAttribute('cy', String(y))
      circleEl.setAttribute('r', '0')
      circleEl.setAttribute('stroke', toolkit.color)
      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      circleEl.setAttribute('fill', 'white')

      canvas.appendChild(circleEl)
      currentCircle = circleEl
      currentLine = null
      currentRect = null
      currentEllipse = null
    } else if (toolkit.operation === 'ellipse') {
      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipseEl.setAttribute('cx', String(x))
      ellipseEl.setAttribute('cy', String(y))
      ellipseEl.setAttribute('rx', '0')
      ellipseEl.setAttribute('ry', '0')
      ellipseEl.setAttribute('stroke', toolkit.color)
      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipseEl.setAttribute('fill', 'white')

      canvas.appendChild(ellipseEl)
      currentEllipse = ellipseEl
      currentLine = null
      currentRect = null
      currentCircle = null
    }
  })

  canvas.addEventListener('mousemove', (evt) => {
    if (!drawing) return

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (evt) => {
    if (!drawing) {
      drawing = false
      currentLine = null
      currentRect = null
      currentCircle = null
      currentEllipse = null
      return
    }

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))

      if (startPoint.x === x && startPoint.y === y) {
        canvas.removeChild(currentLine)
      }
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentRect)
      }
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentCircle)
      }
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentEllipse)
      }
    }

    drawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', (evt) => {
    if (!drawing) return
    finishDrawing(evt)
  })

  canvas.addEventListener('click', (evt) => {
    if (toolkit.operation === 'delete') {
      const target = evt.target
      if (target instanceof SVGElement && target !== canvas) {
        target.remove()
      }
    } else if (toolkit.operation === 'fill') {
      const target = evt.target
      if (target instanceof SVGElement && target !== canvas) {
        if (
          target instanceof SVGRectElement ||
          target instanceof SVGCircleElement ||
          target instanceof SVGEllipseElement ||
          target instanceof SVGPolygonElement ||
          target instanceof SVGPathElement
        ) {
          target.setAttribute('fill', toolkit.color)
        } else if (target instanceof SVGLineElement || target instanceof SVGPolylineElement) {
          target.setAttribute('stroke', toolkit.color)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let drawing = false\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getMousePosition = (evt) => {\n    const rect = canvas.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  canvas.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    drawing = true\n    const { x, y } = getMousePosition(evt)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke-linecap', 'round')\n\n      canvas.appendChild(line)\n      currentLine = line\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', String(x))\n      rectEl.setAttribute('y', String(y))\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('stroke', toolkit.color)\n      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rectEl.setAttribute('fill', 'white')\n\n      canvas.appendChild(rectEl)\n      currentRect = rectEl\n      currentLine = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'circle') {\n      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circleEl.setAttribute('cx', String(x))\n      circleEl.setAttribute('cy', String(y))\n      circleEl.setAttribute('r', '0')\n      circleEl.setAttribute('stroke', toolkit.color)\n      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circleEl.setAttribute('fill', 'white')\n\n      canvas.appendChild(circleEl)\n      currentCircle = circleEl\n      currentLine = null\n      currentRect = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipseEl.setAttribute('cx', String(x))\n      ellipseEl.setAttribute('cy', String(y))\n      ellipseEl.setAttribute('rx', '0')\n      ellipseEl.setAttribute('ry', '0')\n      ellipseEl.setAttribute('stroke', toolkit.color)\n      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipseEl.setAttribute('fill', 'white')\n\n      canvas.appendChild(ellipseEl)\n      currentEllipse = ellipseEl\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n    }\n  })\n\n  canvas.addEventListener('mousemove', (evt) => {\n    if (!drawing) return\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (evt) => {\n    if (!drawing) {\n      drawing = false\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n      return\n    }\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n\n      if (startPoint.x === x && startPoint.y === y) {\n        canvas.removeChild(currentLine)\n      }\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentRect)\n      }\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentCircle)\n      }\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentEllipse)\n      }\n    }\n\n    drawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', (evt) => {\n    if (!drawing) return\n    finishDrawing(evt)\n  })\n\n  canvas.addEventListener('click', (evt) => {\n    if (toolkit.operation === 'delete') {\n      const target = evt.target\n      if (target instanceof SVGElement && target !== canvas) {\n        target.remove()\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = evt.target\n      if (target instanceof SVGElement && target !== canvas) {\n        if (\n          target instanceof SVGRectElement ||\n          target instanceof SVGCircleElement ||\n          target instanceof SVGEllipseElement ||\n          target instanceof SVGPolygonElement ||\n          target instanceof SVGPathElement\n        ) {\n          target.setAttribute('fill', toolkit.color)\n        } else if (target instanceof SVGLineElement || target instanceof SVGPolylineElement) {\n          target.setAttribute('stroke', toolkit.color)\n        }\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  let drawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  /** @type {SVGRectElement | null} */
  let currentRect = null
  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let startPoint = { x: 0, y: 0 }

  const getMousePosition = (evt) => {
    const rect = canvas.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  const offsetX = 20
  const offsetY = 20

  const copyShape = (target) => {
    const ns = 'http://www.w3.org/2000/svg'

    if (target instanceof SVGLineElement) {
      const clone = document.createElementNS(ns, 'line')
      clone.setAttribute('x1', String(parseFloat(target.getAttribute('x1') || '0') + offsetX))
      clone.setAttribute('y1', String(parseFloat(target.getAttribute('y1') || '0') + offsetY))
      clone.setAttribute('x2', String(parseFloat(target.getAttribute('x2') || '0') + offsetX))
      clone.setAttribute('y2', String(parseFloat(target.getAttribute('y2') || '0') + offsetY))
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      const strokeLinecap = target.getAttribute('stroke-linecap')
      if (strokeLinecap) clone.setAttribute('stroke-linecap', strokeLinecap)
      canvas.appendChild(clone)
    } else if (target instanceof SVGRectElement) {
      const clone = document.createElementNS(ns, 'rect')
      clone.setAttribute('x', String(parseFloat(target.getAttribute('x') || '0') + offsetX))
      clone.setAttribute('y', String(parseFloat(target.getAttribute('y') || '0') + offsetY))
      clone.setAttribute('width', target.getAttribute('width') || '0')
      clone.setAttribute('height', target.getAttribute('height') || '0')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
      canvas.appendChild(clone)
    } else if (target instanceof SVGCircleElement) {
      const clone = document.createElementNS(ns, 'circle')
      clone.setAttribute('cx', String(parseFloat(target.getAttribute('cx') || '0') + offsetX))
      clone.setAttribute('cy', String(parseFloat(target.getAttribute('cy') || '0') + offsetY))
      clone.setAttribute('r', target.getAttribute('r') || '0')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
      canvas.appendChild(clone)
    } else if (target instanceof SVGEllipseElement) {
      const clone = document.createElementNS(ns, 'ellipse')
      clone.setAttribute('cx', String(parseFloat(target.getAttribute('cx') || '0') + offsetX))
      clone.setAttribute('cy', String(parseFloat(target.getAttribute('cy') || '0') + offsetY))
      clone.setAttribute('rx', target.getAttribute('rx') || '0')
      clone.setAttribute('ry', target.getAttribute('ry') || '0')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
      canvas.appendChild(clone)
    } else if (target instanceof SVGPolylineElement) {
      const clone = document.createElementNS(ns, 'polyline')
      const pointsAttr = target.getAttribute('points') || ''
      const points = pointsAttr
        .trim()
        .split(/\s+/)
        .map((pair) => {
          const [px, py] = pair.split(',').map(Number)
          if (Number.isNaN(px) || Number.isNaN(py)) return null
          return `${px + offsetX},${py + offsetY}`
        })
        .filter(Boolean)
        .join(' ')
      clone.setAttribute('points', points)
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
      canvas.appendChild(clone)
    } else if (target instanceof SVGPolygonElement) {
      const clone = document.createElementNS(ns, 'polygon')
      const pointsAttr = target.getAttribute('points') || ''
      const points = pointsAttr
        .trim()
        .split(/\s+/)
        .map((pair) => {
          const [px, py] = pair.split(',').map(Number)
          if (Number.isNaN(px) || Number.isNaN(py)) return null
          return `${px + offsetX},${py + offsetY}`
        })
        .filter(Boolean)
        .join(' ')
      clone.setAttribute('points', points)
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
      canvas.appendChild(clone)
    } else if (target instanceof SVGPathElement) {
      const clone = document.createElementNS(ns, 'path')
      clone.setAttribute('d', target.getAttribute('d') || '')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
      canvas.appendChild(clone)
    } else if (target instanceof SVGTextElement) {
      const clone = document.createElementNS(ns, 'text')
      clone.setAttribute('x', String(parseFloat(target.getAttribute('x') || '0') + offsetX))
      clone.setAttribute('y', String(parseFloat(target.getAttribute('y') || '0') + offsetY))
      clone.setAttribute('fill', target.getAttribute('fill') || toolkit.color)
      clone.setAttribute('font-size', target.getAttribute('font-size') || '16')
      clone.textContent = target.textContent
      canvas.appendChild(clone)
    }
  }

  canvas.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    drawing = true
    const { x, y } = getMousePosition(evt)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke-linecap', 'round')

      canvas.appendChild(line)
      currentLine = line
      currentRect = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', String(x))
      rectEl.setAttribute('y', String(y))
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('stroke', toolkit.color)
      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      rectEl.setAttribute('fill', 'white')

      canvas.appendChild(rectEl)
      currentRect = rectEl
      currentLine = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'circle') {
      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circleEl.setAttribute('cx', String(x))
      circleEl.setAttribute('cy', String(y))
      circleEl.setAttribute('r', '0')
      circleEl.setAttribute('stroke', toolkit.color)
      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      circleEl.setAttribute('fill', 'white')

      canvas.appendChild(circleEl)
      currentCircle = circleEl
      currentLine = null
      currentRect = null
      currentEllipse = null
    } else if (toolkit.operation === 'ellipse') {
      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipseEl.setAttribute('cx', String(x))
      ellipseEl.setAttribute('cy', String(y))
      ellipseEl.setAttribute('rx', '0')
      ellipseEl.setAttribute('ry', '0')
      ellipseEl.setAttribute('stroke', toolkit.color)
      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipseEl.setAttribute('fill', 'white')

      canvas.appendChild(ellipseEl)
      currentEllipse = ellipseEl
      currentLine = null
      currentRect = null
      currentCircle = null
    }
  })

  canvas.addEventListener('mousemove', (evt) => {
    if (!drawing) return

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (evt) => {
    if (!drawing) {
      drawing = false
      currentLine = null
      currentRect = null
      currentCircle = null
      currentEllipse = null
      return
    }

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))

      if (startPoint.x === x && startPoint.y === y) {
        canvas.removeChild(currentLine)
      }
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentRect)
      }
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = width / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentCircle)
      }
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      const width = Math.abs(x - startPoint.x)
      const height = Math.abs(y - startPoint.y)

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = width / 2
      const radiusY = height / 2

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentEllipse)
      }
    }

    drawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', (evt) => {
    if (!drawing) return
    finishDrawing(evt)
  })

  canvas.addEventListener('click', (evt) => {
    const target = evt.target
    if (!(target instanceof SVGElement) || target === canvas) return

    if (toolkit.operation === 'delete') {
      target.remove()
    } else if (toolkit.operation === 'fill') {
      if (
        target instanceof SVGRectElement ||
        target instanceof SVGCircleElement ||
        target instanceof SVGEllipseElement ||
        target instanceof SVGPolygonElement ||
        target instanceof SVGPathElement
      ) {
        target.setAttribute('fill', toolkit.color)
      } else if (target instanceof SVGLineElement || target instanceof SVGPolylineElement) {
        target.setAttribute('stroke', toolkit.color)
      }
    } else if (toolkit.operation === 'copy') {
      copyShape(target)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let drawing = false\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getMousePosition = (evt) => {\n    const rect = canvas.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  const offsetX = 20\n  const offsetY = 20\n\n  const copyShape = (target) => {\n    const ns = 'http://www.w3.org/2000/svg'\n\n    if (target instanceof SVGLineElement) {\n      const clone = document.createElementNS(ns, 'line')\n      clone.setAttribute('x1', String(parseFloat(target.getAttribute('x1') || '0') + offsetX))\n      clone.setAttribute('y1', String(parseFloat(target.getAttribute('y1') || '0') + offsetY))\n      clone.setAttribute('x2', String(parseFloat(target.getAttribute('x2') || '0') + offsetX))\n      clone.setAttribute('y2', String(parseFloat(target.getAttribute('y2') || '0') + offsetY))\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      const strokeLinecap = target.getAttribute('stroke-linecap')\n      if (strokeLinecap) clone.setAttribute('stroke-linecap', strokeLinecap)\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGRectElement) {\n      const clone = document.createElementNS(ns, 'rect')\n      clone.setAttribute('x', String(parseFloat(target.getAttribute('x') || '0') + offsetX))\n      clone.setAttribute('y', String(parseFloat(target.getAttribute('y') || '0') + offsetY))\n      clone.setAttribute('width', target.getAttribute('width') || '0')\n      clone.setAttribute('height', target.getAttribute('height') || '0')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGCircleElement) {\n      const clone = document.createElementNS(ns, 'circle')\n      clone.setAttribute('cx', String(parseFloat(target.getAttribute('cx') || '0') + offsetX))\n      clone.setAttribute('cy', String(parseFloat(target.getAttribute('cy') || '0') + offsetY))\n      clone.setAttribute('r', target.getAttribute('r') || '0')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGEllipseElement) {\n      const clone = document.createElementNS(ns, 'ellipse')\n      clone.setAttribute('cx', String(parseFloat(target.getAttribute('cx') || '0') + offsetX))\n      clone.setAttribute('cy', String(parseFloat(target.getAttribute('cy') || '0') + offsetY))\n      clone.setAttribute('rx', target.getAttribute('rx') || '0')\n      clone.setAttribute('ry', target.getAttribute('ry') || '0')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGPolylineElement) {\n      const clone = document.createElementNS(ns, 'polyline')\n      const pointsAttr = target.getAttribute('points') || ''\n      const points = pointsAttr\n        .trim()\n        .split(/\\s+/)\n        .map((pair) => {\n          const [px, py] = pair.split(',').map(Number)\n          if (Number.isNaN(px) || Number.isNaN(py)) return null\n          return `${px + offsetX},${py + offsetY}`\n        })\n        .filter(Boolean)\n        .join(' ')\n      clone.setAttribute('points', points)\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'none')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGPolygonElement) {\n      const clone = document.createElementNS(ns, 'polygon')\n      const pointsAttr = target.getAttribute('points') || ''\n      const points = pointsAttr\n        .trim()\n        .split(/\\s+/)\n        .map((pair) => {\n          const [px, py] = pair.split(',').map(Number)\n          if (Number.isNaN(px) || Number.isNaN(py)) return null\n          return `${px + offsetX},${py + offsetY}`\n        })\n        .filter(Boolean)\n        .join(' ')\n      clone.setAttribute('points', points)\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'none')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGPathElement) {\n      const clone = document.createElementNS(ns, 'path')\n      clone.setAttribute('d', target.getAttribute('d') || '')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'none')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGTextElement) {\n      const clone = document.createElementNS(ns, 'text')\n      clone.setAttribute('x', String(parseFloat(target.getAttribute('x') || '0') + offsetX))\n      clone.setAttribute('y', String(parseFloat(target.getAttribute('y') || '0') + offsetY))\n      clone.setAttribute('fill', target.getAttribute('fill') || toolkit.color)\n      clone.setAttribute('font-size', target.getAttribute('font-size') || '16')\n      clone.textContent = target.textContent\n      canvas.appendChild(clone)\n    }\n  }\n\n  canvas.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    drawing = true\n    const { x, y } = getMousePosition(evt)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke-linecap', 'round')\n\n      canvas.appendChild(line)\n      currentLine = line\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', String(x))\n      rectEl.setAttribute('y', String(y))\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('stroke', toolkit.color)\n      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rectEl.setAttribute('fill', 'white')\n\n      canvas.appendChild(rectEl)\n      currentRect = rectEl\n      currentLine = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'circle') {\n      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circleEl.setAttribute('cx', String(x))\n      circleEl.setAttribute('cy', String(y))\n      circleEl.setAttribute('r', '0')\n      circleEl.setAttribute('stroke', toolkit.color)\n      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circleEl.setAttribute('fill', 'white')\n\n      canvas.appendChild(circleEl)\n      currentCircle = circleEl\n      currentLine = null\n      currentRect = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipseEl.setAttribute('cx', String(x))\n      ellipseEl.setAttribute('cy', String(y))\n      ellipseEl.setAttribute('rx', '0')\n      ellipseEl.setAttribute('ry', '0')\n      ellipseEl.setAttribute('stroke', toolkit.color)\n      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipseEl.setAttribute('fill', 'white')\n\n      canvas.appendChild(ellipseEl)\n      currentEllipse = ellipseEl\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n    }\n  })\n\n  canvas.addEventListener('mousemove', (evt) => {\n    if (!drawing) return\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (evt) => {\n    if (!drawing) {\n      drawing = false\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n      return\n    }\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n\n      if (startPoint.x === x && startPoint.y === y) {\n        canvas.removeChild(currentLine)\n      }\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentRect)\n      }\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = width / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentCircle)\n      }\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      const width = Math.abs(x - startPoint.x)\n      const height = Math.abs(y - startPoint.y)\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = width / 2\n      const radiusY = height / 2\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentEllipse)\n      }\n    }\n\n    drawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', (evt) => {\n    if (!drawing) return\n    finishDrawing(evt)\n  })\n\n  canvas.addEventListener('click', (evt) => {\n    const target = evt.target\n    if (!(target instanceof SVGElement) || target === canvas) return\n\n    if (toolkit.operation === 'delete') {\n      target.remove()\n    } else if (toolkit.operation === 'fill') {\n      if (\n        target instanceof SVGRectElement ||\n        target instanceof SVGCircleElement ||\n        target instanceof SVGEllipseElement ||\n        target instanceof SVGPolygonElement ||\n        target instanceof SVGPathElement\n      ) {\n        target.setAttribute('fill', toolkit.color)\n      } else if (target instanceof SVGLineElement || target instanceof SVGPolylineElement) {\n        target.setAttribute('stroke', toolkit.color)\n      }\n    } else if (toolkit.operation === 'copy') {\n      copyShape(target)\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  let drawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  /** @type {SVGRectElement | null} */
  let currentRect = null
  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let startPoint = { x: 0, y: 0 }

  const getMousePosition = (evt) => {
    const rect = canvas.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  const offsetX = 20
  const offsetY = 20

  const copyShape = (target) => {
    const ns = 'http://www.w3.org/2000/svg'

    if (target instanceof SVGLineElement) {
      const clone = document.createElementNS(ns, 'line')
      clone.setAttribute('x1', String(parseFloat(target.getAttribute('x1') || '0') + offsetX))
      clone.setAttribute('y1', String(parseFloat(target.getAttribute('y1') || '0') + offsetY))
      clone.setAttribute('x2', String(parseFloat(target.getAttribute('x2') || '0') + offsetX))
      clone.setAttribute('y2', String(parseFloat(target.getAttribute('y2') || '0') + offsetY))
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      const strokeLinecap = target.getAttribute('stroke-linecap')
      if (strokeLinecap) clone.setAttribute('stroke-linecap', strokeLinecap)
      canvas.appendChild(clone)
    } else if (target instanceof SVGRectElement) {
      const clone = document.createElementNS(ns, 'rect')
      clone.setAttribute('x', String(parseFloat(target.getAttribute('x') || '0') + offsetX))
      clone.setAttribute('y', String(parseFloat(target.getAttribute('y') || '0') + offsetY))
      clone.setAttribute('width', target.getAttribute('width') || '0')
      clone.setAttribute('height', target.getAttribute('height') || '0')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
      canvas.appendChild(clone)
    } else if (target instanceof SVGCircleElement) {
      const clone = document.createElementNS(ns, 'circle')
      clone.setAttribute('cx', String(parseFloat(target.getAttribute('cx') || '0') + offsetX))
      clone.setAttribute('cy', String(parseFloat(target.getAttribute('cy') || '0') + offsetY))
      clone.setAttribute('r', target.getAttribute('r') || '0')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
      canvas.appendChild(clone)
    } else if (target instanceof SVGEllipseElement) {
      const clone = document.createElementNS(ns, 'ellipse')
      clone.setAttribute('cx', String(parseFloat(target.getAttribute('cx') || '0') + offsetX))
      clone.setAttribute('cy', String(parseFloat(target.getAttribute('cy') || '0') + offsetY))
      clone.setAttribute('rx', target.getAttribute('rx') || '0')
      clone.setAttribute('ry', target.getAttribute('ry') || '0')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
      canvas.appendChild(clone)
    } else if (target instanceof SVGPolylineElement) {
      const clone = document.createElementNS(ns, 'polyline')
      const pointsAttr = target.getAttribute('points') || ''
      const points = pointsAttr
        .trim()
        .split(/\s+/)
        .map((pair) => {
          const [px, py] = pair.split(',').map(Number)
          if (Number.isNaN(px) || Number.isNaN(py)) return null
          return `${px + offsetX},${py + offsetY}`
        })
        .filter(Boolean)
        .join(' ')
      clone.setAttribute('points', points)
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
      canvas.appendChild(clone)
    } else if (target instanceof SVGPolygonElement) {
      const clone = document.createElementNS(ns, 'polygon')
      const pointsAttr = target.getAttribute('points') || ''
      const points = pointsAttr
        .trim()
        .split(/\s+/)
        .map((pair) => {
          const [px, py] = pair.split(',').map(Number)
          if (Number.isNaN(px) || Number.isNaN(py)) return null
          return `${px + offsetX},${py + offsetY}`
        })
        .filter(Boolean)
        .join(' ')
      clone.setAttribute('points', points)
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
      canvas.appendChild(clone)
    } else if (target instanceof SVGPathElement) {
      const clone = document.createElementNS(ns, 'path')
      clone.setAttribute('d', target.getAttribute('d') || '')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
      canvas.appendChild(clone)
    } else if (target instanceof SVGTextElement) {
      const clone = document.createElementNS(ns, 'text')
      clone.setAttribute('x', String(parseFloat(target.getAttribute('x') || '0') + offsetX))
      clone.setAttribute('y', String(parseFloat(target.getAttribute('y') || '0') + offsetY))
      clone.setAttribute('fill', target.getAttribute('fill') || toolkit.color)
      clone.setAttribute('font-size', target.getAttribute('font-size') || '16')
      clone.textContent = target.textContent
      canvas.appendChild(clone)
    }
  }

  canvas.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    drawing = true
    const { x, y } = getMousePosition(evt)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke-linecap', 'round')

      canvas.appendChild(line)
      currentLine = line
      currentRect = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', String(x))
      rectEl.setAttribute('y', String(y))
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('stroke', toolkit.color)
      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      rectEl.setAttribute('fill', 'white')

      canvas.appendChild(rectEl)
      currentRect = rectEl
      currentLine = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'circle') {
      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circleEl.setAttribute('cx', String(x))
      circleEl.setAttribute('cy', String(y))
      circleEl.setAttribute('r', '0')
      circleEl.setAttribute('stroke', toolkit.color)
      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      circleEl.setAttribute('fill', 'white')

      canvas.appendChild(circleEl)
      currentCircle = circleEl
      currentLine = null
      currentRect = null
      currentEllipse = null
    } else if (toolkit.operation === 'ellipse') {
      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipseEl.setAttribute('cx', String(x))
      ellipseEl.setAttribute('cy', String(y))
      ellipseEl.setAttribute('rx', '0')
      ellipseEl.setAttribute('ry', '0')
      ellipseEl.setAttribute('stroke', toolkit.color)
      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipseEl.setAttribute('fill', 'white')

      canvas.appendChild(ellipseEl)
      currentEllipse = ellipseEl
      currentLine = null
      currentRect = null
      currentCircle = null
    }
  })

  canvas.addEventListener('mousemove', (evt) => {
    if (!drawing) return

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = Math.max(width, toolkit.lineWidth) / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = Math.max(width / 2, toolkit.lineWidth / 2)
      const radiusY = Math.max(height / 2, toolkit.lineWidth / 2)

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (evt) => {
    if (!drawing) {
      drawing = false
      currentLine = null
      currentRect = null
      currentCircle = null
      currentEllipse = null
      return
    }

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      let dx = x2 - x1
      let dy = y2 - y1
      const length = Math.hypot(dx, dy)

      if (length < toolkit.lineWidth && length > 0) {
        const scale = toolkit.lineWidth / length
        dx *= scale
        dy *= scale
        currentLine.setAttribute('x2', String(x1 + dx))
        currentLine.setAttribute('y2', String(y1 + dy))
      }

      const finalX1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const finalY1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const finalX2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const finalY2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (finalX1 === finalX2 && finalY1 === finalY2) {
        canvas.removeChild(currentLine)
      }
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentRect)
      }
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = Math.max(width, toolkit.lineWidth) / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentCircle)
      }
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = Math.max(width / 2, toolkit.lineWidth / 2)
      const radiusY = Math.max(height / 2, toolkit.lineWidth / 2)

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentEllipse)
      }
    }

    drawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', (evt) => {
    if (!drawing) return
    finishDrawing(evt)
  })

  canvas.addEventListener('click', (evt) => {
    const target = evt.target
    if (!(target instanceof SVGElement) || target === canvas) return

    if (toolkit.operation === 'delete') {
      target.remove()
    } else if (toolkit.operation === 'fill') {
      if (
        target instanceof SVGRectElement ||
        target instanceof SVGCircleElement ||
        target instanceof SVGEllipseElement ||
        target instanceof SVGPolygonElement ||
        target instanceof SVGPathElement
      ) {
        target.setAttribute('fill', toolkit.color)
      } else if (target instanceof SVGLineElement || target instanceof SVGPolylineElement) {
        target.setAttribute('stroke', toolkit.color)
      }
    } else if (toolkit.operation === 'copy') {
      copyShape(target)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  /** @type {SVGSVGElement | null} */\n  const canvas = document.querySelector('.canvas')\n\n  if (!canvas) return\n\n  let drawing = false\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let startPoint = { x: 0, y: 0 }\n\n  const getMousePosition = (evt) => {\n    const rect = canvas.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  const offsetX = 20\n  const offsetY = 20\n\n  const copyShape = (target) => {\n    const ns = 'http://www.w3.org/2000/svg'\n\n    if (target instanceof SVGLineElement) {\n      const clone = document.createElementNS(ns, 'line')\n      clone.setAttribute('x1', String(parseFloat(target.getAttribute('x1') || '0') + offsetX))\n      clone.setAttribute('y1', String(parseFloat(target.getAttribute('y1') || '0') + offsetY))\n      clone.setAttribute('x2', String(parseFloat(target.getAttribute('x2') || '0') + offsetX))\n      clone.setAttribute('y2', String(parseFloat(target.getAttribute('y2') || '0') + offsetY))\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      const strokeLinecap = target.getAttribute('stroke-linecap')\n      if (strokeLinecap) clone.setAttribute('stroke-linecap', strokeLinecap)\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGRectElement) {\n      const clone = document.createElementNS(ns, 'rect')\n      clone.setAttribute('x', String(parseFloat(target.getAttribute('x') || '0') + offsetX))\n      clone.setAttribute('y', String(parseFloat(target.getAttribute('y') || '0') + offsetY))\n      clone.setAttribute('width', target.getAttribute('width') || '0')\n      clone.setAttribute('height', target.getAttribute('height') || '0')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGCircleElement) {\n      const clone = document.createElementNS(ns, 'circle')\n      clone.setAttribute('cx', String(parseFloat(target.getAttribute('cx') || '0') + offsetX))\n      clone.setAttribute('cy', String(parseFloat(target.getAttribute('cy') || '0') + offsetY))\n      clone.setAttribute('r', target.getAttribute('r') || '0')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGEllipseElement) {\n      const clone = document.createElementNS(ns, 'ellipse')\n      clone.setAttribute('cx', String(parseFloat(target.getAttribute('cx') || '0') + offsetX))\n      clone.setAttribute('cy', String(parseFloat(target.getAttribute('cy') || '0') + offsetY))\n      clone.setAttribute('rx', target.getAttribute('rx') || '0')\n      clone.setAttribute('ry', target.getAttribute('ry') || '0')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'white')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGPolylineElement) {\n      const clone = document.createElementNS(ns, 'polyline')\n      const pointsAttr = target.getAttribute('points') || ''\n      const points = pointsAttr\n        .trim()\n        .split(/\\s+/)\n        .map((pair) => {\n          const [px, py] = pair.split(',').map(Number)\n          if (Number.isNaN(px) || Number.isNaN(py)) return null\n          return `${px + offsetX},${py + offsetY}`\n        })\n        .filter(Boolean)\n        .join(' ')\n      clone.setAttribute('points', points)\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'none')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGPolygonElement) {\n      const clone = document.createElementNS(ns, 'polygon')\n      const pointsAttr = target.getAttribute('points') || ''\n      const points = pointsAttr\n        .trim()\n        .split(/\\s+/)\n        .map((pair) => {\n          const [px, py] = pair.split(',').map(Number)\n          if (Number.isNaN(px) || Number.isNaN(py)) return null\n          return `${px + offsetX},${py + offsetY}`\n        })\n        .filter(Boolean)\n        .join(' ')\n      clone.setAttribute('points', points)\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'none')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGPathElement) {\n      const clone = document.createElementNS(ns, 'path')\n      clone.setAttribute('d', target.getAttribute('d') || '')\n      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))\n      clone.setAttribute('fill', target.getAttribute('fill') || 'none')\n      canvas.appendChild(clone)\n    } else if (target instanceof SVGTextElement) {\n      const clone = document.createElementNS(ns, 'text')\n      clone.setAttribute('x', String(parseFloat(target.getAttribute('x') || '0') + offsetX))\n      clone.setAttribute('y', String(parseFloat(target.getAttribute('y') || '0') + offsetY))\n      clone.setAttribute('fill', target.getAttribute('fill') || toolkit.color)\n      clone.setAttribute('font-size', target.getAttribute('font-size') || '16')\n      clone.textContent = target.textContent\n      canvas.appendChild(clone)\n    }\n  }\n\n  canvas.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    drawing = true\n    const { x, y } = getMousePosition(evt)\n    startPoint = { x, y }\n\n    if (toolkit.operation === 'line') {\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(x))\n      line.setAttribute('y1', String(y))\n      line.setAttribute('x2', String(x))\n      line.setAttribute('y2', String(y))\n      line.setAttribute('stroke', toolkit.color)\n      line.setAttribute('stroke-width', String(toolkit.lineWidth))\n      line.setAttribute('stroke-linecap', 'round')\n\n      canvas.appendChild(line)\n      currentLine = line\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'rect') {\n      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      rectEl.setAttribute('x', String(x))\n      rectEl.setAttribute('y', String(y))\n      rectEl.setAttribute('width', '0')\n      rectEl.setAttribute('height', '0')\n      rectEl.setAttribute('stroke', toolkit.color)\n      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      rectEl.setAttribute('fill', 'white')\n\n      canvas.appendChild(rectEl)\n      currentRect = rectEl\n      currentLine = null\n      currentCircle = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'circle') {\n      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      circleEl.setAttribute('cx', String(x))\n      circleEl.setAttribute('cy', String(y))\n      circleEl.setAttribute('r', '0')\n      circleEl.setAttribute('stroke', toolkit.color)\n      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      circleEl.setAttribute('fill', 'white')\n\n      canvas.appendChild(circleEl)\n      currentCircle = circleEl\n      currentLine = null\n      currentRect = null\n      currentEllipse = null\n    } else if (toolkit.operation === 'ellipse') {\n      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      ellipseEl.setAttribute('cx', String(x))\n      ellipseEl.setAttribute('cy', String(y))\n      ellipseEl.setAttribute('rx', '0')\n      ellipseEl.setAttribute('ry', '0')\n      ellipseEl.setAttribute('stroke', toolkit.color)\n      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))\n      ellipseEl.setAttribute('fill', 'white')\n\n      canvas.appendChild(ellipseEl)\n      currentEllipse = ellipseEl\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n    }\n  })\n\n  canvas.addEventListener('mousemove', (evt) => {\n    if (!drawing) return\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n      let height = Math.abs(y - startPoint.y)\n\n      if (width < toolkit.lineWidth) width = toolkit.lineWidth\n      if (height < toolkit.lineWidth) height = toolkit.lineWidth\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n      let height = Math.abs(y - startPoint.y)\n\n      if (width < toolkit.lineWidth) width = toolkit.lineWidth\n      if (height < toolkit.lineWidth) height = toolkit.lineWidth\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = Math.max(width, toolkit.lineWidth) / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n      let height = Math.abs(y - startPoint.y)\n\n      if (width < toolkit.lineWidth) width = toolkit.lineWidth\n      if (height < toolkit.lineWidth) height = toolkit.lineWidth\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = Math.max(width / 2, toolkit.lineWidth / 2)\n      const radiusY = Math.max(height / 2, toolkit.lineWidth / 2)\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n    }\n  })\n\n  const finishDrawing = (evt) => {\n    if (!drawing) {\n      drawing = false\n      currentLine = null\n      currentRect = null\n      currentCircle = null\n      currentEllipse = null\n      return\n    }\n\n    const { x, y } = getMousePosition(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n\n      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      let dx = x2 - x1\n      let dy = y2 - y1\n      const length = Math.hypot(dx, dy)\n\n      if (length < toolkit.lineWidth && length > 0) {\n        const scale = toolkit.lineWidth / length\n        dx *= scale\n        dy *= scale\n        currentLine.setAttribute('x2', String(x1 + dx))\n        currentLine.setAttribute('y2', String(y1 + dy))\n      }\n\n      const finalX1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const finalY1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const finalX2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const finalY2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      if (finalX1 === finalX2 && finalY1 === finalY2) {\n        canvas.removeChild(currentLine)\n      }\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n      let height = Math.abs(y - startPoint.y)\n\n      if (width < toolkit.lineWidth) width = toolkit.lineWidth\n      if (height < toolkit.lineWidth) height = toolkit.lineWidth\n\n      currentRect.setAttribute('x', String(rectX))\n      currentRect.setAttribute('y', String(rectY))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentRect)\n      }\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n      let height = Math.abs(y - startPoint.y)\n\n      if (width < toolkit.lineWidth) width = toolkit.lineWidth\n      if (height < toolkit.lineWidth) height = toolkit.lineWidth\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radius = Math.max(width, toolkit.lineWidth) / 2\n\n      currentCircle.setAttribute('cx', String(centerX))\n      currentCircle.setAttribute('cy', String(centerY))\n      currentCircle.setAttribute('r', String(radius))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentCircle)\n      }\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const rectX = Math.min(startPoint.x, x)\n      const rectY = Math.min(startPoint.y, y)\n      let width = Math.abs(x - startPoint.x)\n      let height = Math.abs(y - startPoint.y)\n\n      if (width < toolkit.lineWidth) width = toolkit.lineWidth\n      if (height < toolkit.lineWidth) height = toolkit.lineWidth\n\n      const centerX = rectX + width / 2\n      const centerY = rectY + height / 2\n      const radiusX = Math.max(width / 2, toolkit.lineWidth / 2)\n      const radiusY = Math.max(height / 2, toolkit.lineWidth / 2)\n\n      currentEllipse.setAttribute('cx', String(centerX))\n      currentEllipse.setAttribute('cy', String(centerY))\n      currentEllipse.setAttribute('rx', String(radiusX))\n      currentEllipse.setAttribute('ry', String(radiusY))\n\n      if (width === 0 && height === 0) {\n        canvas.removeChild(currentEllipse)\n      }\n    }\n\n    drawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  canvas.addEventListener('mouseup', finishDrawing)\n  canvas.addEventListener('mouseleave', (evt) => {\n    if (!drawing) return\n    finishDrawing(evt)\n  })\n\n  canvas.addEventListener('click', (evt) => {\n    const target = evt.target\n    if (!(target instanceof SVGElement) || target === canvas) return\n\n    if (toolkit.operation === 'delete') {\n      target.remove()\n    } else if (toolkit.operation === 'fill') {\n      if (\n        target instanceof SVGRectElement ||\n        target instanceof SVGCircleElement ||\n        target instanceof SVGEllipseElement ||\n        target instanceof SVGPolygonElement ||\n        target instanceof SVGPathElement\n      ) {\n        target.setAttribute('fill', toolkit.color)\n      } else if (target instanceof SVGLineElement || target instanceof SVGPolylineElement) {\n        target.setAttribute('stroke', toolkit.color)\n      }\n    } else if (toolkit.operation === 'copy') {\n      copyShape(target)\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 42 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:22:1 › create minimal line ───────────────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('.canvas').locator('line')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('line')\n      29 |   await page.mouse.up()\n      30 |\n    > 31 |   await expect(shape).toBeAttached()\n         |                       ^\n      32 |   // await expect(line).toBeVisible() // playwright, height = 0, hidden\n      33 |   await expect(shape).toHaveAttribute('x1', '50')\n      34 |   await expect(shape).toHaveAttribute('y1', '50')\n        at ./task-8.spec.js:31:23\n    Error Context: test-results/task-8-create-minimal-line-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-8.spec.js:22:1 › create minimal line ────────────────────────────────────\n  41 passed (7.3s)"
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
            <input value="line" type="radio" name="operation" checked />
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

  let drawing = false
  /** @type {SVGLineElement | null} */
  let currentLine = null
  /** @type {SVGRectElement | null} */
  let currentRect = null
  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let startPoint = { x: 0, y: 0 }

  const getMousePosition = (evt) => {
    const rect = canvas.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  const offsetX = 20
  const offsetY = 20

  const copyShape = (target) => {
    const ns = 'http://www.w3.org/2000/svg'

    if (target instanceof SVGLineElement) {
      const clone = document.createElementNS(ns, 'line')
      clone.setAttribute('x1', String(parseFloat(target.getAttribute('x1') || '0') + offsetX))
      clone.setAttribute('y1', String(parseFloat(target.getAttribute('y1') || '0') + offsetY))
      clone.setAttribute('x2', String(parseFloat(target.getAttribute('x2') || '0') + offsetX))
      clone.setAttribute('y2', String(parseFloat(target.getAttribute('y2') || '0') + offsetY))
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      const strokeLinecap = target.getAttribute('stroke-linecap')
      if (strokeLinecap) clone.setAttribute('stroke-linecap', strokeLinecap)
      canvas.appendChild(clone)
    } else if (target instanceof SVGRectElement) {
      const clone = document.createElementNS(ns, 'rect')
      clone.setAttribute('x', String(parseFloat(target.getAttribute('x') || '0') + offsetX))
      clone.setAttribute('y', String(parseFloat(target.getAttribute('y') || '0') + offsetY))
      clone.setAttribute('width', target.getAttribute('width') || '0')
      clone.setAttribute('height', target.getAttribute('height') || '0')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
      canvas.appendChild(clone)
    } else if (target instanceof SVGCircleElement) {
      const clone = document.createElementNS(ns, 'circle')
      clone.setAttribute('cx', String(parseFloat(target.getAttribute('cx') || '0') + offsetX))
      clone.setAttribute('cy', String(parseFloat(target.getAttribute('cy') || '0') + offsetY))
      clone.setAttribute('r', target.getAttribute('r') || '0')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
      canvas.appendChild(clone)
    } else if (target instanceof SVGEllipseElement) {
      const clone = document.createElementNS(ns, 'ellipse')
      clone.setAttribute('cx', String(parseFloat(target.getAttribute('cx') || '0') + offsetX))
      clone.setAttribute('cy', String(parseFloat(target.getAttribute('cy') || '0') + offsetY))
      clone.setAttribute('rx', target.getAttribute('rx') || '0')
      clone.setAttribute('ry', target.getAttribute('ry') || '0')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'white')
      canvas.appendChild(clone)
    } else if (target instanceof SVGPolylineElement) {
      const clone = document.createElementNS(ns, 'polyline')
      const pointsAttr = target.getAttribute('points') || ''
      const points = pointsAttr
        .trim()
        .split(/\s+/)
        .map((pair) => {
          const [px, py] = pair.split(',').map(Number)
          if (Number.isNaN(px) || Number.isNaN(py)) return null
          return `${px + offsetX},${py + offsetY}`
        })
        .filter(Boolean)
        .join(' ')
      clone.setAttribute('points', points)
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
      canvas.appendChild(clone)
    } else if (target instanceof SVGPolygonElement) {
      const clone = document.createElementNS(ns, 'polygon')
      const pointsAttr = target.getAttribute('points') || ''
      const points = pointsAttr
        .trim()
        .split(/\s+/)
        .map((pair) => {
          const [px, py] = pair.split(',').map(Number)
          if (Number.isNaN(px) || Number.isNaN(py)) return null
          return `${px + offsetX},${py + offsetY}`
        })
        .filter(Boolean)
        .join(' ')
      clone.setAttribute('points', points)
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
      canvas.appendChild(clone)
    } else if (target instanceof SVGPathElement) {
      const clone = document.createElementNS(ns, 'path')
      clone.setAttribute('d', target.getAttribute('d') || '')
      clone.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
      clone.setAttribute('stroke-width', target.getAttribute('stroke-width') || String(toolkit.lineWidth))
      clone.setAttribute('fill', target.getAttribute('fill') || 'none')
      canvas.appendChild(clone)
    } else if (target instanceof SVGTextElement) {
      const clone = document.createElementNS(ns, 'text')
      clone.setAttribute('x', String(parseFloat(target.getAttribute('x') || '0') + offsetX))
      clone.setAttribute('y', String(parseFloat(target.getAttribute('y') || '0') + offsetY))
      clone.setAttribute('fill', target.getAttribute('fill') || toolkit.color)
      clone.setAttribute('font-size', target.getAttribute('font-size') || '16')
      clone.textContent = target.textContent
      canvas.appendChild(clone)
    }
  }

  canvas.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    drawing = true
    const { x, y } = getMousePosition(evt)
    startPoint = { x, y }

    if (toolkit.operation === 'line') {
      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(x))
      line.setAttribute('y1', String(y))
      line.setAttribute('x2', String(x))
      line.setAttribute('y2', String(y))
      line.setAttribute('stroke', toolkit.color)
      line.setAttribute('stroke-width', String(toolkit.lineWidth))
      line.setAttribute('stroke-linecap', 'round')

      canvas.appendChild(line)
      currentLine = line
      currentRect = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'rect') {
      const rectEl = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      rectEl.setAttribute('x', String(x))
      rectEl.setAttribute('y', String(y))
      rectEl.setAttribute('width', '0')
      rectEl.setAttribute('height', '0')
      rectEl.setAttribute('stroke', toolkit.color)
      rectEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      rectEl.setAttribute('fill', 'white')

      canvas.appendChild(rectEl)
      currentRect = rectEl
      currentLine = null
      currentCircle = null
      currentEllipse = null
    } else if (toolkit.operation === 'circle') {
      const circleEl = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      circleEl.setAttribute('cx', String(x))
      circleEl.setAttribute('cy', String(y))
      circleEl.setAttribute('r', '0')
      circleEl.setAttribute('stroke', toolkit.color)
      circleEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      circleEl.setAttribute('fill', 'white')

      canvas.appendChild(circleEl)
      currentCircle = circleEl
      currentLine = null
      currentRect = null
      currentEllipse = null
    } else if (toolkit.operation === 'ellipse') {
      const ellipseEl = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      ellipseEl.setAttribute('cx', String(x))
      ellipseEl.setAttribute('cy', String(y))
      ellipseEl.setAttribute('rx', '0')
      ellipseEl.setAttribute('ry', '0')
      ellipseEl.setAttribute('stroke', toolkit.color)
      ellipseEl.setAttribute('stroke-width', String(toolkit.lineWidth))
      ellipseEl.setAttribute('fill', 'white')

      canvas.appendChild(ellipseEl)
      currentEllipse = ellipseEl
      currentLine = null
      currentRect = null
      currentCircle = null
    }
  })

  canvas.addEventListener('mousemove', (evt) => {
    if (!drawing) return

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = Math.max(width, toolkit.lineWidth) / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = Math.max(width / 2, toolkit.lineWidth / 2)
      const radiusY = Math.max(height / 2, toolkit.lineWidth / 2)

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))
    }
  })

  const finishDrawing = (evt) => {
    if (!drawing) {
      drawing = false
      currentLine = null
      currentRect = null
      currentCircle = null
      currentEllipse = null
      return
    }

    const { x, y } = getMousePosition(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))

      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      let dx = x2 - x1
      let dy = y2 - y1
      const length = Math.hypot(dx, dy)

      if (length === 0) {
        // extend to minimal line width in a default direction (to the right)
        currentLine.setAttribute('x2', String(x1 + toolkit.lineWidth))
        currentLine.setAttribute('y2', String(y1))
      } else if (length < toolkit.lineWidth) {
        const scale = toolkit.lineWidth / length
        dx *= scale
        dy *= scale
        currentLine.setAttribute('x2', String(x1 + dx))
        currentLine.setAttribute('y2', String(y1 + dy))
      }

      const finalX1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const finalY1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const finalX2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const finalY2 = parseFloat(currentLine.getAttribute('y2') || '0')

      if (finalX1 === finalX2 && finalY1 === finalY2) {
        canvas.removeChild(currentLine)
      }
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      currentRect.setAttribute('x', String(rectX))
      currentRect.setAttribute('y', String(rectY))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentRect)
      }
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radius = Math.max(width, toolkit.lineWidth) / 2

      currentCircle.setAttribute('cx', String(centerX))
      currentCircle.setAttribute('cy', String(centerY))
      currentCircle.setAttribute('r', String(radius))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentCircle)
      }
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const rectX = Math.min(startPoint.x, x)
      const rectY = Math.min(startPoint.y, y)
      let width = Math.abs(x - startPoint.x)
      let height = Math.abs(y - startPoint.y)

      if (width < toolkit.lineWidth) width = toolkit.lineWidth
      if (height < toolkit.lineWidth) height = toolkit.lineWidth

      const centerX = rectX + width / 2
      const centerY = rectY + height / 2
      const radiusX = Math.max(width / 2, toolkit.lineWidth / 2)
      const radiusY = Math.max(height / 2, toolkit.lineWidth / 2)

      currentEllipse.setAttribute('cx', String(centerX))
      currentEllipse.setAttribute('cy', String(centerY))
      currentEllipse.setAttribute('rx', String(radiusX))
      currentEllipse.setAttribute('ry', String(radiusY))

      if (width === 0 && height === 0) {
        canvas.removeChild(currentEllipse)
      }
    }

    drawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  canvas.addEventListener('mouseup', finishDrawing)
  canvas.addEventListener('mouseleave', (evt) => {
    if (!drawing) return
    finishDrawing(evt)
  })

  canvas.addEventListener('click', (evt) => {
    const target = evt.target
    if (!(target instanceof SVGElement) || target === canvas) return

    if (toolkit.operation === 'delete') {
      target.remove()
    } else if (toolkit.operation === 'fill') {
      if (
        target instanceof SVGRectElement ||
        target instanceof SVGCircleElement ||
        target instanceof SVGEllipseElement ||
        target instanceof SVGPolygonElement ||
        target instanceof SVGPathElement
      ) {
        target.setAttribute('fill', toolkit.color)
      } else if (target instanceof SVGLineElement || target instanceof SVGPolylineElement) {
        target.setAttribute('stroke', toolkit.color)
      }
    } else if (toolkit.operation === 'copy') {
      copyShape(target)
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
