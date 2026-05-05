# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation !== 'line') return

    isDrawing = true
    const { x, y } = getMousePosition(evt)

    currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    currentLine.setAttribute('x1', x)
    currentLine.setAttribute('y1', y)
    currentLine.setAttribute('x2', x)
    currentLine.setAttribute('y2', y)
    currentLine.setAttribute('stroke', toolkit.color)
    currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
    currentLine.setAttribute('stroke-linecap', 'round')

    svg.appendChild(currentLine)
  }

  const onMouseMove = (evt) => {
    if (!isDrawing || !currentLine) return
    const { x, y } = getMousePosition(evt)
    currentLine.setAttribute('x2', x)
    currentLine.setAttribute('y2', y)
  }

  const onMouseUp = () => {
    if (!isDrawing) return
    isDrawing = false
    currentLine = null
  }

  const onMouseLeave = () => {
    if (!isDrawing) return
    isDrawing = false
    currentLine = null
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
}
```
# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let isDrawing = false\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    const x = evt.clientX - rect.left\n    const y = evt.clientY - rect.top\n    return { x, y }\n  }\n\n  const onMouseDown = (evt) => {\n    if (toolkit.operation !== 'line') return\n\n    isDrawing = true\n    const { x, y } = getMousePosition(evt)\n\n    currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    currentLine.setAttribute('x1', x)\n    currentLine.setAttribute('y1', y)\n    currentLine.setAttribute('x2', x)\n    currentLine.setAttribute('y2', y)\n    currentLine.setAttribute('stroke', toolkit.color)\n    currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())\n    currentLine.setAttribute('stroke-linecap', 'round')\n\n    svg.appendChild(currentLine)\n  }\n\n  const onMouseMove = (evt) => {\n    if (!isDrawing || !currentLine) return\n    const { x, y } = getMousePosition(evt)\n    currentLine.setAttribute('x2', x)\n    currentLine.setAttribute('y2', y)\n  }\n\n  const onMouseUp = () => {\n    if (!isDrawing) return\n    isDrawing = false\n    currentLine = null\n  }\n\n  const onMouseLeave = () => {\n    if (!isDrawing) return\n    isDrawing = false\n    currentLine = null\n  }\n\n  svg.addEventListener('mousedown', onMouseDown)\n  svg.addEventListener('mousemove', onMouseMove)\n  svg.addEventListener('mouseup', onMouseUp)\n  svg.addEventListener('mouseleave', onMouseLeave)\n}\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label line, use mouse in canvas to draw a svg line (line width is '.line-width' value, line color is '.color' value). The line's start point is the point when mouse pressing down and end point is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n✗ Build failed in 11ms\nerror during build:\n[vite:build-html] eval/eval-20260503-c3-v2-gpt51-svg-C3d-S13-javascript-pro-n0/gpt-5.1/task-1-1/index.js (60:1): Unexpected eof\nfile: ./index.js:60:1 (./index.html)\n\n58:   svg.addEventListener('mouseup', onMouseUp)\n59:   svg.addEventListener('mouseleave', onMouseLeave)\n60: }\n     ^\n\n    at getRollupError (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/parseAst.js:401:41)\n    at ParseError.initialise (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:14305:28)\n    at convertNode (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:16209:10)\n    at convertProgram (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:15452:12)\n    at Module.setSource (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:17201:24)\n    at async ModuleLoader.addModuleSource (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:21214:13)\n"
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation !== 'line') return

    isDrawing = true
    const { x, y } = getMousePosition(evt)

    currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    currentLine.setAttribute('x1', String(x))
    currentLine.setAttribute('y1', String(y))
    currentLine.setAttribute('x2', String(x))
    currentLine.setAttribute('y2', String(y))
    currentLine.setAttribute('stroke', toolkit.color)
    currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
    currentLine.setAttribute('stroke-linecap', 'round')

    svg.appendChild(currentLine)
  }

  const onMouseMove = (evt) => {
    if (!isDrawing || !currentLine) return
    const { x, y } = getMousePosition(evt)
    currentLine.setAttribute('x2', String(x))
    currentLine.setAttribute('y2', String(y))
  }

  const stopDrawing = () => {
    if (!isDrawing) return
    isDrawing = false
    currentLine = null
  }

  const onMouseUp = () => {
    stopDrawing()
  }

  const onMouseLeave = () => {
    stopDrawing()
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
})
```
```scss
/index.scss
@use './common/config';
@use './common/Toolkit';
@use './common/Canvas';
```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let isDrawing = false\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    const x = evt.clientX - rect.left\n    const y = evt.clientY - rect.top\n    return { x, y }\n  }\n\n  const onMouseDown = (evt) => {\n    if (toolkit.operation !== 'line') return\n\n    isDrawing = true\n    const { x, y } = getMousePosition(evt)\n\n    currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    currentLine.setAttribute('x1', String(x))\n    currentLine.setAttribute('y1', String(y))\n    currentLine.setAttribute('x2', String(x))\n    currentLine.setAttribute('y2', String(y))\n    currentLine.setAttribute('stroke', toolkit.color)\n    currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())\n    currentLine.setAttribute('stroke-linecap', 'round')\n\n    svg.appendChild(currentLine)\n  }\n\n  const onMouseMove = (evt) => {\n    if (!isDrawing || !currentLine) return\n    const { x, y } = getMousePosition(evt)\n    currentLine.setAttribute('x2', String(x))\n    currentLine.setAttribute('y2', String(y))\n  }\n\n  const stopDrawing = () => {\n    if (!isDrawing) return\n    isDrawing = false\n    currentLine = null\n  }\n\n  const onMouseUp = () => {\n    stopDrawing()\n  }\n\n  const onMouseLeave = () => {\n    stopDrawing()\n  }\n\n  svg.addEventListener('mousedown', onMouseDown)\n  svg.addEventListener('mousemove', onMouseMove)\n  svg.addEventListener('mouseup', onMouseUp)\n  svg.addEventListener('mouseleave', onMouseLeave)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  /** @type {SVGRectElement | null} */
  let currentRect = null
  let rectStartX = 0
  let rectStartY = 0

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', String(x))
      currentLine.setAttribute('y1', String(y))
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      rectStartX = x
      rectStartY = y

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', String(x))
      currentRect.setAttribute('y', String(y))
      currentRect.setAttribute('width', '0')
      currentRect.setAttribute('height', '0')
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentRect.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
    }
  }

  const onMouseMove = (evt) => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      const { x, y } = getMousePosition(evt)
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(rectStartX, x)
      const y1 = Math.min(rectStartY, y)
      const x2 = Math.max(rectStartX, x)
      const y2 = Math.max(rectStartY, y)

      currentRect.setAttribute('x', String(x1))
      currentRect.setAttribute('y', String(y1))
      currentRect.setAttribute('width', String(x2 - x1))
      currentRect.setAttribute('height', String(y2 - y1))
    }
  }

  const stopDrawing = () => {
    if (!isDrawing) return
    isDrawing = false
    currentLine = null
    currentRect = null
  }

  const onMouseUp = () => {
    stopDrawing()
  }

  const onMouseLeave = () => {
    stopDrawing()
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
})
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let isDrawing = false\n\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  let rectStartX = 0\n  let rectStartY = 0\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    const x = evt.clientX - rect.left\n    const y = evt.clientY - rect.top\n    return { x, y }\n  }\n\n  const onMouseDown = (evt) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', String(x))\n      currentLine.setAttribute('y1', String(y))\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      rectStartX = x\n      rectStartY = y\n\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', String(x))\n      currentRect.setAttribute('y', String(y))\n      currentRect.setAttribute('width', '0')\n      currentRect.setAttribute('height', '0')\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n    }\n  }\n\n  const onMouseMove = (evt) => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const { x, y } = getMousePosition(evt)\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(rectStartX, x)\n      const y1 = Math.min(rectStartY, y)\n      const x2 = Math.max(rectStartX, x)\n      const y2 = Math.max(rectStartY, y)\n\n      currentRect.setAttribute('x', String(x1))\n      currentRect.setAttribute('y', String(y1))\n      currentRect.setAttribute('width', String(x2 - x1))\n      currentRect.setAttribute('height', String(y2 - y1))\n    }\n  }\n\n  const stopDrawing = () => {\n    if (!isDrawing) return\n    isDrawing = false\n    currentLine = null\n    currentRect = null\n  }\n\n  const onMouseUp = () => {\n    stopDrawing()\n  }\n\n  const onMouseLeave = () => {\n    stopDrawing()\n  }\n\n  svg.addEventListener('mousedown', onMouseDown)\n  svg.addEventListener('mousemove', onMouseMove)\n  svg.addEventListener('mouseup', onMouseUp)\n  svg.addEventListener('mouseleave', onMouseLeave)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When click label circle, use mouse in canvas to draw a svg circle (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The circle's center is the rect center, radius is the half rect width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  /** @type {SVGRectElement | null} */
  let currentRect = null
  let rectStartX = 0
  let rectStartY = 0

  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  let circleStartX = 0
  let circleStartY = 0

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', String(x))
      currentLine.setAttribute('y1', String(y))
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      rectStartX = x
      rectStartY = y

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', String(x))
      currentRect.setAttribute('y', String(y))
      currentRect.setAttribute('width', '0')
      currentRect.setAttribute('height', '0')
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentRect.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      circleStartX = x
      circleStartY = y

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', String(x))
      currentCircle.setAttribute('cy', String(y))
      currentCircle.setAttribute('r', '0')
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(currentCircle)
    }
  }

  const onMouseMove = (evt) => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      const { x, y } = getMousePosition(evt)
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(rectStartX, x)
      const y1 = Math.min(rectStartY, y)
      const x2 = Math.max(rectStartX, x)
      const y2 = Math.max(rectStartY, y)

      currentRect.setAttribute('x', String(x1))
      currentRect.setAttribute('y', String(y1))
      currentRect.setAttribute('width', String(x2 - x1))
      currentRect.setAttribute('height', String(y2 - y1))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(circleStartX, x)
      const y1 = Math.min(circleStartY, y)
      const x2 = Math.max(circleStartX, x)
      const y2 = Math.max(circleStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const r = (x2 - x1) / 2

      currentCircle.setAttribute('cx', String(cx))
      currentCircle.setAttribute('cy', String(cy))
      currentCircle.setAttribute('r', String(r))
    }
  }

  const stopDrawing = () => {
    if (!isDrawing) return
    isDrawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
  }

  const onMouseUp = () => {
    stopDrawing()
  }

  const onMouseLeave = () => {
    stopDrawing()
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
})
```
# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let isDrawing = false\n\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  let rectStartX = 0\n  let rectStartY = 0\n\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  let circleStartX = 0\n  let circleStartY = 0\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    const x = evt.clientX - rect.left\n    const y = evt.clientY - rect.top\n    return { x, y }\n  }\n\n  const onMouseDown = (evt) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', String(x))\n      currentLine.setAttribute('y1', String(y))\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      rectStartX = x\n      rectStartY = y\n\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', String(x))\n      currentRect.setAttribute('y', String(y))\n      currentRect.setAttribute('width', '0')\n      currentRect.setAttribute('height', '0')\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      circleStartX = x\n      circleStartY = y\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', String(x))\n      currentCircle.setAttribute('cy', String(y))\n      currentCircle.setAttribute('r', '0')\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentCircle)\n    }\n  }\n\n  const onMouseMove = (evt) => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const { x, y } = getMousePosition(evt)\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(rectStartX, x)\n      const y1 = Math.min(rectStartY, y)\n      const x2 = Math.max(rectStartX, x)\n      const y2 = Math.max(rectStartY, y)\n\n      currentRect.setAttribute('x', String(x1))\n      currentRect.setAttribute('y', String(y1))\n      currentRect.setAttribute('width', String(x2 - x1))\n      currentRect.setAttribute('height', String(y2 - y1))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(circleStartX, x)\n      const y1 = Math.min(circleStartY, y)\n      const x2 = Math.max(circleStartX, x)\n      const y2 = Math.max(circleStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const r = (x2 - x1) / 2\n\n      currentCircle.setAttribute('cx', String(cx))\n      currentCircle.setAttribute('cy', String(cy))\n      currentCircle.setAttribute('r', String(r))\n    }\n  }\n\n  const stopDrawing = () => {\n    if (!isDrawing) return\n    isDrawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n  }\n\n  const onMouseUp = () => {\n    stopDrawing()\n  }\n\n  const onMouseLeave = () => {\n    stopDrawing()\n  }\n\n  svg.addEventListener('mousedown', onMouseDown)\n  svg.addEventListener('mousemove', onMouseMove)\n  svg.addEventListener('mouseup', onMouseUp)\n  svg.addEventListener('mouseleave', onMouseLeave)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  /** @type {SVGRectElement | null} */
  let currentRect = null
  let rectStartX = 0
  let rectStartY = 0

  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  let circleStartX = 0
  let circleStartY = 0

  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let ellipseStartX = 0
  let ellipseStartY = 0

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', String(x))
      currentLine.setAttribute('y1', String(y))
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      rectStartX = x
      rectStartY = y

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', String(x))
      currentRect.setAttribute('y', String(y))
      currentRect.setAttribute('width', '0')
      currentRect.setAttribute('height', '0')
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentRect.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      circleStartX = x
      circleStartY = y

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', String(x))
      currentCircle.setAttribute('cy', String(y))
      currentCircle.setAttribute('r', '0')
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      ellipseStartX = x
      ellipseStartY = y

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', String(x))
      currentEllipse.setAttribute('cy', String(y))
      currentEllipse.setAttribute('rx', '0')
      currentEllipse.setAttribute('ry', '0')
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentEllipse.setAttribute('fill', '#ffffff')

      svg.appendChild(currentEllipse)
    }
  }

  const onMouseMove = (evt) => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      const { x, y } = getMousePosition(evt)
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(rectStartX, x)
      const y1 = Math.min(rectStartY, y)
      const x2 = Math.max(rectStartX, x)
      const y2 = Math.max(rectStartY, y)

      currentRect.setAttribute('x', String(x1))
      currentRect.setAttribute('y', String(y1))
      currentRect.setAttribute('width', String(x2 - x1))
      currentRect.setAttribute('height', String(y2 - y1))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(circleStartX, x)
      const y1 = Math.min(circleStartY, y)
      const x2 = Math.max(circleStartX, x)
      const y2 = Math.max(circleStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const r = (x2 - x1) / 2

      currentCircle.setAttribute('cx', String(cx))
      currentCircle.setAttribute('cy', String(cy))
      currentCircle.setAttribute('r', String(r))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(ellipseStartX, x)
      const y1 = Math.min(ellipseStartY, y)
      const x2 = Math.max(ellipseStartX, x)
      const y2 = Math.max(ellipseStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const rx = (x2 - x1) / 2
      const ry = (y2 - y1) / 2

      currentEllipse.setAttribute('cx', String(cx))
      currentEllipse.setAttribute('cy', String(cy))
      currentEllipse.setAttribute('rx', String(rx))
      currentEllipse.setAttribute('ry', String(ry))
    }
  }

  const stopDrawing = () => {
    if (!isDrawing) return
    isDrawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  const onMouseUp = () => {
    stopDrawing()
  }

  const onMouseLeave = () => {
    stopDrawing()
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
})
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let isDrawing = false\n\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  let rectStartX = 0\n  let rectStartY = 0\n\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  let circleStartX = 0\n  let circleStartY = 0\n\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let ellipseStartX = 0\n  let ellipseStartY = 0\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    const x = evt.clientX - rect.left\n    const y = evt.clientY - rect.top\n    return { x, y }\n  }\n\n  const onMouseDown = (evt) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', String(x))\n      currentLine.setAttribute('y1', String(y))\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      rectStartX = x\n      rectStartY = y\n\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', String(x))\n      currentRect.setAttribute('y', String(y))\n      currentRect.setAttribute('width', '0')\n      currentRect.setAttribute('height', '0')\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      circleStartX = x\n      circleStartY = y\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', String(x))\n      currentCircle.setAttribute('cy', String(y))\n      currentCircle.setAttribute('r', '0')\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      ellipseStartX = x\n      ellipseStartY = y\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', String(x))\n      currentEllipse.setAttribute('cy', String(y))\n      currentEllipse.setAttribute('rx', '0')\n      currentEllipse.setAttribute('ry', '0')\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentEllipse.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentEllipse)\n    }\n  }\n\n  const onMouseMove = (evt) => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const { x, y } = getMousePosition(evt)\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(rectStartX, x)\n      const y1 = Math.min(rectStartY, y)\n      const x2 = Math.max(rectStartX, x)\n      const y2 = Math.max(rectStartY, y)\n\n      currentRect.setAttribute('x', String(x1))\n      currentRect.setAttribute('y', String(y1))\n      currentRect.setAttribute('width', String(x2 - x1))\n      currentRect.setAttribute('height', String(y2 - y1))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(circleStartX, x)\n      const y1 = Math.min(circleStartY, y)\n      const x2 = Math.max(circleStartX, x)\n      const y2 = Math.max(circleStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const r = (x2 - x1) / 2\n\n      currentCircle.setAttribute('cx', String(cx))\n      currentCircle.setAttribute('cy', String(cy))\n      currentCircle.setAttribute('r', String(r))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(ellipseStartX, x)\n      const y1 = Math.min(ellipseStartY, y)\n      const x2 = Math.max(ellipseStartX, x)\n      const y2 = Math.max(ellipseStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const rx = (x2 - x1) / 2\n      const ry = (y2 - y1) / 2\n\n      currentEllipse.setAttribute('cx', String(cx))\n      currentEllipse.setAttribute('cy', String(cy))\n      currentEllipse.setAttribute('rx', String(rx))\n      currentEllipse.setAttribute('ry', String(ry))\n    }\n  }\n\n  const stopDrawing = () => {\n    if (!isDrawing) return\n    isDrawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  const onMouseUp = () => {\n    stopDrawing()\n  }\n\n  const onMouseLeave = () => {\n    stopDrawing()\n  }\n\n  svg.addEventListener('mousedown', onMouseDown)\n  svg.addEventListener('mousemove', onMouseMove)\n  svg.addEventListener('mouseup', onMouseUp)\n  svg.addEventListener('mouseleave', onMouseLeave)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  /** @type {SVGRectElement | null} */
  let currentRect = null
  let rectStartX = 0
  let rectStartY = 0

  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  let circleStartX = 0
  let circleStartY = 0

  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let ellipseStartX = 0
  let ellipseStartY = 0

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', String(x))
      currentLine.setAttribute('y1', String(y))
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      rectStartX = x
      rectStartY = y

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', String(x))
      currentRect.setAttribute('y', String(y))
      currentRect.setAttribute('width', '0')
      currentRect.setAttribute('height', '0')
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentRect.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      circleStartX = x
      circleStartY = y

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', String(x))
      currentCircle.setAttribute('cy', String(y))
      currentCircle.setAttribute('r', '0')
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      ellipseStartX = x
      ellipseStartY = y

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', String(x))
      currentEllipse.setAttribute('cy', String(y))
      currentEllipse.setAttribute('rx', '0')
      currentEllipse.setAttribute('ry', '0')
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentEllipse.setAttribute('fill', '#ffffff')

      svg.appendChild(currentEllipse)
    } else if (toolkit.operation === 'delete') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        svg.removeChild(target)
      }
    }
  }

  const onMouseMove = (evt) => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      const { x, y } = getMousePosition(evt)
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(rectStartX, x)
      const y1 = Math.min(rectStartY, y)
      const x2 = Math.max(rectStartX, x)
      const y2 = Math.max(rectStartY, y)

      currentRect.setAttribute('x', String(x1))
      currentRect.setAttribute('y', String(y1))
      currentRect.setAttribute('width', String(x2 - x1))
      currentRect.setAttribute('height', String(y2 - y1))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(circleStartX, x)
      const y1 = Math.min(circleStartY, y)
      const x2 = Math.max(circleStartX, x)
      const y2 = Math.max(circleStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const r = (x2 - x1) / 2

      currentCircle.setAttribute('cx', String(cx))
      currentCircle.setAttribute('cy', String(cy))
      currentCircle.setAttribute('r', String(r))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(ellipseStartX, x)
      const y1 = Math.min(ellipseStartY, y)
      const x2 = Math.max(ellipseStartX, x)
      const y2 = Math.max(ellipseStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const rx = (x2 - x1) / 2
      const ry = (y2 - y1) / 2

      currentEllipse.setAttribute('cx', String(cx))
      currentEllipse.setAttribute('cy', String(cy))
      currentEllipse.setAttribute('rx', String(rx))
      currentEllipse.setAttribute('ry', String(ry))
    }
  }

  const stopDrawing = () => {
    if (!isDrawing) return
    isDrawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  const onMouseUp = () => {
    stopDrawing()
  }

  const onMouseLeave = () => {
    stopDrawing()
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
})
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let isDrawing = false\n\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  let rectStartX = 0\n  let rectStartY = 0\n\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  let circleStartX = 0\n  let circleStartY = 0\n\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let ellipseStartX = 0\n  let ellipseStartY = 0\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    const x = evt.clientX - rect.left\n    const y = evt.clientY - rect.top\n    return { x, y }\n  }\n\n  const onMouseDown = (evt) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', String(x))\n      currentLine.setAttribute('y1', String(y))\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      rectStartX = x\n      rectStartY = y\n\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', String(x))\n      currentRect.setAttribute('y', String(y))\n      currentRect.setAttribute('width', '0')\n      currentRect.setAttribute('height', '0')\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      circleStartX = x\n      circleStartY = y\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', String(x))\n      currentCircle.setAttribute('cy', String(y))\n      currentCircle.setAttribute('r', '0')\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      ellipseStartX = x\n      ellipseStartY = y\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', String(x))\n      currentEllipse.setAttribute('cy', String(y))\n      currentEllipse.setAttribute('rx', '0')\n      currentEllipse.setAttribute('ry', '0')\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentEllipse.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentEllipse)\n    } else if (toolkit.operation === 'delete') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        svg.removeChild(target)\n      }\n    }\n  }\n\n  const onMouseMove = (evt) => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const { x, y } = getMousePosition(evt)\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(rectStartX, x)\n      const y1 = Math.min(rectStartY, y)\n      const x2 = Math.max(rectStartX, x)\n      const y2 = Math.max(rectStartY, y)\n\n      currentRect.setAttribute('x', String(x1))\n      currentRect.setAttribute('y', String(y1))\n      currentRect.setAttribute('width', String(x2 - x1))\n      currentRect.setAttribute('height', String(y2 - y1))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(circleStartX, x)\n      const y1 = Math.min(circleStartY, y)\n      const x2 = Math.max(circleStartX, x)\n      const y2 = Math.max(circleStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const r = (x2 - x1) / 2\n\n      currentCircle.setAttribute('cx', String(cx))\n      currentCircle.setAttribute('cy', String(cy))\n      currentCircle.setAttribute('r', String(r))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(ellipseStartX, x)\n      const y1 = Math.min(ellipseStartY, y)\n      const x2 = Math.max(ellipseStartX, x)\n      const y2 = Math.max(ellipseStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const rx = (x2 - x1) / 2\n      const ry = (y2 - y1) / 2\n\n      currentEllipse.setAttribute('cx', String(cx))\n      currentEllipse.setAttribute('cy', String(cy))\n      currentEllipse.setAttribute('rx', String(rx))\n      currentEllipse.setAttribute('ry', String(ry))\n    }\n  }\n\n  const stopDrawing = () => {\n    if (!isDrawing) return\n    isDrawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  const onMouseUp = () => {\n    stopDrawing()\n  }\n\n  const onMouseLeave = () => {\n    stopDrawing()\n  }\n\n  svg.addEventListener('mousedown', onMouseDown)\n  svg.addEventListener('mousemove', onMouseMove)\n  svg.addEventListener('mouseup', onMouseUp)\n  svg.addEventListener('mouseleave', onMouseLeave)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  /** @type {SVGRectElement | null} */
  let currentRect = null
  let rectStartX = 0
  let rectStartY = 0

  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  let circleStartX = 0
  let circleStartY = 0

  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let ellipseStartX = 0
  let ellipseStartY = 0

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', String(x))
      currentLine.setAttribute('y1', String(y))
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      rectStartX = x
      rectStartY = y

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', String(x))
      currentRect.setAttribute('y', String(y))
      currentRect.setAttribute('width', '0')
      currentRect.setAttribute('height', '0')
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentRect.setAttribute('fill', '#ffffff')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      circleStartX = x
      circleStartY = y

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', String(x))
      currentCircle.setAttribute('cy', String(y))
      currentCircle.setAttribute('r', '0')
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      ellipseStartX = x
      ellipseStartY = y

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', String(x))
      currentEllipse.setAttribute('cy', String(y))
      currentEllipse.setAttribute('rx', '0')
      currentEllipse.setAttribute('ry', '0')
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentEllipse.setAttribute('fill', '#ffffff')

      svg.appendChild(currentEllipse)
    } else if (toolkit.operation === 'delete') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        target.setAttribute('fill', toolkit.color)
      }
    }
  }

  const onMouseMove = (evt) => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      const { x, y } = getMousePosition(evt)
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(rectStartX, x)
      const y1 = Math.min(rectStartY, y)
      const x2 = Math.max(rectStartX, x)
      const y2 = Math.max(rectStartY, y)

      currentRect.setAttribute('x', String(x1))
      currentRect.setAttribute('y', String(y1))
      currentRect.setAttribute('width', String(x2 - x1))
      currentRect.setAttribute('height', String(y2 - y1))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(circleStartX, x)
      const y1 = Math.min(circleStartY, y)
      const x2 = Math.max(circleStartX, x)
      const y2 = Math.max(circleStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const r = (x2 - x1) / 2

      currentCircle.setAttribute('cx', String(cx))
      currentCircle.setAttribute('cy', String(cy))
      currentCircle.setAttribute('r', String(r))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(ellipseStartX, x)
      const y1 = Math.min(ellipseStartY, y)
      const x2 = Math.max(ellipseStartX, x)
      const y2 = Math.max(ellipseStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const rx = (x2 - x1) / 2
      const ry = (y2 - y1) / 2

      currentEllipse.setAttribute('cx', String(cx))
      currentEllipse.setAttribute('cy', String(cy))
      currentEllipse.setAttribute('rx', String(rx))
      currentEllipse.setAttribute('ry', String(ry))
    }
  }

  const stopDrawing = () => {
    if (!isDrawing) return
    isDrawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  const onMouseUp = () => {
    stopDrawing()
  }

  const onMouseLeave = () => {
    stopDrawing()
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
})
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let isDrawing = false\n\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  let rectStartX = 0\n  let rectStartY = 0\n\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  let circleStartX = 0\n  let circleStartY = 0\n\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let ellipseStartX = 0\n  let ellipseStartY = 0\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    const x = evt.clientX - rect.left\n    const y = evt.clientY - rect.top\n    return { x, y }\n  }\n\n  const onMouseDown = (evt) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', String(x))\n      currentLine.setAttribute('y1', String(y))\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      rectStartX = x\n      rectStartY = y\n\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', String(x))\n      currentRect.setAttribute('y', String(y))\n      currentRect.setAttribute('width', '0')\n      currentRect.setAttribute('height', '0')\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      circleStartX = x\n      circleStartY = y\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', String(x))\n      currentCircle.setAttribute('cy', String(y))\n      currentCircle.setAttribute('r', '0')\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      ellipseStartX = x\n      ellipseStartY = y\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', String(x))\n      currentEllipse.setAttribute('cy', String(y))\n      currentEllipse.setAttribute('rx', '0')\n      currentEllipse.setAttribute('ry', '0')\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentEllipse.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(currentEllipse)\n    } else if (toolkit.operation === 'delete') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        svg.removeChild(target)\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        target.setAttribute('fill', toolkit.color)\n      }\n    }\n  }\n\n  const onMouseMove = (evt) => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const { x, y } = getMousePosition(evt)\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(rectStartX, x)\n      const y1 = Math.min(rectStartY, y)\n      const x2 = Math.max(rectStartX, x)\n      const y2 = Math.max(rectStartY, y)\n\n      currentRect.setAttribute('x', String(x1))\n      currentRect.setAttribute('y', String(y1))\n      currentRect.setAttribute('width', String(x2 - x1))\n      currentRect.setAttribute('height', String(y2 - y1))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(circleStartX, x)\n      const y1 = Math.min(circleStartY, y)\n      const x2 = Math.max(circleStartX, x)\n      const y2 = Math.max(circleStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const r = (x2 - x1) / 2\n\n      currentCircle.setAttribute('cx', String(cx))\n      currentCircle.setAttribute('cy', String(cy))\n      currentCircle.setAttribute('r', String(r))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(ellipseStartX, x)\n      const y1 = Math.min(ellipseStartY, y)\n      const x2 = Math.max(ellipseStartX, x)\n      const y2 = Math.max(ellipseStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const rx = (x2 - x1) / 2\n      const ry = (y2 - y1) / 2\n\n      currentEllipse.setAttribute('cx', String(cx))\n      currentEllipse.setAttribute('cy', String(cy))\n      currentEllipse.setAttribute('rx', String(rx))\n      currentEllipse.setAttribute('ry', String(ry))\n    }\n  }\n\n  const stopDrawing = () => {\n    if (!isDrawing) return\n    isDrawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  const onMouseUp = () => {\n    stopDrawing()\n  }\n\n  const onMouseLeave = () => {\n    stopDrawing()\n  }\n\n  svg.addEventListener('mousedown', onMouseDown)\n  svg.addEventListener('mousemove', onMouseMove)\n  svg.addEventListener('mouseup', onMouseUp)\n  svg.addEventListener('mouseleave', onMouseLeave)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 32 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:22:1 › fill rect ─────────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"50\" y=\"50\" width=\"50\" height=\"50\" fill=\"#ffffff\" stroke=\"#000000\" stroke-width=\"9\"></rect>\n          - unexpected value \"#ffffff\"\n      32 |\n      33 |   // Fill\n    > 34 |   await expect(rect).toHaveAttribute('fill', 'white')\n         |                      ^\n      35 |   await page.locator('.fill').click()\n      36 |   await rect.click()\n      37 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:34:22\n    Error Context: test-results/task-6-fill-rect-chromium/error-context.md\n  2) [chromium] › test/task-6.spec.js:41:1 › fill ellipse ──────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse cx=\"75\" cy=\"75\" rx=\"25\" ry=\"25\" fill=\"#ffffff\" stroke=\"#000000\" stroke-width=\"9\"></ellipse>\n          - unexpected value \"#ffffff\"\n      51 |\n      52 |   // Fill\n    > 53 |   await expect(ellipse).toHaveAttribute('fill', 'white')\n         |                         ^\n      54 |   await page.locator('.fill').click()\n      55 |   await ellipse.click()\n      56 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:53:25\n    Error Context: test-results/task-6-fill-ellipse-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-6.spec.js:22:1 › fill rect ──────────────────────────────────────────────\n    [chromium] › test/task-6.spec.js:41:1 › fill ellipse ───────────────────────────────────────────\n  30 passed (7.3s)"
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  /** @type {SVGRectElement | null} */
  let currentRect = null
  let rectStartX = 0
  let rectStartY = 0

  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  let circleStartX = 0
  let circleStartY = 0

  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let ellipseStartX = 0
  let ellipseStartY = 0

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', String(x))
      currentLine.setAttribute('y1', String(y))
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      rectStartX = x
      rectStartY = y

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', String(x))
      currentRect.setAttribute('y', String(y))
      currentRect.setAttribute('width', '0')
      currentRect.setAttribute('height', '0')
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      circleStartX = x
      circleStartY = y

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', String(x))
      currentCircle.setAttribute('cy', String(y))
      currentCircle.setAttribute('r', '0')
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      ellipseStartX = x
      ellipseStartY = y

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', String(x))
      currentEllipse.setAttribute('cy', String(y))
      currentEllipse.setAttribute('rx', '0')
      currentEllipse.setAttribute('ry', '0')
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentEllipse)
    } else if (toolkit.operation === 'delete') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        target.setAttribute('fill', toolkit.color)
      }
    }
  }

  const onMouseMove = (evt) => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      const { x, y } = getMousePosition(evt)
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(rectStartX, x)
      const y1 = Math.min(rectStartY, y)
      const x2 = Math.max(rectStartX, x)
      const y2 = Math.max(rectStartY, y)

      currentRect.setAttribute('x', String(x1))
      currentRect.setAttribute('y', String(y1))
      currentRect.setAttribute('width', String(x2 - x1))
      currentRect.setAttribute('height', String(y2 - y1))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(circleStartX, x)
      const y1 = Math.min(circleStartY, y)
      const x2 = Math.max(circleStartX, x)
      const y2 = Math.max(circleStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const r = (x2 - x1) / 2

      currentCircle.setAttribute('cx', String(cx))
      currentCircle.setAttribute('cy', String(cy))
      currentCircle.setAttribute('r', String(r))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(ellipseStartX, x)
      const y1 = Math.min(ellipseStartY, y)
      const x2 = Math.max(ellipseStartX, x)
      const y2 = Math.max(ellipseStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const rx = (x2 - x1) / 2
      const ry = (y2 - y1) / 2

      currentEllipse.setAttribute('cx', String(cx))
      currentEllipse.setAttribute('cy', String(cy))
      currentEllipse.setAttribute('rx', String(rx))
      currentEllipse.setAttribute('ry', String(ry))
    }
  }

  const stopDrawing = () => {
    if (!isDrawing) return
    isDrawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  const onMouseUp = () => {
    stopDrawing()
  }

  const onMouseLeave = () => {
    stopDrawing()
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let isDrawing = false\n\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  let rectStartX = 0\n  let rectStartY = 0\n\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  let circleStartX = 0\n  let circleStartY = 0\n\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let ellipseStartX = 0\n  let ellipseStartY = 0\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    const x = evt.clientX - rect.left\n    const y = evt.clientY - rect.top\n    return { x, y }\n  }\n\n  const onMouseDown = (evt) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', String(x))\n      currentLine.setAttribute('y1', String(y))\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      rectStartX = x\n      rectStartY = y\n\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', String(x))\n      currentRect.setAttribute('y', String(y))\n      currentRect.setAttribute('width', '0')\n      currentRect.setAttribute('height', '0')\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      circleStartX = x\n      circleStartY = y\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', String(x))\n      currentCircle.setAttribute('cy', String(y))\n      currentCircle.setAttribute('r', '0')\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      ellipseStartX = x\n      ellipseStartY = y\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', String(x))\n      currentEllipse.setAttribute('cy', String(y))\n      currentEllipse.setAttribute('rx', '0')\n      currentEllipse.setAttribute('ry', '0')\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentEllipse)\n    } else if (toolkit.operation === 'delete') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        svg.removeChild(target)\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        target.setAttribute('fill', toolkit.color)\n      }\n    }\n  }\n\n  const onMouseMove = (evt) => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const { x, y } = getMousePosition(evt)\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(rectStartX, x)\n      const y1 = Math.min(rectStartY, y)\n      const x2 = Math.max(rectStartX, x)\n      const y2 = Math.max(rectStartY, y)\n\n      currentRect.setAttribute('x', String(x1))\n      currentRect.setAttribute('y', String(y1))\n      currentRect.setAttribute('width', String(x2 - x1))\n      currentRect.setAttribute('height', String(y2 - y1))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(circleStartX, x)\n      const y1 = Math.min(circleStartY, y)\n      const x2 = Math.max(circleStartX, x)\n      const y2 = Math.max(circleStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const r = (x2 - x1) / 2\n\n      currentCircle.setAttribute('cx', String(cx))\n      currentCircle.setAttribute('cy', String(cy))\n      currentCircle.setAttribute('r', String(r))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(ellipseStartX, x)\n      const y1 = Math.min(ellipseStartY, y)\n      const x2 = Math.max(ellipseStartX, x)\n      const y2 = Math.max(ellipseStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const rx = (x2 - x1) / 2\n      const ry = (y2 - y1) / 2\n\n      currentEllipse.setAttribute('cx', String(cx))\n      currentEllipse.setAttribute('cy', String(cy))\n      currentEllipse.setAttribute('rx', String(rx))\n      currentEllipse.setAttribute('ry', String(ry))\n    }\n  }\n\n  const stopDrawing = () => {\n    if (!isDrawing) return\n    isDrawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  const onMouseUp = () => {\n    stopDrawing()\n  }\n\n  const onMouseLeave = () => {\n    stopDrawing()\n  }\n\n  svg.addEventListener('mousedown', onMouseDown)\n  svg.addEventListener('mousemove', onMouseMove)\n  svg.addEventListener('mouseup', onMouseUp)\n  svg.addEventListener('mouseleave', onMouseLeave)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  /** @type {SVGRectElement | null} */
  let currentRect = null
  let rectStartX = 0
  let rectStartY = 0

  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  let circleStartX = 0
  let circleStartY = 0

  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let ellipseStartX = 0
  let ellipseStartY = 0

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const copyShape = (target) => {
    if (!(target instanceof SVGElement) || target === svg) return

    const tag = target.tagName.toLowerCase()
    const ns = 'http://www.w3.org/2000/svg'
    /** @type {SVGElement | null} */
    let cloned = null

    if (tag === 'line') {
      const x1 = parseFloat(target.getAttribute('x1') || '0')
      const y1 = parseFloat(target.getAttribute('y1') || '0')
      const x2 = parseFloat(target.getAttribute('x2') || '0')
      const y2 = parseFloat(target.getAttribute('y2') || '0')

      const line = document.createElementNS(ns, 'line')
      line.setAttribute('x1', String(x1 + 20))
      line.setAttribute('y1', String(y1 + 20))
      line.setAttribute('x2', String(x2 + 20))
      line.setAttribute('y2', String(y2 + 20))

      Array.from(target.attributes).forEach((attr) => {
        if (['x1', 'y1', 'x2', 'y2'].includes(attr.name)) return
        line.setAttribute(attr.name, attr.value)
      })

      cloned = line
    } else if (tag === 'rect') {
      const x = parseFloat(target.getAttribute('x') || '0')
      const y = parseFloat(target.getAttribute('y') || '0')

      const rect = document.createElementNS(ns, 'rect')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'x') {
          rect.setAttribute('x', String(x + 20))
        } else if (attr.name === 'y') {
          rect.setAttribute('y', String(y + 20))
        } else {
          rect.setAttribute(attr.name, attr.value)
        }
      })

      cloned = rect
    } else if (tag === 'circle') {
      const cx = parseFloat(target.getAttribute('cx') || '0')
      const cy = parseFloat(target.getAttribute('cy') || '0')

      const circle = document.createElementNS(ns, 'circle')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'cx') {
          circle.setAttribute('cx', String(cx + 20))
        } else if (attr.name === 'cy') {
          circle.setAttribute('cy', String(cy + 20))
        } else {
          circle.setAttribute(attr.name, attr.value)
        }
      })

      cloned = circle
    } else if (tag === 'ellipse') {
      const cx = parseFloat(target.getAttribute('cx') || '0')
      const cy = parseFloat(target.getAttribute('cy') || '0')

      const ellipse = document.createElementNS(ns, 'ellipse')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'cx') {
          ellipse.setAttribute('cx', String(cx + 20))
        } else if (attr.name === 'cy') {
          ellipse.setAttribute('cy', String(cy + 20))
        } else {
          ellipse.setAttribute(attr.name, attr.value)
        }
      })

      cloned = ellipse
    } else if (tag === 'polygon' || tag === 'polyline' || tag === 'path') {
      const clone = /** @type {SVGElement} */ (target.cloneNode(true))
      const transform = clone.getAttribute('transform') || ''
      const translate = 'translate(20,20)'
      if (transform.trim()) {
        clone.setAttribute('transform', `${transform} ${translate}`)
      } else {
        clone.setAttribute('transform', translate)
      }
      cloned = clone
    } else if (tag === 'text') {
      const x = parseFloat(target.getAttribute('x') || '0')
      const y = parseFloat(target.getAttribute('y') || '0')

      const text = document.createElementNS(ns, 'text')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'x') {
          text.setAttribute('x', String(x + 20))
        } else if (attr.name === 'y') {
          text.setAttribute('y', String(y + 20))
        } else {
          text.setAttribute(attr.name, attr.value)
        }
      })
      text.textContent = target.textContent
      cloned = text
    } else {
      const clone = /** @type {SVGElement} */ (target.cloneNode(true))
      const transform = clone.getAttribute('transform') || ''
      const translate = 'translate(20,20)'
      if (transform.trim()) {
        clone.setAttribute('transform', `${transform} ${translate}`)
      } else {
        clone.setAttribute('transform', translate)
      }
      cloned = clone
    }

    if (cloned) {
      svg.appendChild(cloned)
    }
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', String(x))
      currentLine.setAttribute('y1', String(y))
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      rectStartX = x
      rectStartY = y

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', String(x))
      currentRect.setAttribute('y', String(y))
      currentRect.setAttribute('width', '0')
      currentRect.setAttribute('height', '0')
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      circleStartX = x
      circleStartY = y

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', String(x))
      currentCircle.setAttribute('cy', String(y))
      currentCircle.setAttribute('r', '0')
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      ellipseStartX = x
      ellipseStartY = y

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', String(x))
      currentEllipse.setAttribute('cy', String(y))
      currentEllipse.setAttribute('rx', '0')
      currentEllipse.setAttribute('ry', '0')
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentEllipse)
    } else if (toolkit.operation === 'delete') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        target.setAttribute('fill', toolkit.color)
      }
    } else if (toolkit.operation === 'copy') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        copyShape(target)
      }
    }
  }

  const onMouseMove = (evt) => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      const { x, y } = getMousePosition(evt)
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(rectStartX, x)
      const y1 = Math.min(rectStartY, y)
      const x2 = Math.max(rectStartX, x)
      const y2 = Math.max(rectStartY, y)

      currentRect.setAttribute('x', String(x1))
      currentRect.setAttribute('y', String(y1))
      currentRect.setAttribute('width', String(x2 - x1))
      currentRect.setAttribute('height', String(y2 - y1))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(circleStartX, x)
      const y1 = Math.min(circleStartY, y)
      const x2 = Math.max(circleStartX, x)
      const y2 = Math.max(circleStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const r = (x2 - x1) / 2

      currentCircle.setAttribute('cx', String(cx))
      currentCircle.setAttribute('cy', String(cy))
      currentCircle.setAttribute('r', String(r))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(ellipseStartX, x)
      const y1 = Math.min(ellipseStartY, y)
      const x2 = Math.max(ellipseStartX, x)
      const y2 = Math.max(ellipseStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const rx = (x2 - x1) / 2
      const ry = (y2 - y1) / 2

      currentEllipse.setAttribute('cx', String(cx))
      currentEllipse.setAttribute('cy', String(cy))
      currentEllipse.setAttribute('rx', String(rx))
      currentEllipse.setAttribute('ry', String(ry))
    }
  }

  const stopDrawing = () => {
    if (!isDrawing) return
    isDrawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  const onMouseUp = () => {
    stopDrawing()
  }

  const onMouseLeave = () => {
    stopDrawing()
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
})
```
# task-8 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let isDrawing = false\n\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  let rectStartX = 0\n  let rectStartY = 0\n\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  let circleStartX = 0\n  let circleStartY = 0\n\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let ellipseStartX = 0\n  let ellipseStartY = 0\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    const x = evt.clientX - rect.left\n    const y = evt.clientY - rect.top\n    return { x, y }\n  }\n\n  const copyShape = (target) => {\n    if (!(target instanceof SVGElement) || target === svg) return\n\n    const tag = target.tagName.toLowerCase()\n    const ns = 'http://www.w3.org/2000/svg'\n    /** @type {SVGElement | null} */\n    let cloned = null\n\n    if (tag === 'line') {\n      const x1 = parseFloat(target.getAttribute('x1') || '0')\n      const y1 = parseFloat(target.getAttribute('y1') || '0')\n      const x2 = parseFloat(target.getAttribute('x2') || '0')\n      const y2 = parseFloat(target.getAttribute('y2') || '0')\n\n      const line = document.createElementNS(ns, 'line')\n      line.setAttribute('x1', String(x1 + 20))\n      line.setAttribute('y1', String(y1 + 20))\n      line.setAttribute('x2', String(x2 + 20))\n      line.setAttribute('y2', String(y2 + 20))\n\n      Array.from(target.attributes).forEach((attr) => {\n        if (['x1', 'y1', 'x2', 'y2'].includes(attr.name)) return\n        line.setAttribute(attr.name, attr.value)\n      })\n\n      cloned = line\n    } else if (tag === 'rect') {\n      const x = parseFloat(target.getAttribute('x') || '0')\n      const y = parseFloat(target.getAttribute('y') || '0')\n\n      const rect = document.createElementNS(ns, 'rect')\n      Array.from(target.attributes).forEach((attr) => {\n        if (attr.name === 'x') {\n          rect.setAttribute('x', String(x + 20))\n        } else if (attr.name === 'y') {\n          rect.setAttribute('y', String(y + 20))\n        } else {\n          rect.setAttribute(attr.name, attr.value)\n        }\n      })\n\n      cloned = rect\n    } else if (tag === 'circle') {\n      const cx = parseFloat(target.getAttribute('cx') || '0')\n      const cy = parseFloat(target.getAttribute('cy') || '0')\n\n      const circle = document.createElementNS(ns, 'circle')\n      Array.from(target.attributes).forEach((attr) => {\n        if (attr.name === 'cx') {\n          circle.setAttribute('cx', String(cx + 20))\n        } else if (attr.name === 'cy') {\n          circle.setAttribute('cy', String(cy + 20))\n        } else {\n          circle.setAttribute(attr.name, attr.value)\n        }\n      })\n\n      cloned = circle\n    } else if (tag === 'ellipse') {\n      const cx = parseFloat(target.getAttribute('cx') || '0')\n      const cy = parseFloat(target.getAttribute('cy') || '0')\n\n      const ellipse = document.createElementNS(ns, 'ellipse')\n      Array.from(target.attributes).forEach((attr) => {\n        if (attr.name === 'cx') {\n          ellipse.setAttribute('cx', String(cx + 20))\n        } else if (attr.name === 'cy') {\n          ellipse.setAttribute('cy', String(cy + 20))\n        } else {\n          ellipse.setAttribute(attr.name, attr.value)\n        }\n      })\n\n      cloned = ellipse\n    } else if (tag === 'polygon' || tag === 'polyline' || tag === 'path') {\n      const clone = /** @type {SVGElement} */ (target.cloneNode(true))\n      const transform = clone.getAttribute('transform') || ''\n      const translate = 'translate(20,20)'\n      if (transform.trim()) {\n        clone.setAttribute('transform', `${transform} ${translate}`)\n      } else {\n        clone.setAttribute('transform', translate)\n      }\n      cloned = clone\n    } else if (tag === 'text') {\n      const x = parseFloat(target.getAttribute('x') || '0')\n      const y = parseFloat(target.getAttribute('y') || '0')\n\n      const text = document.createElementNS(ns, 'text')\n      Array.from(target.attributes).forEach((attr) => {\n        if (attr.name === 'x') {\n          text.setAttribute('x', String(x + 20))\n        } else if (attr.name === 'y') {\n          text.setAttribute('y', String(y + 20))\n        } else {\n          text.setAttribute(attr.name, attr.value)\n        }\n      })\n      text.textContent = target.textContent\n      cloned = text\n    } else {\n      const clone = /** @type {SVGElement} */ (target.cloneNode(true))\n      const transform = clone.getAttribute('transform') || ''\n      const translate = 'translate(20,20)'\n      if (transform.trim()) {\n        clone.setAttribute('transform', `${transform} ${translate}`)\n      } else {\n        clone.setAttribute('transform', translate)\n      }\n      cloned = clone\n    }\n\n    if (cloned) {\n      svg.appendChild(cloned)\n    }\n  }\n\n  const onMouseDown = (evt) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', String(x))\n      currentLine.setAttribute('y1', String(y))\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      rectStartX = x\n      rectStartY = y\n\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', String(x))\n      currentRect.setAttribute('y', String(y))\n      currentRect.setAttribute('width', '0')\n      currentRect.setAttribute('height', '0')\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      circleStartX = x\n      circleStartY = y\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', String(x))\n      currentCircle.setAttribute('cy', String(y))\n      currentCircle.setAttribute('r', '0')\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      ellipseStartX = x\n      ellipseStartY = y\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', String(x))\n      currentEllipse.setAttribute('cy', String(y))\n      currentEllipse.setAttribute('rx', '0')\n      currentEllipse.setAttribute('ry', '0')\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentEllipse)\n    } else if (toolkit.operation === 'delete') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        svg.removeChild(target)\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        target.setAttribute('fill', toolkit.color)\n      }\n    } else if (toolkit.operation === 'copy') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        copyShape(target)\n      }\n    }\n  }\n\n  const onMouseMove = (evt) => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const { x, y } = getMousePosition(evt)\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(rectStartX, x)\n      const y1 = Math.min(rectStartY, y)\n      const x2 = Math.max(rectStartX, x)\n      const y2 = Math.max(rectStartY, y)\n\n      currentRect.setAttribute('x', String(x1))\n      currentRect.setAttribute('y', String(y1))\n      currentRect.setAttribute('width', String(x2 - x1))\n      currentRect.setAttribute('height', String(y2 - y1))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(circleStartX, x)\n      const y1 = Math.min(circleStartY, y)\n      const x2 = Math.max(circleStartX, x)\n      const y2 = Math.max(circleStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const r = (x2 - x1) / 2\n\n      currentCircle.setAttribute('cx', String(cx))\n      currentCircle.setAttribute('cy', String(cy))\n      currentCircle.setAttribute('r', String(r))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(ellipseStartX, x)\n      const y1 = Math.min(ellipseStartY, y)\n      const x2 = Math.max(ellipseStartX, x)\n      const y2 = Math.max(ellipseStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const rx = (x2 - x1) / 2\n      const ry = (y2 - y1) / 2\n\n      currentEllipse.setAttribute('cx', String(cx))\n      currentEllipse.setAttribute('cy', String(cy))\n      currentEllipse.setAttribute('rx', String(rx))\n      currentEllipse.setAttribute('ry', String(ry))\n    }\n  }\n\n  const stopDrawing = () => {\n    if (!isDrawing) return\n    isDrawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  const onMouseUp = () => {\n    stopDrawing()\n  }\n\n  const onMouseLeave = () => {\n    stopDrawing()\n  }\n\n  svg.addEventListener('mousedown', onMouseDown)\n  svg.addEventListener('mousemove', onMouseMove)\n  svg.addEventListener('mouseup', onMouseUp)\n  svg.addEventListener('mouseleave', onMouseLeave)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  /** @type {SVGRectElement | null} */
  let currentRect = null
  let rectStartX = 0
  let rectStartY = 0

  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  let circleStartX = 0
  let circleStartY = 0

  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let ellipseStartX = 0
  let ellipseStartY = 0

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const copyShape = (target) => {
    if (!(target instanceof SVGElement) || target === svg) return

    const tag = target.tagName.toLowerCase()
    const ns = 'http://www.w3.org/2000/svg'
    /** @type {SVGElement | null} */
    let cloned = null

    if (tag === 'line') {
      const x1 = parseFloat(target.getAttribute('x1') || '0')
      const y1 = parseFloat(target.getAttribute('y1') || '0')
      const x2 = parseFloat(target.getAttribute('x2') || '0')
      const y2 = parseFloat(target.getAttribute('y2') || '0')

      const line = document.createElementNS(ns, 'line')
      line.setAttribute('x1', String(x1 + 20))
      line.setAttribute('y1', String(y1 + 20))
      line.setAttribute('x2', String(x2 + 20))
      line.setAttribute('y2', String(y2 + 20))

      Array.from(target.attributes).forEach((attr) => {
        if (['x1', 'y1', 'x2', 'y2'].includes(attr.name)) return
        line.setAttribute(attr.name, attr.value)
      })

      cloned = line
    } else if (tag === 'rect') {
      const x = parseFloat(target.getAttribute('x') || '0')
      const y = parseFloat(target.getAttribute('y') || '0')

      const rect = document.createElementNS(ns, 'rect')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'x') {
          rect.setAttribute('x', String(x + 20))
        } else if (attr.name === 'y') {
          rect.setAttribute('y', String(y + 20))
        } else {
          rect.setAttribute(attr.name, attr.value)
        }
      })

      cloned = rect
    } else if (tag === 'circle') {
      const cx = parseFloat(target.getAttribute('cx') || '0')
      const cy = parseFloat(target.getAttribute('cy') || '0')

      const circle = document.createElementNS(ns, 'circle')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'cx') {
          circle.setAttribute('cx', String(cx + 20))
        } else if (attr.name === 'cy') {
          circle.setAttribute('cy', String(cy + 20))
        } else {
          circle.setAttribute(attr.name, attr.value)
        }
      })

      cloned = circle
    } else if (tag === 'ellipse') {
      const cx = parseFloat(target.getAttribute('cx') || '0')
      const cy = parseFloat(target.getAttribute('cy') || '0')

      const ellipse = document.createElementNS(ns, 'ellipse')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'cx') {
          ellipse.setAttribute('cx', String(cx + 20))
        } else if (attr.name === 'cy') {
          ellipse.setAttribute('cy', String(cy + 20))
        } else {
          ellipse.setAttribute(attr.name, attr.value)
        }
      })

      cloned = ellipse
    } else if (tag === 'polygon' || tag === 'polyline' || tag === 'path') {
      const clone = /** @type {SVGElement} */ (target.cloneNode(true))
      const transform = clone.getAttribute('transform') || ''
      const translate = 'translate(20,20)'
      if (transform.trim()) {
        clone.setAttribute('transform', `${transform} ${translate}`)
      } else {
        clone.setAttribute('transform', translate)
      }
      cloned = clone
    } else if (tag === 'text') {
      const x = parseFloat(target.getAttribute('x') || '0')
      const y = parseFloat(target.getAttribute('y') || '0')

      const text = document.createElementNS(ns, 'text')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'x') {
          text.setAttribute('x', String(x + 20))
        } else if (attr.name === 'y') {
          text.setAttribute('y', String(y + 20))
        } else {
          text.setAttribute(attr.name, attr.value)
        }
      })
      text.textContent = target.textContent
      cloned = text
    } else {
      const clone = /** @type {SVGElement} */ (target.cloneNode(true))
      const transform = clone.getAttribute('transform') || ''
      const translate = 'translate(20,20)'
      if (transform.trim()) {
        clone.setAttribute('transform', `${transform} ${translate}`)
      } else {
        clone.setAttribute('transform', translate)
      }
      cloned = clone
    }

    if (cloned) {
      svg.appendChild(cloned)
    }
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', String(x))
      currentLine.setAttribute('y1', String(y))
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      rectStartX = x
      rectStartY = y

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', String(x))
      currentRect.setAttribute('y', String(y))
      currentRect.setAttribute('width', '0')
      currentRect.setAttribute('height', '0')
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      circleStartX = x
      circleStartY = y

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', String(x))
      currentCircle.setAttribute('cy', String(y))
      currentCircle.setAttribute('r', '0')
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      ellipseStartX = x
      ellipseStartY = y

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', String(x))
      currentEllipse.setAttribute('cy', String(y))
      currentEllipse.setAttribute('rx', '0')
      currentEllipse.setAttribute('ry', '0')
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentEllipse)
    } else if (toolkit.operation === 'delete') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        target.setAttribute('fill', toolkit.color)
      }
    } else if (toolkit.operation === 'copy') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        copyShape(target)
      }
    }
  }

  const onMouseMove = (evt) => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      const { x, y } = getMousePosition(evt)
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(rectStartX, x)
      const y1 = Math.min(rectStartY, y)
      const x2 = Math.max(rectStartX, x)
      const y2 = Math.max(rectStartY, y)

      let width = x2 - x1
      let height = y2 - y1
      const minSize = toolkit.lineWidth

      if (width < minSize) {
        width = minSize
      }
      if (height < minSize) {
        height = minSize
      }

      currentRect.setAttribute('x', String(x1))
      currentRect.setAttribute('y', String(y1))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(circleStartX, x)
      const y1 = Math.min(circleStartY, y)
      const x2 = Math.max(circleStartX, x)
      const y2 = Math.max(circleStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const r = (x2 - x1) / 2

      currentCircle.setAttribute('cx', String(cx))
      currentCircle.setAttribute('cy', String(cy))
      currentCircle.setAttribute('r', String(r))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(ellipseStartX, x)
      const y1 = Math.min(ellipseStartY, y)
      const x2 = Math.max(ellipseStartX, x)
      const y2 = Math.max(ellipseStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const rx = (x2 - x1) / 2
      const ry = (y2 - y1) / 2

      currentEllipse.setAttribute('cx', String(cx))
      currentEllipse.setAttribute('cy', String(cy))
      currentEllipse.setAttribute('rx', String(rx))
      currentEllipse.setAttribute('ry', String(ry))
    }
  }

  const stopDrawing = () => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')
      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')
      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')
      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')

      const dx = x2 - x1
      const dy = y2 - y1
      const length = Math.hypot(dx, dy)
      const minLength = toolkit.lineWidth

      if (length < minLength && length > 0) {
        const scale = minLength / length
        const newX2 = x1 + dx * scale
        const newY2 = y1 + dy * scale
        currentLine.setAttribute('x2', String(newX2))
        currentLine.setAttribute('y2', String(newY2))
      }
    }

    if (toolkit.operation === 'rect' && currentRect) {
      const width = parseFloat(currentRect.getAttribute('width') || '0')
      const height = parseFloat(currentRect.getAttribute('height') || '0')
      const minSize = toolkit.lineWidth

      let newWidth = width
      let newHeight = height

      if (newWidth < minSize) {
        newWidth = minSize
      }
      if (newHeight < minSize) {
        newHeight = minSize
      }

      currentRect.setAttribute('width', String(newWidth))
      currentRect.setAttribute('height', String(newHeight))
    }

    isDrawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  const onMouseUp = () => {
    stopDrawing()
  }

  const onMouseLeave = () => {
    stopDrawing()
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
})
```
# task-8 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\n\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints (Positive Rules)\n\n\n\n### MUST DO\n### MUST NOT DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n## Output Templates\n\n\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  /** @type {SVGLineElement | null} */\n  let currentLine = null\n  let isDrawing = false\n\n  /** @type {SVGRectElement | null} */\n  let currentRect = null\n  let rectStartX = 0\n  let rectStartY = 0\n\n  /** @type {SVGCircleElement | null} */\n  let currentCircle = null\n  let circleStartX = 0\n  let circleStartY = 0\n\n  /** @type {SVGEllipseElement | null} */\n  let currentEllipse = null\n  let ellipseStartX = 0\n  let ellipseStartY = 0\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    const x = evt.clientX - rect.left\n    const y = evt.clientY - rect.top\n    return { x, y }\n  }\n\n  const copyShape = (target) => {\n    if (!(target instanceof SVGElement) || target === svg) return\n\n    const tag = target.tagName.toLowerCase()\n    const ns = 'http://www.w3.org/2000/svg'\n    /** @type {SVGElement | null} */\n    let cloned = null\n\n    if (tag === 'line') {\n      const x1 = parseFloat(target.getAttribute('x1') || '0')\n      const y1 = parseFloat(target.getAttribute('y1') || '0')\n      const x2 = parseFloat(target.getAttribute('x2') || '0')\n      const y2 = parseFloat(target.getAttribute('y2') || '0')\n\n      const line = document.createElementNS(ns, 'line')\n      line.setAttribute('x1', String(x1 + 20))\n      line.setAttribute('y1', String(y1 + 20))\n      line.setAttribute('x2', String(x2 + 20))\n      line.setAttribute('y2', String(y2 + 20))\n\n      Array.from(target.attributes).forEach((attr) => {\n        if (['x1', 'y1', 'x2', 'y2'].includes(attr.name)) return\n        line.setAttribute(attr.name, attr.value)\n      })\n\n      cloned = line\n    } else if (tag === 'rect') {\n      const x = parseFloat(target.getAttribute('x') || '0')\n      const y = parseFloat(target.getAttribute('y') || '0')\n\n      const rect = document.createElementNS(ns, 'rect')\n      Array.from(target.attributes).forEach((attr) => {\n        if (attr.name === 'x') {\n          rect.setAttribute('x', String(x + 20))\n        } else if (attr.name === 'y') {\n          rect.setAttribute('y', String(y + 20))\n        } else {\n          rect.setAttribute(attr.name, attr.value)\n        }\n      })\n\n      cloned = rect\n    } else if (tag === 'circle') {\n      const cx = parseFloat(target.getAttribute('cx') || '0')\n      const cy = parseFloat(target.getAttribute('cy') || '0')\n\n      const circle = document.createElementNS(ns, 'circle')\n      Array.from(target.attributes).forEach((attr) => {\n        if (attr.name === 'cx') {\n          circle.setAttribute('cx', String(cx + 20))\n        } else if (attr.name === 'cy') {\n          circle.setAttribute('cy', String(cy + 20))\n        } else {\n          circle.setAttribute(attr.name, attr.value)\n        }\n      })\n\n      cloned = circle\n    } else if (tag === 'ellipse') {\n      const cx = parseFloat(target.getAttribute('cx') || '0')\n      const cy = parseFloat(target.getAttribute('cy') || '0')\n\n      const ellipse = document.createElementNS(ns, 'ellipse')\n      Array.from(target.attributes).forEach((attr) => {\n        if (attr.name === 'cx') {\n          ellipse.setAttribute('cx', String(cx + 20))\n        } else if (attr.name === 'cy') {\n          ellipse.setAttribute('cy', String(cy + 20))\n        } else {\n          ellipse.setAttribute(attr.name, attr.value)\n        }\n      })\n\n      cloned = ellipse\n    } else if (tag === 'polygon' || tag === 'polyline' || tag === 'path') {\n      const clone = /** @type {SVGElement} */ (target.cloneNode(true))\n      const transform = clone.getAttribute('transform') || ''\n      const translate = 'translate(20,20)'\n      if (transform.trim()) {\n        clone.setAttribute('transform', `${transform} ${translate}`)\n      } else {\n        clone.setAttribute('transform', translate)\n      }\n      cloned = clone\n    } else if (tag === 'text') {\n      const x = parseFloat(target.getAttribute('x') || '0')\n      const y = parseFloat(target.getAttribute('y') || '0')\n\n      const text = document.createElementNS(ns, 'text')\n      Array.from(target.attributes).forEach((attr) => {\n        if (attr.name === 'x') {\n          text.setAttribute('x', String(x + 20))\n        } else if (attr.name === 'y') {\n          text.setAttribute('y', String(y + 20))\n        } else {\n          text.setAttribute(attr.name, attr.value)\n        }\n      })\n      text.textContent = target.textContent\n      cloned = text\n    } else {\n      const clone = /** @type {SVGElement} */ (target.cloneNode(true))\n      const transform = clone.getAttribute('transform') || ''\n      const translate = 'translate(20,20)'\n      if (transform.trim()) {\n        clone.setAttribute('transform', `${transform} ${translate}`)\n      } else {\n        clone.setAttribute('transform', translate)\n      }\n      cloned = clone\n    }\n\n    if (cloned) {\n      svg.appendChild(cloned)\n    }\n  }\n\n  const onMouseDown = (evt) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', String(x))\n      currentLine.setAttribute('y1', String(y))\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      rectStartX = x\n      rectStartY = y\n\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', String(x))\n      currentRect.setAttribute('y', String(y))\n      currentRect.setAttribute('width', '0')\n      currentRect.setAttribute('height', '0')\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      circleStartX = x\n      circleStartY = y\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', String(x))\n      currentCircle.setAttribute('cy', String(y))\n      currentCircle.setAttribute('r', '0')\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      const { x, y } = getMousePosition(evt)\n      ellipseStartX = x\n      ellipseStartY = y\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', String(x))\n      currentEllipse.setAttribute('cy', String(y))\n      currentEllipse.setAttribute('rx', '0')\n      currentEllipse.setAttribute('ry', '0')\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentEllipse)\n    } else if (toolkit.operation === 'delete') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        svg.removeChild(target)\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        target.setAttribute('fill', toolkit.color)\n      }\n    } else if (toolkit.operation === 'copy') {\n      const target = evt.target\n      if (target && target instanceof SVGElement && target !== svg) {\n        copyShape(target)\n      }\n    }\n  }\n\n  const onMouseMove = (evt) => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const { x, y } = getMousePosition(evt)\n      currentLine.setAttribute('x2', String(x))\n      currentLine.setAttribute('y2', String(y))\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(rectStartX, x)\n      const y1 = Math.min(rectStartY, y)\n      const x2 = Math.max(rectStartX, x)\n      const y2 = Math.max(rectStartY, y)\n\n      let width = x2 - x1\n      let height = y2 - y1\n      const minSize = toolkit.lineWidth\n\n      if (width < minSize) {\n        width = minSize\n      }\n      if (height < minSize) {\n        height = minSize\n      }\n\n      currentRect.setAttribute('x', String(x1))\n      currentRect.setAttribute('y', String(y1))\n      currentRect.setAttribute('width', String(width))\n      currentRect.setAttribute('height', String(height))\n    } else if (toolkit.operation === 'circle' && currentCircle) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(circleStartX, x)\n      const y1 = Math.min(circleStartY, y)\n      const x2 = Math.max(circleStartX, x)\n      const y2 = Math.max(circleStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const r = (x2 - x1) / 2\n\n      currentCircle.setAttribute('cx', String(cx))\n      currentCircle.setAttribute('cy', String(cy))\n      currentCircle.setAttribute('r', String(r))\n    } else if (toolkit.operation === 'ellipse' && currentEllipse) {\n      const { x, y } = getMousePosition(evt)\n      const x1 = Math.min(ellipseStartX, x)\n      const y1 = Math.min(ellipseStartY, y)\n      const x2 = Math.max(ellipseStartX, x)\n      const y2 = Math.max(ellipseStartY, y)\n\n      const cx = (x1 + x2) / 2\n      const cy = (y1 + y2) / 2\n      const rx = (x2 - x1) / 2\n      const ry = (y2 - y1) / 2\n\n      currentEllipse.setAttribute('cx', String(cx))\n      currentEllipse.setAttribute('cy', String(cy))\n      currentEllipse.setAttribute('rx', String(rx))\n      currentEllipse.setAttribute('ry', String(ry))\n    }\n  }\n\n  const stopDrawing = () => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const x1 = parseFloat(currentLine.getAttribute('x1') || '0')\n      const y1 = parseFloat(currentLine.getAttribute('y1') || '0')\n      const x2 = parseFloat(currentLine.getAttribute('x2') || '0')\n      const y2 = parseFloat(currentLine.getAttribute('y2') || '0')\n\n      const dx = x2 - x1\n      const dy = y2 - y1\n      const length = Math.hypot(dx, dy)\n      const minLength = toolkit.lineWidth\n\n      if (length < minLength && length > 0) {\n        const scale = minLength / length\n        const newX2 = x1 + dx * scale\n        const newY2 = y1 + dy * scale\n        currentLine.setAttribute('x2', String(newX2))\n        currentLine.setAttribute('y2', String(newY2))\n      }\n    }\n\n    if (toolkit.operation === 'rect' && currentRect) {\n      const width = parseFloat(currentRect.getAttribute('width') || '0')\n      const height = parseFloat(currentRect.getAttribute('height') || '0')\n      const minSize = toolkit.lineWidth\n\n      let newWidth = width\n      let newHeight = height\n\n      if (newWidth < minSize) {\n        newWidth = minSize\n      }\n      if (newHeight < minSize) {\n        newHeight = minSize\n      }\n\n      currentRect.setAttribute('width', String(newWidth))\n      currentRect.setAttribute('height', String(newHeight))\n    }\n\n    isDrawing = false\n    currentLine = null\n    currentRect = null\n    currentCircle = null\n    currentEllipse = null\n  }\n\n  const onMouseUp = () => {\n    stopDrawing()\n  }\n\n  const onMouseLeave = () => {\n    stopDrawing()\n  }\n\n  svg.addEventListener('mousedown', onMouseDown)\n  svg.addEventListener('mousemove', onMouseMove)\n  svg.addEventListener('mouseup', onMouseUp)\n  svg.addEventListener('mouseleave', onMouseLeave)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 42 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:22:1 › create minimal line ───────────────────────────────────\n    Error: expect(received).toBeCloseTo(expected)\n    Expected: 9\n    Received: 0\n    Expected precision:    2\n    Expected difference: < 0.005\n    Received difference:   9\n      35 |\n      36 |   const offset = await getOffsetByLocator(shape)\n    > 37 |   await expect(Math.sqrt(offset.width ** 2 + offset.height ** 2)).toBeCloseTo(9)\n         |                                                                   ^\n      38 | })\n      39 |\n      40 | test('create minimal line 2', async ({ page }) => {\n        at ./task-8.spec.js:37:67\n    Error Context: test-results/task-8-create-minimal-line-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-8.spec.js:22:1 › create minimal line ────────────────────────────────────\n  41 passed (2.5s)"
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

  /** @type {SVGLineElement | null} */
  let currentLine = null
  let isDrawing = false

  /** @type {SVGRectElement | null} */
  let currentRect = null
  let rectStartX = 0
  let rectStartY = 0

  /** @type {SVGCircleElement | null} */
  let currentCircle = null
  let circleStartX = 0
  let circleStartY = 0

  /** @type {SVGEllipseElement | null} */
  let currentEllipse = null
  let ellipseStartX = 0
  let ellipseStartY = 0

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    const x = evt.clientX - rect.left
    const y = evt.clientY - rect.top
    return { x, y }
  }

  const copyShape = (target) => {
    if (!(target instanceof SVGElement) || target === svg) return

    const tag = target.tagName.toLowerCase()
    const ns = 'http://www.w3.org/2000/svg'
    /** @type {SVGElement | null} */
    let cloned = null

    if (tag === 'line') {
      const x1 = parseFloat(target.getAttribute('x1') || '0')
      const y1 = parseFloat(target.getAttribute('y1') || '0')
      const x2 = parseFloat(target.getAttribute('x2') || '0')
      const y2 = parseFloat(target.getAttribute('y2') || '0')

      const line = document.createElementNS(ns, 'line')
      line.setAttribute('x1', String(x1 + 20))
      line.setAttribute('y1', String(y1 + 20))
      line.setAttribute('x2', String(x2 + 20))
      line.setAttribute('y2', String(y2 + 20))

      Array.from(target.attributes).forEach((attr) => {
        if (['x1', 'y1', 'x2', 'y2'].includes(attr.name)) return
        line.setAttribute(attr.name, attr.value)
      })

      cloned = line
    } else if (tag === 'rect') {
      const x = parseFloat(target.getAttribute('x') || '0')
      const y = parseFloat(target.getAttribute('y') || '0')

      const rect = document.createElementNS(ns, 'rect')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'x') {
          rect.setAttribute('x', String(x + 20))
        } else if (attr.name === 'y') {
          rect.setAttribute('y', String(y + 20))
        } else {
          rect.setAttribute(attr.name, attr.value)
        }
      })

      cloned = rect
    } else if (tag === 'circle') {
      const cx = parseFloat(target.getAttribute('cx') || '0')
      const cy = parseFloat(target.getAttribute('cy') || '0')

      const circle = document.createElementNS(ns, 'circle')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'cx') {
          circle.setAttribute('cx', String(cx + 20))
        } else if (attr.name === 'cy') {
          circle.setAttribute('cy', String(cy + 20))
        } else {
          circle.setAttribute(attr.name, attr.value)
        }
      })

      cloned = circle
    } else if (tag === 'ellipse') {
      const cx = parseFloat(target.getAttribute('cx') || '0')
      const cy = parseFloat(target.getAttribute('cy') || '0')

      const ellipse = document.createElementNS(ns, 'ellipse')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'cx') {
          ellipse.setAttribute('cx', String(cx + 20))
        } else if (attr.name === 'cy') {
          ellipse.setAttribute('cy', String(cy + 20))
        } else {
          ellipse.setAttribute(attr.name, attr.value)
        }
      })

      cloned = ellipse
    } else if (tag === 'polygon' || tag === 'polyline' || tag === 'path') {
      const clone = /** @type {SVGElement} */ (target.cloneNode(true))
      const transform = clone.getAttribute('transform') || ''
      const translate = 'translate(20,20)'
      if (transform.trim()) {
        clone.setAttribute('transform', `${transform} ${translate}`)
      } else {
        clone.setAttribute('transform', translate)
      }
      cloned = clone
    } else if (tag === 'text') {
      const x = parseFloat(target.getAttribute('x') || '0')
      const y = parseFloat(target.getAttribute('y') || '0')

      const text = document.createElementNS(ns, 'text')
      Array.from(target.attributes).forEach((attr) => {
        if (attr.name === 'x') {
          text.setAttribute('x', String(x + 20))
        } else if (attr.name === 'y') {
          text.setAttribute('y', String(y + 20))
        } else {
          text.setAttribute(attr.name, attr.value)
        }
      })
      text.textContent = target.textContent
      cloned = text
    } else {
      const clone = /** @type {SVGElement} */ (target.cloneNode(true))
      const transform = clone.getAttribute('transform') || ''
      const translate = 'translate(20,20)'
      if (transform.trim()) {
        clone.setAttribute('transform', `${transform} ${translate}`)
      } else {
        clone.setAttribute('transform', translate)
      }
      cloned = clone
    }

    if (cloned) {
      svg.appendChild(cloned)
    }
  }

  const ensureMinimalLineLength = (lineEl, minLength) => {
    const x1 = parseFloat(lineEl.getAttribute('x1') || '0')
    const y1 = parseFloat(lineEl.getAttribute('y1') || '0')
    const x2 = parseFloat(lineEl.getAttribute('x2') || '0')
    const y2 = parseFloat(lineEl.getAttribute('y2') || '0')

    const dx = x2 - x1
    const dy = y2 - y1
    const length = Math.hypot(dx, dy)

    if (length === 0) {
      const half = minLength / 2
      lineEl.setAttribute('x1', String(x1 - half))
      lineEl.setAttribute('y1', String(y1))
      lineEl.setAttribute('x2', String(x1 + half))
      lineEl.setAttribute('y2', String(y1))
      return
    }

    if (length < minLength) {
      const scale = minLength / length
      const newX2 = x1 + dx * scale
      const newY2 = y1 + dy * scale
      lineEl.setAttribute('x2', String(newX2))
      lineEl.setAttribute('y2', String(newY2))
    }
  }

  const ensureMinimalRectSize = (rectEl, minSize) => {
    const x = parseFloat(rectEl.getAttribute('x') || '0')
    const y = parseFloat(rectEl.getAttribute('y') || '0')
    const width = parseFloat(rectEl.getAttribute('width') || '0')
    const height = parseFloat(rectEl.getAttribute('height') || '0')

    let newWidth = width
    let newHeight = height

    if (newWidth < minSize) {
      newWidth = minSize
    }
    if (newHeight < minSize) {
      newHeight = minSize
    }

    rectEl.setAttribute('x', String(x))
    rectEl.setAttribute('y', String(y))
    rectEl.setAttribute('width', String(newWidth))
    rectEl.setAttribute('height', String(newHeight))
  }

  const onMouseDown = (evt) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)

      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', String(x))
      currentLine.setAttribute('y1', String(y))
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      rectStartX = x
      rectStartY = y

      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', String(x))
      currentRect.setAttribute('y', String(y))
      currentRect.setAttribute('width', '0')
      currentRect.setAttribute('height', '0')
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      circleStartX = x
      circleStartY = y

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', String(x))
      currentCircle.setAttribute('cy', String(y))
      currentCircle.setAttribute('r', '0')
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      const { x, y } = getMousePosition(evt)
      ellipseStartX = x
      ellipseStartY = y

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', String(x))
      currentEllipse.setAttribute('cy', String(y))
      currentEllipse.setAttribute('rx', '0')
      currentEllipse.setAttribute('ry', '0')
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth.toString())
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentEllipse)
    } else if (toolkit.operation === 'delete') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        target.setAttribute('fill', toolkit.color)
      }
    } else if (toolkit.operation === 'copy') {
      const target = evt.target
      if (target && target instanceof SVGElement && target !== svg) {
        copyShape(target)
      }
    }
  }

  const onMouseMove = (evt) => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      const { x, y } = getMousePosition(evt)
      currentLine.setAttribute('x2', String(x))
      currentLine.setAttribute('y2', String(y))
    } else if (toolkit.operation === 'rect' && currentRect) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(rectStartX, x)
      const y1 = Math.min(rectStartY, y)
      const x2 = Math.max(rectStartX, x)
      const y2 = Math.max(rectStartY, y)

      let width = x2 - x1
      let height = y2 - y1
      const minSize = toolkit.lineWidth

      if (width < minSize) {
        width = minSize
      }
      if (height < minSize) {
        height = minSize
      }

      currentRect.setAttribute('x', String(x1))
      currentRect.setAttribute('y', String(y1))
      currentRect.setAttribute('width', String(width))
      currentRect.setAttribute('height', String(height))
    } else if (toolkit.operation === 'circle' && currentCircle) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(circleStartX, x)
      const y1 = Math.min(circleStartY, y)
      const x2 = Math.max(circleStartX, x)
      const y2 = Math.max(circleStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const r = (x2 - x1) / 2

      currentCircle.setAttribute('cx', String(cx))
      currentCircle.setAttribute('cy', String(cy))
      currentCircle.setAttribute('r', String(r))
    } else if (toolkit.operation === 'ellipse' && currentEllipse) {
      const { x, y } = getMousePosition(evt)
      const x1 = Math.min(ellipseStartX, x)
      const y1 = Math.min(ellipseStartY, y)
      const x2 = Math.max(ellipseStartX, x)
      const y2 = Math.max(ellipseStartY, y)

      const cx = (x1 + x2) / 2
      const cy = (y1 + y2) / 2
      const rx = (x2 - x1) / 2
      const ry = (y2 - y1) / 2

      currentEllipse.setAttribute('cx', String(cx))
      currentEllipse.setAttribute('cy', String(cy))
      currentEllipse.setAttribute('rx', String(rx))
      currentEllipse.setAttribute('ry', String(ry))
    }
  }

  const stopDrawing = () => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      ensureMinimalLineLength(currentLine, toolkit.lineWidth)
    }

    if (toolkit.operation === 'rect' && currentRect) {
      ensureMinimalRectSize(currentRect, toolkit.lineWidth)
    }

    isDrawing = false
    currentLine = null
    currentRect = null
    currentCircle = null
    currentEllipse = null
  }

  const onMouseUp = () => {
    stopDrawing()
  }

  const onMouseLeave = () => {
    stopDrawing()
  }

  svg.addEventListener('mousedown', onMouseDown)
  svg.addEventListener('mousemove', onMouseMove)
  svg.addEventListener('mouseup', onMouseUp)
  svg.addEventListener('mouseleave', onMouseLeave)
})
```
```scss
/index.scss
@use './common/config';
@use './common/Toolkit';
@use './common/Canvas';
```
