# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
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
common/Canvas.js
import { Toolkit } from './Toolkit'

export class Canvas {
  /**
   * @param {string} canvasSelector
   * @param {Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    /** @type {SVGSVGElement | null} */
    // @ts-ignore
    this.root = document.querySelector(canvasSelector)
    this.toolkit = toolkit

    /** @type {SVGLineElement | null} */
    this.currentLine = null
    /** @type {{ x: number, y: number } | null} */
    this.startPoint = null

    this.bindEvents()
  }

  bindEvents() {
    if (!this.root) return

    this.root.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation !== 'line') return

      const point = this.getSvgPoint(e)
      this.startPoint = point

      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      line.setAttribute('x1', String(point.x))
      line.setAttribute('y1', String(point.y))
      line.setAttribute('x2', String(point.x))
      line.setAttribute('y2', String(point.y))
      line.setAttribute('stroke', this.toolkit.color)
      line.setAttribute('stroke-width', String(this.toolkit.lineWidth))
      line.setAttribute('stroke-linecap', 'round')

      this.currentLine = line
      this.root.appendChild(line)

      const onMouseMove = (moveEvent) => {
        if (!this.currentLine) return
        const movePoint = this.getSvgPoint(moveEvent)
        this.currentLine.setAttribute('x2', String(movePoint.x))
        this.currentLine.setAttribute('y2', String(movePoint.y))
      }

      const onMouseUp = (upEvent) => {
        document.removeEventListener('mousemove', onMouseMove)
        document.removeEventListener('mouseup', onMouseUp)

        if (!this.currentLine || !this.startPoint) {
          this.currentLine = null
          this.startPoint = null
          return
        }

        const endPoint = this.getSvgPoint(upEvent)
        this.currentLine.setAttribute('x2', String(endPoint.x))
        this.currentLine.setAttribute('y2', String(endPoint.y))

        if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {
          this.root.removeChild(this.currentLine)
        }

        this.currentLine = null
        this.startPoint = null
      }

      document.addEventListener('mousemove', onMouseMove)
      document.addEventListener('mouseup', onMouseUp)
    })
  }

  /**
   * @param {MouseEvent} e
   */
  getSvgPoint(e) {
    if (!this.root) {
      return { x: e.clientX, y: e.clientY }
    }
    const rect = this.root.getBoundingClientRect()
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top,
    }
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
index.js
import { Toolkit } from './common/Toolkit'
import { Canvas } from './common/Canvas'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = new Canvas('.canvas', toolkit)
})

```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { Toolkit } from './Toolkit'\n\nexport class Canvas {\n  /**\n   * @param {string} canvasSelector\n   * @param {Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    /** @type {SVGSVGElement | null} */\n    // @ts-ignore\n    this.root = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n\n    /** @type {SVGLineElement | null} */\n    this.currentLine = null\n    /** @type {{ x: number, y: number } | null} */\n    this.startPoint = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    if (!this.root) return\n\n    this.root.addEventListener('mousedown', (e) => {\n      if (this.toolkit.operation !== 'line') return\n\n      const point = this.getSvgPoint(e)\n      this.startPoint = point\n\n      const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      line.setAttribute('x1', String(point.x))\n      line.setAttribute('y1', String(point.y))\n      line.setAttribute('x2', String(point.x))\n      line.setAttribute('y2', String(point.y))\n      line.setAttribute('stroke', this.toolkit.color)\n      line.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n      line.setAttribute('stroke-linecap', 'round')\n\n      this.currentLine = line\n      this.root.appendChild(line)\n\n      const onMouseMove = (moveEvent) => {\n        if (!this.currentLine) return\n        const movePoint = this.getSvgPoint(moveEvent)\n        this.currentLine.setAttribute('x2', String(movePoint.x))\n        this.currentLine.setAttribute('y2', String(movePoint.y))\n      }\n\n      const onMouseUp = (upEvent) => {\n        document.removeEventListener('mousemove', onMouseMove)\n        document.removeEventListener('mouseup', onMouseUp)\n\n        if (!this.currentLine || !this.startPoint) {\n          this.currentLine = null\n          this.startPoint = null\n          return\n        }\n\n        const endPoint = this.getSvgPoint(upEvent)\n        this.currentLine.setAttribute('x2', String(endPoint.x))\n        this.currentLine.setAttribute('y2', String(endPoint.y))\n\n        if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {\n          this.root.removeChild(this.currentLine)\n        }\n\n        this.currentLine = null\n        this.startPoint = null\n      }\n\n      document.addEventListener('mousemove', onMouseMove)\n      document.addEventListener('mouseup', onMouseUp)\n    })\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  getSvgPoint(e) {\n    if (!this.root) {\n      return { x: e.clientX, y: e.clientY }\n    }\n    const rect = this.root.getBoundingClientRect()\n    return {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top,\n    }\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/Canvas.js
import { Toolkit } from './Toolkit'

export class Canvas {
  /**
   * @param {string} canvasSelector
   * @param {Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    /** @type {SVGSVGElement | null} */
    // @ts-ignore
    this.root = document.querySelector(canvasSelector)
    this.toolkit = toolkit

    /** @type {SVGLineElement | null} */
    this.currentLine = null
    /** @type {{ x: number, y: number } | null} */
    this.startPoint = null

    /** @type {SVGRectElement | null} */
    this.currentRect = null
    /** @type {{ x: number, y: number } | null} */
    this.rectStartPoint = null

    this.bindEvents()
  }

  bindEvents() {
    if (!this.root) return

    this.root.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation === 'line') {
        const point = this.getSvgPoint(e)
        this.startPoint = point

        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
        line.setAttribute('x1', String(point.x))
        line.setAttribute('y1', String(point.y))
        line.setAttribute('x2', String(point.x))
        line.setAttribute('y2', String(point.y))
        line.setAttribute('stroke', this.toolkit.color)
        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        line.setAttribute('stroke-linecap', 'round')

        this.currentLine = line
        this.root.appendChild(line)

        const onMouseMove = (moveEvent) => {
          if (!this.currentLine) return
          const movePoint = this.getSvgPoint(moveEvent)
          this.currentLine.setAttribute('x2', String(movePoint.x))
          this.currentLine.setAttribute('y2', String(movePoint.y))
        }

        const onMouseUp = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMove)
          document.removeEventListener('mouseup', onMouseUp)

          if (!this.currentLine || !this.startPoint) {
            this.currentLine = null
            this.startPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          this.currentLine.setAttribute('x2', String(endPoint.x))
          this.currentLine.setAttribute('y2', String(endPoint.y))

          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {
            this.root.removeChild(this.currentLine)
          }

          this.currentLine = null
          this.startPoint = null
        }

        document.addEventListener('mousemove', onMouseMove)
        document.addEventListener('mouseup', onMouseUp)
      } else if (this.toolkit.operation === 'rect') {
        const point = this.getSvgPoint(e)
        this.rectStartPoint = point

        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
        rect.setAttribute('x', String(point.x))
        rect.setAttribute('y', String(point.y))
        rect.setAttribute('width', '0')
        rect.setAttribute('height', '0')
        rect.setAttribute('stroke', this.toolkit.color)
        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        rect.setAttribute('fill', '#ffffff')

        this.currentRect = rect
        this.root.appendChild(rect)

        const onMouseMoveRect = (moveEvent) => {
          if (!this.currentRect || !this.rectStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)
          const x = Math.min(this.rectStartPoint.x, movePoint.x)
          const y = Math.min(this.rectStartPoint.y, movePoint.y)
          const width = Math.abs(movePoint.x - this.rectStartPoint.x)
          const height = Math.abs(movePoint.y - this.rectStartPoint.y)

          this.currentRect.setAttribute('x', String(x))
          this.currentRect.setAttribute('y', String(y))
          this.currentRect.setAttribute('width', String(width))
          this.currentRect.setAttribute('height', String(height))
        }

        const onMouseUpRect = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveRect)
          document.removeEventListener('mouseup', onMouseUpRect)

          if (!this.currentRect || !this.rectStartPoint) {
            this.currentRect = null
            this.rectStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          const x = Math.min(this.rectStartPoint.x, endPoint.x)
          const y = Math.min(this.rectStartPoint.y, endPoint.y)
          const width = Math.abs(endPoint.x - this.rectStartPoint.x)
          const height = Math.abs(endPoint.y - this.rectStartPoint.y)

          if (width === 0 && height === 0) {
            this.root.removeChild(this.currentRect)
          } else {
            this.currentRect.setAttribute('x', String(x))
            this.currentRect.setAttribute('y', String(y))
            this.currentRect.setAttribute('width', String(width))
            this.currentRect.setAttribute('height', String(height))
          }

          this.currentRect = null
          this.rectStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveRect)
        document.addEventListener('mouseup', onMouseUpRect)
      }
    })
  }

  /**
   * @param {MouseEvent} e
   */
  getSvgPoint(e) {
    if (!this.root) {
      return { x: e.clientX, y: e.clientY }
    }
    const rect = this.root.getBoundingClientRect()
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top,
    }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { Toolkit } from './Toolkit'\n\nexport class Canvas {\n  /**\n   * @param {string} canvasSelector\n   * @param {Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    /** @type {SVGSVGElement | null} */\n    // @ts-ignore\n    this.root = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n\n    /** @type {SVGLineElement | null} */\n    this.currentLine = null\n    /** @type {{ x: number, y: number } | null} */\n    this.startPoint = null\n\n    /** @type {SVGRectElement | null} */\n    this.currentRect = null\n    /** @type {{ x: number, y: number } | null} */\n    this.rectStartPoint = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    if (!this.root) return\n\n    this.root.addEventListener('mousedown', (e) => {\n      if (this.toolkit.operation === 'line') {\n        const point = this.getSvgPoint(e)\n        this.startPoint = point\n\n        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n        line.setAttribute('x1', String(point.x))\n        line.setAttribute('y1', String(point.y))\n        line.setAttribute('x2', String(point.x))\n        line.setAttribute('y2', String(point.y))\n        line.setAttribute('stroke', this.toolkit.color)\n        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        line.setAttribute('stroke-linecap', 'round')\n\n        this.currentLine = line\n        this.root.appendChild(line)\n\n        const onMouseMove = (moveEvent) => {\n          if (!this.currentLine) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          this.currentLine.setAttribute('x2', String(movePoint.x))\n          this.currentLine.setAttribute('y2', String(movePoint.y))\n        }\n\n        const onMouseUp = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMove)\n          document.removeEventListener('mouseup', onMouseUp)\n\n          if (!this.currentLine || !this.startPoint) {\n            this.currentLine = null\n            this.startPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          this.currentLine.setAttribute('x2', String(endPoint.x))\n          this.currentLine.setAttribute('y2', String(endPoint.y))\n\n          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {\n            this.root.removeChild(this.currentLine)\n          }\n\n          this.currentLine = null\n          this.startPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMove)\n        document.addEventListener('mouseup', onMouseUp)\n      } else if (this.toolkit.operation === 'rect') {\n        const point = this.getSvgPoint(e)\n        this.rectStartPoint = point\n\n        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n        rect.setAttribute('x', String(point.x))\n        rect.setAttribute('y', String(point.y))\n        rect.setAttribute('width', '0')\n        rect.setAttribute('height', '0')\n        rect.setAttribute('stroke', this.toolkit.color)\n        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        rect.setAttribute('fill', '#ffffff')\n\n        this.currentRect = rect\n        this.root.appendChild(rect)\n\n        const onMouseMoveRect = (moveEvent) => {\n          if (!this.currentRect || !this.rectStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          const x = Math.min(this.rectStartPoint.x, movePoint.x)\n          const y = Math.min(this.rectStartPoint.y, movePoint.y)\n          const width = Math.abs(movePoint.x - this.rectStartPoint.x)\n          const height = Math.abs(movePoint.y - this.rectStartPoint.y)\n\n          this.currentRect.setAttribute('x', String(x))\n          this.currentRect.setAttribute('y', String(y))\n          this.currentRect.setAttribute('width', String(width))\n          this.currentRect.setAttribute('height', String(height))\n        }\n\n        const onMouseUpRect = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveRect)\n          document.removeEventListener('mouseup', onMouseUpRect)\n\n          if (!this.currentRect || !this.rectStartPoint) {\n            this.currentRect = null\n            this.rectStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          const x = Math.min(this.rectStartPoint.x, endPoint.x)\n          const y = Math.min(this.rectStartPoint.y, endPoint.y)\n          const width = Math.abs(endPoint.x - this.rectStartPoint.x)\n          const height = Math.abs(endPoint.y - this.rectStartPoint.y)\n\n          if (width === 0 && height === 0) {\n            this.root.removeChild(this.currentRect)\n          } else {\n            this.currentRect.setAttribute('x', String(x))\n            this.currentRect.setAttribute('y', String(y))\n            this.currentRect.setAttribute('width', String(width))\n            this.currentRect.setAttribute('height', String(height))\n          }\n\n          this.currentRect = null\n          this.rectStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveRect)\n        document.addEventListener('mouseup', onMouseUpRect)\n      }\n    })\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  getSvgPoint(e) {\n    if (!this.root) {\n      return { x: e.clientX, y: e.clientY }\n    }\n    const rect = this.root.getBoundingClientRect()\n    return {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top,\n    }\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label circle, use mouse in canvas to draw a svg circle (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The circle's center is the rect center, radius is the half rect width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/Canvas.js
import { Toolkit } from './Toolkit'

export class Canvas {
  /**
   * @param {string} canvasSelector
   * @param {Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    /** @type {SVGSVGElement | null} */
    // @ts-ignore
    this.root = document.querySelector(canvasSelector)
    this.toolkit = toolkit

    /** @type {SVGLineElement | null} */
    this.currentLine = null
    /** @type {{ x: number, y: number } | null} */
    this.startPoint = null

    /** @type {SVGRectElement | null} */
    this.currentRect = null
    /** @type {{ x: number, y: number } | null} */
    this.rectStartPoint = null

    /** @type {SVGCircleElement | null} */
    this.currentCircle = null
    /** @type {{ x: number, y: number } | null} */
    this.circleStartPoint = null

    this.bindEvents()
  }

  bindEvents() {
    if (!this.root) return

    this.root.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation === 'line') {
        const point = this.getSvgPoint(e)
        this.startPoint = point

        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
        line.setAttribute('x1', String(point.x))
        line.setAttribute('y1', String(point.y))
        line.setAttribute('x2', String(point.x))
        line.setAttribute('y2', String(point.y))
        line.setAttribute('stroke', this.toolkit.color)
        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        line.setAttribute('stroke-linecap', 'round')

        this.currentLine = line
        this.root.appendChild(line)

        const onMouseMove = (moveEvent) => {
          if (!this.currentLine) return
          const movePoint = this.getSvgPoint(moveEvent)
          this.currentLine.setAttribute('x2', String(movePoint.x))
          this.currentLine.setAttribute('y2', String(movePoint.y))
        }

        const onMouseUp = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMove)
          document.removeEventListener('mouseup', onMouseUp)

          if (!this.currentLine || !this.startPoint) {
            this.currentLine = null
            this.startPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          this.currentLine.setAttribute('x2', String(endPoint.x))
          this.currentLine.setAttribute('y2', String(endPoint.y))

          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {
            this.root.removeChild(this.currentLine)
          }

          this.currentLine = null
          this.startPoint = null
        }

        document.addEventListener('mousemove', onMouseMove)
        document.addEventListener('mouseup', onMouseUp)
      } else if (this.toolkit.operation === 'rect') {
        const point = this.getSvgPoint(e)
        this.rectStartPoint = point

        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
        rect.setAttribute('x', String(point.x))
        rect.setAttribute('y', String(point.y))
        rect.setAttribute('width', '0')
        rect.setAttribute('height', '0')
        rect.setAttribute('stroke', this.toolkit.color)
        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        rect.setAttribute('fill', '#ffffff')

        this.currentRect = rect
        this.root.appendChild(rect)

        const onMouseMoveRect = (moveEvent) => {
          if (!this.currentRect || !this.rectStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)
          const x = Math.min(this.rectStartPoint.x, movePoint.x)
          const y = Math.min(this.rectStartPoint.y, movePoint.y)
          const width = Math.abs(movePoint.x - this.rectStartPoint.x)
          const height = Math.abs(movePoint.y - this.rectStartPoint.y)

          this.currentRect.setAttribute('x', String(x))
          this.currentRect.setAttribute('y', String(y))
          this.currentRect.setAttribute('width', String(width))
          this.currentRect.setAttribute('height', String(height))
        }

        const onMouseUpRect = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveRect)
          document.removeEventListener('mouseup', onMouseUpRect)

          if (!this.currentRect || !this.rectStartPoint) {
            this.currentRect = null
            this.rectStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          const x = Math.min(this.rectStartPoint.x, endPoint.x)
          const y = Math.min(this.rectStartPoint.y, endPoint.y)
          const width = Math.abs(endPoint.x - this.rectStartPoint.x)
          const height = Math.abs(endPoint.y - this.rectStartPoint.y)

          if (width === 0 && height === 0) {
            this.root.removeChild(this.currentRect)
          } else {
            this.currentRect.setAttribute('x', String(x))
            this.currentRect.setAttribute('y', String(y))
            this.currentRect.setAttribute('width', String(width))
            this.currentRect.setAttribute('height', String(height))
          }

          this.currentRect = null
          this.rectStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveRect)
        document.addEventListener('mouseup', onMouseUpRect)
      } else if (this.toolkit.operation === 'circle') {
        const point = this.getSvgPoint(e)
        this.circleStartPoint = point

        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
        circle.setAttribute('cx', String(point.x))
        circle.setAttribute('cy', String(point.y))
        circle.setAttribute('r', '0')
        circle.setAttribute('stroke', this.toolkit.color)
        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        circle.setAttribute('fill', '#ffffff')

        this.currentCircle = circle
        this.root.appendChild(circle)

        const onMouseMoveCircle = (moveEvent) => {
          if (!this.currentCircle || !this.circleStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          this.currentCircle.setAttribute('cx', String(centerX))
          this.currentCircle.setAttribute('cy', String(centerY))
          this.currentCircle.setAttribute('r', String(radius))
        }

        const onMouseUpCircle = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveCircle)
          document.removeEventListener('mouseup', onMouseUpCircle)

          if (!this.currentCircle || !this.circleStartPoint) {
            this.currentCircle = null
            this.circleStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          if (radius === 0) {
            this.root.removeChild(this.currentCircle)
          } else {
            this.currentCircle.setAttribute('cx', String(centerX))
            this.currentCircle.setAttribute('cy', String(centerY))
            this.currentCircle.setAttribute('r', String(radius))
          }

          this.currentCircle = null
          this.circleStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveCircle)
        document.addEventListener('mouseup', onMouseUpCircle)
      }
    })
  }

  /**
   * @param {MouseEvent} e
   */
  getSvgPoint(e) {
    if (!this.root) {
      return { x: e.clientX, y: e.clientY }
    }
    const rect = this.root.getBoundingClientRect()
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top,
    }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { Toolkit } from './Toolkit'\n\nexport class Canvas {\n  /**\n   * @param {string} canvasSelector\n   * @param {Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    /** @type {SVGSVGElement | null} */\n    // @ts-ignore\n    this.root = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n\n    /** @type {SVGLineElement | null} */\n    this.currentLine = null\n    /** @type {{ x: number, y: number } | null} */\n    this.startPoint = null\n\n    /** @type {SVGRectElement | null} */\n    this.currentRect = null\n    /** @type {{ x: number, y: number } | null} */\n    this.rectStartPoint = null\n\n    /** @type {SVGCircleElement | null} */\n    this.currentCircle = null\n    /** @type {{ x: number, y: number } | null} */\n    this.circleStartPoint = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    if (!this.root) return\n\n    this.root.addEventListener('mousedown', (e) => {\n      if (this.toolkit.operation === 'line') {\n        const point = this.getSvgPoint(e)\n        this.startPoint = point\n\n        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n        line.setAttribute('x1', String(point.x))\n        line.setAttribute('y1', String(point.y))\n        line.setAttribute('x2', String(point.x))\n        line.setAttribute('y2', String(point.y))\n        line.setAttribute('stroke', this.toolkit.color)\n        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        line.setAttribute('stroke-linecap', 'round')\n\n        this.currentLine = line\n        this.root.appendChild(line)\n\n        const onMouseMove = (moveEvent) => {\n          if (!this.currentLine) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          this.currentLine.setAttribute('x2', String(movePoint.x))\n          this.currentLine.setAttribute('y2', String(movePoint.y))\n        }\n\n        const onMouseUp = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMove)\n          document.removeEventListener('mouseup', onMouseUp)\n\n          if (!this.currentLine || !this.startPoint) {\n            this.currentLine = null\n            this.startPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          this.currentLine.setAttribute('x2', String(endPoint.x))\n          this.currentLine.setAttribute('y2', String(endPoint.y))\n\n          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {\n            this.root.removeChild(this.currentLine)\n          }\n\n          this.currentLine = null\n          this.startPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMove)\n        document.addEventListener('mouseup', onMouseUp)\n      } else if (this.toolkit.operation === 'rect') {\n        const point = this.getSvgPoint(e)\n        this.rectStartPoint = point\n\n        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n        rect.setAttribute('x', String(point.x))\n        rect.setAttribute('y', String(point.y))\n        rect.setAttribute('width', '0')\n        rect.setAttribute('height', '0')\n        rect.setAttribute('stroke', this.toolkit.color)\n        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        rect.setAttribute('fill', '#ffffff')\n\n        this.currentRect = rect\n        this.root.appendChild(rect)\n\n        const onMouseMoveRect = (moveEvent) => {\n          if (!this.currentRect || !this.rectStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          const x = Math.min(this.rectStartPoint.x, movePoint.x)\n          const y = Math.min(this.rectStartPoint.y, movePoint.y)\n          const width = Math.abs(movePoint.x - this.rectStartPoint.x)\n          const height = Math.abs(movePoint.y - this.rectStartPoint.y)\n\n          this.currentRect.setAttribute('x', String(x))\n          this.currentRect.setAttribute('y', String(y))\n          this.currentRect.setAttribute('width', String(width))\n          this.currentRect.setAttribute('height', String(height))\n        }\n\n        const onMouseUpRect = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveRect)\n          document.removeEventListener('mouseup', onMouseUpRect)\n\n          if (!this.currentRect || !this.rectStartPoint) {\n            this.currentRect = null\n            this.rectStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          const x = Math.min(this.rectStartPoint.x, endPoint.x)\n          const y = Math.min(this.rectStartPoint.y, endPoint.y)\n          const width = Math.abs(endPoint.x - this.rectStartPoint.x)\n          const height = Math.abs(endPoint.y - this.rectStartPoint.y)\n\n          if (width === 0 && height === 0) {\n            this.root.removeChild(this.currentRect)\n          } else {\n            this.currentRect.setAttribute('x', String(x))\n            this.currentRect.setAttribute('y', String(y))\n            this.currentRect.setAttribute('width', String(width))\n            this.currentRect.setAttribute('height', String(height))\n          }\n\n          this.currentRect = null\n          this.rectStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveRect)\n        document.addEventListener('mouseup', onMouseUpRect)\n      } else if (this.toolkit.operation === 'circle') {\n        const point = this.getSvgPoint(e)\n        this.circleStartPoint = point\n\n        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n        circle.setAttribute('cx', String(point.x))\n        circle.setAttribute('cy', String(point.y))\n        circle.setAttribute('r', '0')\n        circle.setAttribute('stroke', this.toolkit.color)\n        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        circle.setAttribute('fill', '#ffffff')\n\n        this.currentCircle = circle\n        this.root.appendChild(circle)\n\n        const onMouseMoveCircle = (moveEvent) => {\n          if (!this.currentCircle || !this.circleStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          this.currentCircle.setAttribute('cx', String(centerX))\n          this.currentCircle.setAttribute('cy', String(centerY))\n          this.currentCircle.setAttribute('r', String(radius))\n        }\n\n        const onMouseUpCircle = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveCircle)\n          document.removeEventListener('mouseup', onMouseUpCircle)\n\n          if (!this.currentCircle || !this.circleStartPoint) {\n            this.currentCircle = null\n            this.circleStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          if (radius === 0) {\n            this.root.removeChild(this.currentCircle)\n          } else {\n            this.currentCircle.setAttribute('cx', String(centerX))\n            this.currentCircle.setAttribute('cy', String(centerY))\n            this.currentCircle.setAttribute('r', String(radius))\n          }\n\n          this.currentCircle = null\n          this.circleStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveCircle)\n        document.addEventListener('mouseup', onMouseUpCircle)\n      }\n    })\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  getSvgPoint(e) {\n    if (!this.root) {\n      return { x: e.clientX, y: e.clientY }\n    }\n    const rect = this.root.getBoundingClientRect()\n    return {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top,\n    }\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/Canvas.js
import { Toolkit } from './Toolkit'

export class Canvas {
  /**
   * @param {string} canvasSelector
   * @param {Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    /** @type {SVGSVGElement | null} */
    // @ts-ignore
    this.root = document.querySelector(canvasSelector)
    this.toolkit = toolkit

    /** @type {SVGLineElement | null} */
    this.currentLine = null
    /** @type {{ x: number, y: number } | null} */
    this.startPoint = null

    /** @type {SVGRectElement | null} */
    this.currentRect = null
    /** @type {{ x: number, y: number } | null} */
    this.rectStartPoint = null

    /** @type {SVGCircleElement | null} */
    this.currentCircle = null
    /** @type {{ x: number, y: number } | null} */
    this.circleStartPoint = null

    /** @type {SVGEllipseElement | null} */
    this.currentEllipse = null
    /** @type {{ x: number, y: number } | null} */
    this.ellipseStartPoint = null

    this.bindEvents()
  }

  bindEvents() {
    if (!this.root) return

    this.root.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation === 'line') {
        const point = this.getSvgPoint(e)
        this.startPoint = point

        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
        line.setAttribute('x1', String(point.x))
        line.setAttribute('y1', String(point.y))
        line.setAttribute('x2', String(point.x))
        line.setAttribute('y2', String(point.y))
        line.setAttribute('stroke', this.toolkit.color)
        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        line.setAttribute('stroke-linecap', 'round')

        this.currentLine = line
        this.root.appendChild(line)

        const onMouseMove = (moveEvent) => {
          if (!this.currentLine) return
          const movePoint = this.getSvgPoint(moveEvent)
          this.currentLine.setAttribute('x2', String(movePoint.x))
          this.currentLine.setAttribute('y2', String(movePoint.y))
        }

        const onMouseUp = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMove)
          document.removeEventListener('mouseup', onMouseUp)

          if (!this.currentLine || !this.startPoint) {
            this.currentLine = null
            this.startPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          this.currentLine.setAttribute('x2', String(endPoint.x))
          this.currentLine.setAttribute('y2', String(endPoint.y))

          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {
            this.root.removeChild(this.currentLine)
          }

          this.currentLine = null
          this.startPoint = null
        }

        document.addEventListener('mousemove', onMouseMove)
        document.addEventListener('mouseup', onMouseUp)
      } else if (this.toolkit.operation === 'rect') {
        const point = this.getSvgPoint(e)
        this.rectStartPoint = point

        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
        rect.setAttribute('x', String(point.x))
        rect.setAttribute('y', String(point.y))
        rect.setAttribute('width', '0')
        rect.setAttribute('height', '0')
        rect.setAttribute('stroke', this.toolkit.color)
        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        rect.setAttribute('fill', '#ffffff')

        this.currentRect = rect
        this.root.appendChild(rect)

        const onMouseMoveRect = (moveEvent) => {
          if (!this.currentRect || !this.rectStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)
          const x = Math.min(this.rectStartPoint.x, movePoint.x)
          const y = Math.min(this.rectStartPoint.y, movePoint.y)
          const width = Math.abs(movePoint.x - this.rectStartPoint.x)
          const height = Math.abs(movePoint.y - this.rectStartPoint.y)

          this.currentRect.setAttribute('x', String(x))
          this.currentRect.setAttribute('y', String(y))
          this.currentRect.setAttribute('width', String(width))
          this.currentRect.setAttribute('height', String(height))
        }

        const onMouseUpRect = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveRect)
          document.removeEventListener('mouseup', onMouseUpRect)

          if (!this.currentRect || !this.rectStartPoint) {
            this.currentRect = null
            this.rectStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          const x = Math.min(this.rectStartPoint.x, endPoint.x)
          const y = Math.min(this.rectStartPoint.y, endPoint.y)
          const width = Math.abs(endPoint.x - this.rectStartPoint.x)
          const height = Math.abs(endPoint.y - this.rectStartPoint.y)

          if (width === 0 && height === 0) {
            this.root.removeChild(this.currentRect)
          } else {
            this.currentRect.setAttribute('x', String(x))
            this.currentRect.setAttribute('y', String(y))
            this.currentRect.setAttribute('width', String(width))
            this.currentRect.setAttribute('height', String(height))
          }

          this.currentRect = null
          this.rectStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveRect)
        document.addEventListener('mouseup', onMouseUpRect)
      } else if (this.toolkit.operation === 'circle') {
        const point = this.getSvgPoint(e)
        this.circleStartPoint = point

        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
        circle.setAttribute('cx', String(point.x))
        circle.setAttribute('cy', String(point.y))
        circle.setAttribute('r', '0')
        circle.setAttribute('stroke', this.toolkit.color)
        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        circle.setAttribute('fill', '#ffffff')

        this.currentCircle = circle
        this.root.appendChild(circle)

        const onMouseMoveCircle = (moveEvent) => {
          if (!this.currentCircle || !this.circleStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          this.currentCircle.setAttribute('cx', String(centerX))
          this.currentCircle.setAttribute('cy', String(centerY))
          this.currentCircle.setAttribute('r', String(radius))
        }

        const onMouseUpCircle = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveCircle)
          document.removeEventListener('mouseup', onMouseUpCircle)

          if (!this.currentCircle || !this.circleStartPoint) {
            this.currentCircle = null
            this.circleStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          if (radius === 0) {
            this.root.removeChild(this.currentCircle)
          } else {
            this.currentCircle.setAttribute('cx', String(centerX))
            this.currentCircle.setAttribute('cy', String(centerY))
            this.currentCircle.setAttribute('r', String(radius))
          }

          this.currentCircle = null
          this.circleStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveCircle)
        document.addEventListener('mouseup', onMouseUpCircle)
      } else if (this.toolkit.operation === 'ellipse') {
        const point = this.getSvgPoint(e)
        this.ellipseStartPoint = point

        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
        ellipse.setAttribute('cx', String(point.x))
        ellipse.setAttribute('cy', String(point.y))
        ellipse.setAttribute('rx', '0')
        ellipse.setAttribute('ry', '0')
        ellipse.setAttribute('stroke', this.toolkit.color)
        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        ellipse.setAttribute('fill', '#ffffff')

        this.currentEllipse = ellipse
        this.root.appendChild(ellipse)

        const onMouseMoveEllipse = (moveEvent) => {
          if (!this.currentEllipse || !this.ellipseStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          this.currentEllipse.setAttribute('cx', String(centerX))
          this.currentEllipse.setAttribute('cy', String(centerY))
          this.currentEllipse.setAttribute('rx', String(rx))
          this.currentEllipse.setAttribute('ry', String(ry))
        }

        const onMouseUpEllipse = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveEllipse)
          document.removeEventListener('mouseup', onMouseUpEllipse)

          if (!this.currentEllipse || !this.ellipseStartPoint) {
            this.currentEllipse = null
            this.ellipseStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          if (rx === 0 && ry === 0) {
            this.root.removeChild(this.currentEllipse)
          } else {
            this.currentEllipse.setAttribute('cx', String(centerX))
            this.currentEllipse.setAttribute('cy', String(centerY))
            this.currentEllipse.setAttribute('rx', String(rx))
            this.currentEllipse.setAttribute('ry', String(ry))
          }

          this.currentEllipse = null
          this.ellipseStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveEllipse)
        document.addEventListener('mouseup', onMouseUpEllipse)
      }
    })
  }

  /**
   * @param {MouseEvent} e
   */
  getSvgPoint(e) {
    if (!this.root) {
      return { x: e.clientX, y: e.clientY }
    }
    const rect = this.root.getBoundingClientRect()
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top,
    }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { Toolkit } from './Toolkit'\n\nexport class Canvas {\n  /**\n   * @param {string} canvasSelector\n   * @param {Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    /** @type {SVGSVGElement | null} */\n    // @ts-ignore\n    this.root = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n\n    /** @type {SVGLineElement | null} */\n    this.currentLine = null\n    /** @type {{ x: number, y: number } | null} */\n    this.startPoint = null\n\n    /** @type {SVGRectElement | null} */\n    this.currentRect = null\n    /** @type {{ x: number, y: number } | null} */\n    this.rectStartPoint = null\n\n    /** @type {SVGCircleElement | null} */\n    this.currentCircle = null\n    /** @type {{ x: number, y: number } | null} */\n    this.circleStartPoint = null\n\n    /** @type {SVGEllipseElement | null} */\n    this.currentEllipse = null\n    /** @type {{ x: number, y: number } | null} */\n    this.ellipseStartPoint = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    if (!this.root) return\n\n    this.root.addEventListener('mousedown', (e) => {\n      if (this.toolkit.operation === 'line') {\n        const point = this.getSvgPoint(e)\n        this.startPoint = point\n\n        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n        line.setAttribute('x1', String(point.x))\n        line.setAttribute('y1', String(point.y))\n        line.setAttribute('x2', String(point.x))\n        line.setAttribute('y2', String(point.y))\n        line.setAttribute('stroke', this.toolkit.color)\n        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        line.setAttribute('stroke-linecap', 'round')\n\n        this.currentLine = line\n        this.root.appendChild(line)\n\n        const onMouseMove = (moveEvent) => {\n          if (!this.currentLine) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          this.currentLine.setAttribute('x2', String(movePoint.x))\n          this.currentLine.setAttribute('y2', String(movePoint.y))\n        }\n\n        const onMouseUp = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMove)\n          document.removeEventListener('mouseup', onMouseUp)\n\n          if (!this.currentLine || !this.startPoint) {\n            this.currentLine = null\n            this.startPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          this.currentLine.setAttribute('x2', String(endPoint.x))\n          this.currentLine.setAttribute('y2', String(endPoint.y))\n\n          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {\n            this.root.removeChild(this.currentLine)\n          }\n\n          this.currentLine = null\n          this.startPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMove)\n        document.addEventListener('mouseup', onMouseUp)\n      } else if (this.toolkit.operation === 'rect') {\n        const point = this.getSvgPoint(e)\n        this.rectStartPoint = point\n\n        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n        rect.setAttribute('x', String(point.x))\n        rect.setAttribute('y', String(point.y))\n        rect.setAttribute('width', '0')\n        rect.setAttribute('height', '0')\n        rect.setAttribute('stroke', this.toolkit.color)\n        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        rect.setAttribute('fill', '#ffffff')\n\n        this.currentRect = rect\n        this.root.appendChild(rect)\n\n        const onMouseMoveRect = (moveEvent) => {\n          if (!this.currentRect || !this.rectStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          const x = Math.min(this.rectStartPoint.x, movePoint.x)\n          const y = Math.min(this.rectStartPoint.y, movePoint.y)\n          const width = Math.abs(movePoint.x - this.rectStartPoint.x)\n          const height = Math.abs(movePoint.y - this.rectStartPoint.y)\n\n          this.currentRect.setAttribute('x', String(x))\n          this.currentRect.setAttribute('y', String(y))\n          this.currentRect.setAttribute('width', String(width))\n          this.currentRect.setAttribute('height', String(height))\n        }\n\n        const onMouseUpRect = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveRect)\n          document.removeEventListener('mouseup', onMouseUpRect)\n\n          if (!this.currentRect || !this.rectStartPoint) {\n            this.currentRect = null\n            this.rectStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          const x = Math.min(this.rectStartPoint.x, endPoint.x)\n          const y = Math.min(this.rectStartPoint.y, endPoint.y)\n          const width = Math.abs(endPoint.x - this.rectStartPoint.x)\n          const height = Math.abs(endPoint.y - this.rectStartPoint.y)\n\n          if (width === 0 && height === 0) {\n            this.root.removeChild(this.currentRect)\n          } else {\n            this.currentRect.setAttribute('x', String(x))\n            this.currentRect.setAttribute('y', String(y))\n            this.currentRect.setAttribute('width', String(width))\n            this.currentRect.setAttribute('height', String(height))\n          }\n\n          this.currentRect = null\n          this.rectStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveRect)\n        document.addEventListener('mouseup', onMouseUpRect)\n      } else if (this.toolkit.operation === 'circle') {\n        const point = this.getSvgPoint(e)\n        this.circleStartPoint = point\n\n        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n        circle.setAttribute('cx', String(point.x))\n        circle.setAttribute('cy', String(point.y))\n        circle.setAttribute('r', '0')\n        circle.setAttribute('stroke', this.toolkit.color)\n        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        circle.setAttribute('fill', '#ffffff')\n\n        this.currentCircle = circle\n        this.root.appendChild(circle)\n\n        const onMouseMoveCircle = (moveEvent) => {\n          if (!this.currentCircle || !this.circleStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          this.currentCircle.setAttribute('cx', String(centerX))\n          this.currentCircle.setAttribute('cy', String(centerY))\n          this.currentCircle.setAttribute('r', String(radius))\n        }\n\n        const onMouseUpCircle = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveCircle)\n          document.removeEventListener('mouseup', onMouseUpCircle)\n\n          if (!this.currentCircle || !this.circleStartPoint) {\n            this.currentCircle = null\n            this.circleStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          if (radius === 0) {\n            this.root.removeChild(this.currentCircle)\n          } else {\n            this.currentCircle.setAttribute('cx', String(centerX))\n            this.currentCircle.setAttribute('cy', String(centerY))\n            this.currentCircle.setAttribute('r', String(radius))\n          }\n\n          this.currentCircle = null\n          this.circleStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveCircle)\n        document.addEventListener('mouseup', onMouseUpCircle)\n      } else if (this.toolkit.operation === 'ellipse') {\n        const point = this.getSvgPoint(e)\n        this.ellipseStartPoint = point\n\n        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n        ellipse.setAttribute('cx', String(point.x))\n        ellipse.setAttribute('cy', String(point.y))\n        ellipse.setAttribute('rx', '0')\n        ellipse.setAttribute('ry', '0')\n        ellipse.setAttribute('stroke', this.toolkit.color)\n        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        ellipse.setAttribute('fill', '#ffffff')\n\n        this.currentEllipse = ellipse\n        this.root.appendChild(ellipse)\n\n        const onMouseMoveEllipse = (moveEvent) => {\n          if (!this.currentEllipse || !this.ellipseStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          this.currentEllipse.setAttribute('cx', String(centerX))\n          this.currentEllipse.setAttribute('cy', String(centerY))\n          this.currentEllipse.setAttribute('rx', String(rx))\n          this.currentEllipse.setAttribute('ry', String(ry))\n        }\n\n        const onMouseUpEllipse = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveEllipse)\n          document.removeEventListener('mouseup', onMouseUpEllipse)\n\n          if (!this.currentEllipse || !this.ellipseStartPoint) {\n            this.currentEllipse = null\n            this.ellipseStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          if (rx === 0 && ry === 0) {\n            this.root.removeChild(this.currentEllipse)\n          } else {\n            this.currentEllipse.setAttribute('cx', String(centerX))\n            this.currentEllipse.setAttribute('cy', String(centerY))\n            this.currentEllipse.setAttribute('rx', String(rx))\n            this.currentEllipse.setAttribute('ry', String(ry))\n          }\n\n          this.currentEllipse = null\n          this.ellipseStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveEllipse)\n        document.addEventListener('mouseup', onMouseUpEllipse)\n      }\n    })\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  getSvgPoint(e) {\n    if (!this.root) {\n      return { x: e.clientX, y: e.clientY }\n    }\n    const rect = this.root.getBoundingClientRect()\n    return {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top,\n    }\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/Canvas.js
import { Toolkit } from './Toolkit'

export class Canvas {
  /**
   * @param {string} canvasSelector
   * @param {Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    /** @type {SVGSVGElement | null} */
    // @ts-ignore
    this.root = document.querySelector(canvasSelector)
    this.toolkit = toolkit

    /** @type {SVGLineElement | null} */
    this.currentLine = null
    /** @type {{ x: number, y: number } | null} */
    this.startPoint = null

    /** @type {SVGRectElement | null} */
    this.currentRect = null
    /** @type {{ x: number, y: number } | null} */
    this.rectStartPoint = null

    /** @type {SVGCircleElement | null} */
    this.currentCircle = null
    /** @type {{ x: number, y: number } | null} */
    this.circleStartPoint = null

    /** @type {SVGEllipseElement | null} */
    this.currentEllipse = null
    /** @type {{ x: number, y: number } | null} */
    this.ellipseStartPoint = null

    this.bindEvents()
  }

  bindEvents() {
    if (!this.root) return

    this.root.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation === 'line') {
        const point = this.getSvgPoint(e)
        this.startPoint = point

        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
        line.setAttribute('x1', String(point.x))
        line.setAttribute('y1', String(point.y))
        line.setAttribute('x2', String(point.x))
        line.setAttribute('y2', String(point.y))
        line.setAttribute('stroke', this.toolkit.color)
        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        line.setAttribute('stroke-linecap', 'round')

        this.currentLine = line
        this.root.appendChild(line)

        const onMouseMove = (moveEvent) => {
          if (!this.currentLine) return
          const movePoint = this.getSvgPoint(moveEvent)
          this.currentLine.setAttribute('x2', String(movePoint.x))
          this.currentLine.setAttribute('y2', String(movePoint.y))
        }

        const onMouseUp = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMove)
          document.removeEventListener('mouseup', onMouseUp)

          if (!this.currentLine || !this.startPoint) {
            this.currentLine = null
            this.startPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          this.currentLine.setAttribute('x2', String(endPoint.x))
          this.currentLine.setAttribute('y2', String(endPoint.y))

          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {
            this.root.removeChild(this.currentLine)
          }

          this.currentLine = null
          this.startPoint = null
        }

        document.addEventListener('mousemove', onMouseMove)
        document.addEventListener('mouseup', onMouseUp)
      } else if (this.toolkit.operation === 'rect') {
        const point = this.getSvgPoint(e)
        this.rectStartPoint = point

        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
        rect.setAttribute('x', String(point.x))
        rect.setAttribute('y', String(point.y))
        rect.setAttribute('width', '0')
        rect.setAttribute('height', '0')
        rect.setAttribute('stroke', this.toolkit.color)
        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        rect.setAttribute('fill', '#ffffff')

        this.currentRect = rect
        this.root.appendChild(rect)

        const onMouseMoveRect = (moveEvent) => {
          if (!this.currentRect || !this.rectStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)
          const x = Math.min(this.rectStartPoint.x, movePoint.x)
          const y = Math.min(this.rectStartPoint.y, movePoint.y)
          const width = Math.abs(movePoint.x - this.rectStartPoint.x)
          const height = Math.abs(movePoint.y - this.rectStartPoint.y)

          this.currentRect.setAttribute('x', String(x))
          this.currentRect.setAttribute('y', String(y))
          this.currentRect.setAttribute('width', String(width))
          this.currentRect.setAttribute('height', String(height))
        }

        const onMouseUpRect = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveRect)
          document.removeEventListener('mouseup', onMouseUpRect)

          if (!this.currentRect || !this.rectStartPoint) {
            this.currentRect = null
            this.rectStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          const x = Math.min(this.rectStartPoint.x, endPoint.x)
          const y = Math.min(this.rectStartPoint.y, endPoint.y)
          const width = Math.abs(endPoint.x - this.rectStartPoint.x)
          const height = Math.abs(endPoint.y - this.rectStartPoint.y)

          if (width === 0 && height === 0) {
            this.root.removeChild(this.currentRect)
          } else {
            this.currentRect.setAttribute('x', String(x))
            this.currentRect.setAttribute('y', String(y))
            this.currentRect.setAttribute('width', String(width))
            this.currentRect.setAttribute('height', String(height))
          }

          this.currentRect = null
          this.rectStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveRect)
        document.addEventListener('mouseup', onMouseUpRect)
      } else if (this.toolkit.operation === 'circle') {
        const point = this.getSvgPoint(e)
        this.circleStartPoint = point

        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
        circle.setAttribute('cx', String(point.x))
        circle.setAttribute('cy', String(point.y))
        circle.setAttribute('r', '0')
        circle.setAttribute('stroke', this.toolkit.color)
        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        circle.setAttribute('fill', '#ffffff')

        this.currentCircle = circle
        this.root.appendChild(circle)

        const onMouseMoveCircle = (moveEvent) => {
          if (!this.currentCircle || !this.circleStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          this.currentCircle.setAttribute('cx', String(centerX))
          this.currentCircle.setAttribute('cy', String(centerY))
          this.currentCircle.setAttribute('r', String(radius))
        }

        const onMouseUpCircle = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveCircle)
          document.removeEventListener('mouseup', onMouseUpCircle)

          if (!this.currentCircle || !this.circleStartPoint) {
            this.currentCircle = null
            this.circleStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          if (radius === 0) {
            this.root.removeChild(this.currentCircle)
          } else {
            this.currentCircle.setAttribute('cx', String(centerX))
            this.currentCircle.setAttribute('cy', String(centerY))
            this.currentCircle.setAttribute('r', String(radius))
          }

          this.currentCircle = null
          this.circleStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveCircle)
        document.addEventListener('mouseup', onMouseUpCircle)
      } else if (this.toolkit.operation === 'ellipse') {
        const point = this.getSvgPoint(e)
        this.ellipseStartPoint = point

        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
        ellipse.setAttribute('cx', String(point.x))
        ellipse.setAttribute('cy', String(point.y))
        ellipse.setAttribute('rx', '0')
        ellipse.setAttribute('ry', '0')
        ellipse.setAttribute('stroke', this.toolkit.color)
        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        ellipse.setAttribute('fill', '#ffffff')

        this.currentEllipse = ellipse
        this.root.appendChild(ellipse)

        const onMouseMoveEllipse = (moveEvent) => {
          if (!this.currentEllipse || !this.ellipseStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          this.currentEllipse.setAttribute('cx', String(centerX))
          this.currentEllipse.setAttribute('cy', String(centerY))
          this.currentEllipse.setAttribute('rx', String(rx))
          this.currentEllipse.setAttribute('ry', String(ry))
        }

        const onMouseUpEllipse = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveEllipse)
          document.removeEventListener('mouseup', onMouseUpEllipse)

          if (!this.currentEllipse || !this.ellipseStartPoint) {
            this.currentEllipse = null
            this.ellipseStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          if (rx === 0 && ry === 0) {
            this.root.removeChild(this.currentEllipse)
          } else {
            this.currentEllipse.setAttribute('cx', String(centerX))
            this.currentEllipse.setAttribute('cy', String(centerY))
            this.currentEllipse.setAttribute('rx', String(rx))
            this.currentEllipse.setAttribute('ry', String(ry))
          }

          this.currentEllipse = null
          this.ellipseStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveEllipse)
        document.addEventListener('mouseup', onMouseUpEllipse)
      }
    })

    this.root.addEventListener('click', (e) => {
      if (this.toolkit.operation === 'delete') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          this.root.removeChild(target)
        }
      }
    })
  }

  /**
   * @param {MouseEvent} e
   */
  getSvgPoint(e) {
    if (!this.root) {
      return { x: e.clientX, y: e.clientY }
    }
    const rect = this.root.getBoundingClientRect()
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top,
    }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { Toolkit } from './Toolkit'\n\nexport class Canvas {\n  /**\n   * @param {string} canvasSelector\n   * @param {Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    /** @type {SVGSVGElement | null} */\n    // @ts-ignore\n    this.root = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n\n    /** @type {SVGLineElement | null} */\n    this.currentLine = null\n    /** @type {{ x: number, y: number } | null} */\n    this.startPoint = null\n\n    /** @type {SVGRectElement | null} */\n    this.currentRect = null\n    /** @type {{ x: number, y: number } | null} */\n    this.rectStartPoint = null\n\n    /** @type {SVGCircleElement | null} */\n    this.currentCircle = null\n    /** @type {{ x: number, y: number } | null} */\n    this.circleStartPoint = null\n\n    /** @type {SVGEllipseElement | null} */\n    this.currentEllipse = null\n    /** @type {{ x: number, y: number } | null} */\n    this.ellipseStartPoint = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    if (!this.root) return\n\n    this.root.addEventListener('mousedown', (e) => {\n      if (this.toolkit.operation === 'line') {\n        const point = this.getSvgPoint(e)\n        this.startPoint = point\n\n        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n        line.setAttribute('x1', String(point.x))\n        line.setAttribute('y1', String(point.y))\n        line.setAttribute('x2', String(point.x))\n        line.setAttribute('y2', String(point.y))\n        line.setAttribute('stroke', this.toolkit.color)\n        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        line.setAttribute('stroke-linecap', 'round')\n\n        this.currentLine = line\n        this.root.appendChild(line)\n\n        const onMouseMove = (moveEvent) => {\n          if (!this.currentLine) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          this.currentLine.setAttribute('x2', String(movePoint.x))\n          this.currentLine.setAttribute('y2', String(movePoint.y))\n        }\n\n        const onMouseUp = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMove)\n          document.removeEventListener('mouseup', onMouseUp)\n\n          if (!this.currentLine || !this.startPoint) {\n            this.currentLine = null\n            this.startPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          this.currentLine.setAttribute('x2', String(endPoint.x))\n          this.currentLine.setAttribute('y2', String(endPoint.y))\n\n          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {\n            this.root.removeChild(this.currentLine)\n          }\n\n          this.currentLine = null\n          this.startPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMove)\n        document.addEventListener('mouseup', onMouseUp)\n      } else if (this.toolkit.operation === 'rect') {\n        const point = this.getSvgPoint(e)\n        this.rectStartPoint = point\n\n        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n        rect.setAttribute('x', String(point.x))\n        rect.setAttribute('y', String(point.y))\n        rect.setAttribute('width', '0')\n        rect.setAttribute('height', '0')\n        rect.setAttribute('stroke', this.toolkit.color)\n        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        rect.setAttribute('fill', '#ffffff')\n\n        this.currentRect = rect\n        this.root.appendChild(rect)\n\n        const onMouseMoveRect = (moveEvent) => {\n          if (!this.currentRect || !this.rectStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          const x = Math.min(this.rectStartPoint.x, movePoint.x)\n          const y = Math.min(this.rectStartPoint.y, movePoint.y)\n          const width = Math.abs(movePoint.x - this.rectStartPoint.x)\n          const height = Math.abs(movePoint.y - this.rectStartPoint.y)\n\n          this.currentRect.setAttribute('x', String(x))\n          this.currentRect.setAttribute('y', String(y))\n          this.currentRect.setAttribute('width', String(width))\n          this.currentRect.setAttribute('height', String(height))\n        }\n\n        const onMouseUpRect = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveRect)\n          document.removeEventListener('mouseup', onMouseUpRect)\n\n          if (!this.currentRect || !this.rectStartPoint) {\n            this.currentRect = null\n            this.rectStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          const x = Math.min(this.rectStartPoint.x, endPoint.x)\n          const y = Math.min(this.rectStartPoint.y, endPoint.y)\n          const width = Math.abs(endPoint.x - this.rectStartPoint.x)\n          const height = Math.abs(endPoint.y - this.rectStartPoint.y)\n\n          if (width === 0 && height === 0) {\n            this.root.removeChild(this.currentRect)\n          } else {\n            this.currentRect.setAttribute('x', String(x))\n            this.currentRect.setAttribute('y', String(y))\n            this.currentRect.setAttribute('width', String(width))\n            this.currentRect.setAttribute('height', String(height))\n          }\n\n          this.currentRect = null\n          this.rectStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveRect)\n        document.addEventListener('mouseup', onMouseUpRect)\n      } else if (this.toolkit.operation === 'circle') {\n        const point = this.getSvgPoint(e)\n        this.circleStartPoint = point\n\n        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n        circle.setAttribute('cx', String(point.x))\n        circle.setAttribute('cy', String(point.y))\n        circle.setAttribute('r', '0')\n        circle.setAttribute('stroke', this.toolkit.color)\n        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        circle.setAttribute('fill', '#ffffff')\n\n        this.currentCircle = circle\n        this.root.appendChild(circle)\n\n        const onMouseMoveCircle = (moveEvent) => {\n          if (!this.currentCircle || !this.circleStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          this.currentCircle.setAttribute('cx', String(centerX))\n          this.currentCircle.setAttribute('cy', String(centerY))\n          this.currentCircle.setAttribute('r', String(radius))\n        }\n\n        const onMouseUpCircle = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveCircle)\n          document.removeEventListener('mouseup', onMouseUpCircle)\n\n          if (!this.currentCircle || !this.circleStartPoint) {\n            this.currentCircle = null\n            this.circleStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          if (radius === 0) {\n            this.root.removeChild(this.currentCircle)\n          } else {\n            this.currentCircle.setAttribute('cx', String(centerX))\n            this.currentCircle.setAttribute('cy', String(centerY))\n            this.currentCircle.setAttribute('r', String(radius))\n          }\n\n          this.currentCircle = null\n          this.circleStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveCircle)\n        document.addEventListener('mouseup', onMouseUpCircle)\n      } else if (this.toolkit.operation === 'ellipse') {\n        const point = this.getSvgPoint(e)\n        this.ellipseStartPoint = point\n\n        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n        ellipse.setAttribute('cx', String(point.x))\n        ellipse.setAttribute('cy', String(point.y))\n        ellipse.setAttribute('rx', '0')\n        ellipse.setAttribute('ry', '0')\n        ellipse.setAttribute('stroke', this.toolkit.color)\n        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        ellipse.setAttribute('fill', '#ffffff')\n\n        this.currentEllipse = ellipse\n        this.root.appendChild(ellipse)\n\n        const onMouseMoveEllipse = (moveEvent) => {\n          if (!this.currentEllipse || !this.ellipseStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          this.currentEllipse.setAttribute('cx', String(centerX))\n          this.currentEllipse.setAttribute('cy', String(centerY))\n          this.currentEllipse.setAttribute('rx', String(rx))\n          this.currentEllipse.setAttribute('ry', String(ry))\n        }\n\n        const onMouseUpEllipse = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveEllipse)\n          document.removeEventListener('mouseup', onMouseUpEllipse)\n\n          if (!this.currentEllipse || !this.ellipseStartPoint) {\n            this.currentEllipse = null\n            this.ellipseStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          if (rx === 0 && ry === 0) {\n            this.root.removeChild(this.currentEllipse)\n          } else {\n            this.currentEllipse.setAttribute('cx', String(centerX))\n            this.currentEllipse.setAttribute('cy', String(centerY))\n            this.currentEllipse.setAttribute('rx', String(rx))\n            this.currentEllipse.setAttribute('ry', String(ry))\n          }\n\n          this.currentEllipse = null\n          this.ellipseStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveEllipse)\n        document.addEventListener('mouseup', onMouseUpEllipse)\n      }\n    })\n\n    this.root.addEventListener('click', (e) => {\n      if (this.toolkit.operation === 'delete') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          this.root.removeChild(target)\n        }\n      }\n    })\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  getSvgPoint(e) {\n    if (!this.root) {\n      return { x: e.clientX, y: e.clientY }\n    }\n    const rect = this.root.getBoundingClientRect()\n    return {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top,\n    }\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/Canvas.js
import { Toolkit } from './Toolkit'

export class Canvas {
  /**
   * @param {string} canvasSelector
   * @param {Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    /** @type {SVGSVGElement | null} */
    // @ts-ignore
    this.root = document.querySelector(canvasSelector)
    this.toolkit = toolkit

    /** @type {SVGLineElement | null} */
    this.currentLine = null
    /** @type {{ x: number, y: number } | null} */
    this.startPoint = null

    /** @type {SVGRectElement | null} */
    this.currentRect = null
    /** @type {{ x: number, y: number } | null} */
    this.rectStartPoint = null

    /** @type {SVGCircleElement | null} */
    this.currentCircle = null
    /** @type {{ x: number, y: number } | null} */
    this.circleStartPoint = null

    /** @type {SVGEllipseElement | null} */
    this.currentEllipse = null
    /** @type {{ x: number, y: number } | null} */
    this.ellipseStartPoint = null

    this.bindEvents()
  }

  bindEvents() {
    if (!this.root) return

    this.root.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation === 'line') {
        const point = this.getSvgPoint(e)
        this.startPoint = point

        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
        line.setAttribute('x1', String(point.x))
        line.setAttribute('y1', String(point.y))
        line.setAttribute('x2', String(point.x))
        line.setAttribute('y2', String(point.y))
        line.setAttribute('stroke', this.toolkit.color)
        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        line.setAttribute('stroke-linecap', 'round')

        this.currentLine = line
        this.root.appendChild(line)

        const onMouseMove = (moveEvent) => {
          if (!this.currentLine) return
          const movePoint = this.getSvgPoint(moveEvent)
          this.currentLine.setAttribute('x2', String(movePoint.x))
          this.currentLine.setAttribute('y2', String(movePoint.y))
        }

        const onMouseUp = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMove)
          document.removeEventListener('mouseup', onMouseUp)

          if (!this.currentLine || !this.startPoint) {
            this.currentLine = null
            this.startPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          this.currentLine.setAttribute('x2', String(endPoint.x))
          this.currentLine.setAttribute('y2', String(endPoint.y))

          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {
            this.root.removeChild(this.currentLine)
          }

          this.currentLine = null
          this.startPoint = null
        }

        document.addEventListener('mousemove', onMouseMove)
        document.addEventListener('mouseup', onMouseUp)
      } else if (this.toolkit.operation === 'rect') {
        const point = this.getSvgPoint(e)
        this.rectStartPoint = point

        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
        rect.setAttribute('x', String(point.x))
        rect.setAttribute('y', String(point.y))
        rect.setAttribute('width', '0')
        rect.setAttribute('height', '0')
        rect.setAttribute('stroke', this.toolkit.color)
        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        rect.setAttribute('fill', '#ffffff')

        this.currentRect = rect
        this.root.appendChild(rect)

        const onMouseMoveRect = (moveEvent) => {
          if (!this.currentRect || !this.rectStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)
          const x = Math.min(this.rectStartPoint.x, movePoint.x)
          const y = Math.min(this.rectStartPoint.y, movePoint.y)
          const width = Math.abs(movePoint.x - this.rectStartPoint.x)
          const height = Math.abs(movePoint.y - this.rectStartPoint.y)

          this.currentRect.setAttribute('x', String(x))
          this.currentRect.setAttribute('y', String(y))
          this.currentRect.setAttribute('width', String(width))
          this.currentRect.setAttribute('height', String(height))
        }

        const onMouseUpRect = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveRect)
          document.removeEventListener('mouseup', onMouseUpRect)

          if (!this.currentRect || !this.rectStartPoint) {
            this.currentRect = null
            this.rectStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          const x = Math.min(this.rectStartPoint.x, endPoint.x)
          const y = Math.min(this.rectStartPoint.y, endPoint.y)
          const width = Math.abs(endPoint.x - this.rectStartPoint.x)
          const height = Math.abs(endPoint.y - this.rectStartPoint.y)

          if (width === 0 && height === 0) {
            this.root.removeChild(this.currentRect)
          } else {
            this.currentRect.setAttribute('x', String(x))
            this.currentRect.setAttribute('y', String(y))
            this.currentRect.setAttribute('width', String(width))
            this.currentRect.setAttribute('height', String(height))
          }

          this.currentRect = null
          this.rectStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveRect)
        document.addEventListener('mouseup', onMouseUpRect)
      } else if (this.toolkit.operation === 'circle') {
        const point = this.getSvgPoint(e)
        this.circleStartPoint = point

        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
        circle.setAttribute('cx', String(point.x))
        circle.setAttribute('cy', String(point.y))
        circle.setAttribute('r', '0')
        circle.setAttribute('stroke', this.toolkit.color)
        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        circle.setAttribute('fill', '#ffffff')

        this.currentCircle = circle
        this.root.appendChild(circle)

        const onMouseMoveCircle = (moveEvent) => {
          if (!this.currentCircle || !this.circleStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          this.currentCircle.setAttribute('cx', String(centerX))
          this.currentCircle.setAttribute('cy', String(centerY))
          this.currentCircle.setAttribute('r', String(radius))
        }

        const onMouseUpCircle = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveCircle)
          document.removeEventListener('mouseup', onMouseUpCircle)

          if (!this.currentCircle || !this.circleStartPoint) {
            this.currentCircle = null
            this.circleStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          if (radius === 0) {
            this.root.removeChild(this.currentCircle)
          } else {
            this.currentCircle.setAttribute('cx', String(centerX))
            this.currentCircle.setAttribute('cy', String(centerY))
            this.currentCircle.setAttribute('r', String(radius))
          }

          this.currentCircle = null
          this.circleStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveCircle)
        document.addEventListener('mouseup', onMouseUpCircle)
      } else if (this.toolkit.operation === 'ellipse') {
        const point = this.getSvgPoint(e)
        this.ellipseStartPoint = point

        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
        ellipse.setAttribute('cx', String(point.x))
        ellipse.setAttribute('cy', String(point.y))
        ellipse.setAttribute('rx', '0')
        ellipse.setAttribute('ry', '0')
        ellipse.setAttribute('stroke', this.toolkit.color)
        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        ellipse.setAttribute('fill', '#ffffff')

        this.currentEllipse = ellipse
        this.root.appendChild(ellipse)

        const onMouseMoveEllipse = (moveEvent) => {
          if (!this.currentEllipse || !this.ellipseStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          this.currentEllipse.setAttribute('cx', String(centerX))
          this.currentEllipse.setAttribute('cy', String(centerY))
          this.currentEllipse.setAttribute('rx', String(rx))
          this.currentEllipse.setAttribute('ry', String(ry))
        }

        const onMouseUpEllipse = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveEllipse)
          document.removeEventListener('mouseup', onMouseUpEllipse)

          if (!this.currentEllipse || !this.ellipseStartPoint) {
            this.currentEllipse = null
            this.ellipseStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          if (rx === 0 && ry === 0) {
            this.root.removeChild(this.currentEllipse)
          } else {
            this.currentEllipse.setAttribute('cx', String(centerX))
            this.currentEllipse.setAttribute('cy', String(centerY))
            this.currentEllipse.setAttribute('rx', String(rx))
            this.currentEllipse.setAttribute('ry', String(ry))
          }

          this.currentEllipse = null
          this.ellipseStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveEllipse)
        document.addEventListener('mouseup', onMouseUpEllipse)
      }
    })

    this.root.addEventListener('click', (e) => {
      if (this.toolkit.operation === 'delete') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          this.root.removeChild(target)
        }
      } else if (this.toolkit.operation === 'fill') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          target.setAttribute('fill', this.toolkit.color)
        }
      }
    })
  }

  /**
   * @param {MouseEvent} e
   */
  getSvgPoint(e) {
    if (!this.root) {
      return { x: e.clientX, y: e.clientY }
    }
    const rect = this.root.getBoundingClientRect()
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top,
    }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { Toolkit } from './Toolkit'\n\nexport class Canvas {\n  /**\n   * @param {string} canvasSelector\n   * @param {Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    /** @type {SVGSVGElement | null} */\n    // @ts-ignore\n    this.root = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n\n    /** @type {SVGLineElement | null} */\n    this.currentLine = null\n    /** @type {{ x: number, y: number } | null} */\n    this.startPoint = null\n\n    /** @type {SVGRectElement | null} */\n    this.currentRect = null\n    /** @type {{ x: number, y: number } | null} */\n    this.rectStartPoint = null\n\n    /** @type {SVGCircleElement | null} */\n    this.currentCircle = null\n    /** @type {{ x: number, y: number } | null} */\n    this.circleStartPoint = null\n\n    /** @type {SVGEllipseElement | null} */\n    this.currentEllipse = null\n    /** @type {{ x: number, y: number } | null} */\n    this.ellipseStartPoint = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    if (!this.root) return\n\n    this.root.addEventListener('mousedown', (e) => {\n      if (this.toolkit.operation === 'line') {\n        const point = this.getSvgPoint(e)\n        this.startPoint = point\n\n        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n        line.setAttribute('x1', String(point.x))\n        line.setAttribute('y1', String(point.y))\n        line.setAttribute('x2', String(point.x))\n        line.setAttribute('y2', String(point.y))\n        line.setAttribute('stroke', this.toolkit.color)\n        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        line.setAttribute('stroke-linecap', 'round')\n\n        this.currentLine = line\n        this.root.appendChild(line)\n\n        const onMouseMove = (moveEvent) => {\n          if (!this.currentLine) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          this.currentLine.setAttribute('x2', String(movePoint.x))\n          this.currentLine.setAttribute('y2', String(movePoint.y))\n        }\n\n        const onMouseUp = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMove)\n          document.removeEventListener('mouseup', onMouseUp)\n\n          if (!this.currentLine || !this.startPoint) {\n            this.currentLine = null\n            this.startPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          this.currentLine.setAttribute('x2', String(endPoint.x))\n          this.currentLine.setAttribute('y2', String(endPoint.y))\n\n          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {\n            this.root.removeChild(this.currentLine)\n          }\n\n          this.currentLine = null\n          this.startPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMove)\n        document.addEventListener('mouseup', onMouseUp)\n      } else if (this.toolkit.operation === 'rect') {\n        const point = this.getSvgPoint(e)\n        this.rectStartPoint = point\n\n        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n        rect.setAttribute('x', String(point.x))\n        rect.setAttribute('y', String(point.y))\n        rect.setAttribute('width', '0')\n        rect.setAttribute('height', '0')\n        rect.setAttribute('stroke', this.toolkit.color)\n        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        rect.setAttribute('fill', '#ffffff')\n\n        this.currentRect = rect\n        this.root.appendChild(rect)\n\n        const onMouseMoveRect = (moveEvent) => {\n          if (!this.currentRect || !this.rectStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          const x = Math.min(this.rectStartPoint.x, movePoint.x)\n          const y = Math.min(this.rectStartPoint.y, movePoint.y)\n          const width = Math.abs(movePoint.x - this.rectStartPoint.x)\n          const height = Math.abs(movePoint.y - this.rectStartPoint.y)\n\n          this.currentRect.setAttribute('x', String(x))\n          this.currentRect.setAttribute('y', String(y))\n          this.currentRect.setAttribute('width', String(width))\n          this.currentRect.setAttribute('height', String(height))\n        }\n\n        const onMouseUpRect = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveRect)\n          document.removeEventListener('mouseup', onMouseUpRect)\n\n          if (!this.currentRect || !this.rectStartPoint) {\n            this.currentRect = null\n            this.rectStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          const x = Math.min(this.rectStartPoint.x, endPoint.x)\n          const y = Math.min(this.rectStartPoint.y, endPoint.y)\n          const width = Math.abs(endPoint.x - this.rectStartPoint.x)\n          const height = Math.abs(endPoint.y - this.rectStartPoint.y)\n\n          if (width === 0 && height === 0) {\n            this.root.removeChild(this.currentRect)\n          } else {\n            this.currentRect.setAttribute('x', String(x))\n            this.currentRect.setAttribute('y', String(y))\n            this.currentRect.setAttribute('width', String(width))\n            this.currentRect.setAttribute('height', String(height))\n          }\n\n          this.currentRect = null\n          this.rectStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveRect)\n        document.addEventListener('mouseup', onMouseUpRect)\n      } else if (this.toolkit.operation === 'circle') {\n        const point = this.getSvgPoint(e)\n        this.circleStartPoint = point\n\n        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n        circle.setAttribute('cx', String(point.x))\n        circle.setAttribute('cy', String(point.y))\n        circle.setAttribute('r', '0')\n        circle.setAttribute('stroke', this.toolkit.color)\n        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        circle.setAttribute('fill', '#ffffff')\n\n        this.currentCircle = circle\n        this.root.appendChild(circle)\n\n        const onMouseMoveCircle = (moveEvent) => {\n          if (!this.currentCircle || !this.circleStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          this.currentCircle.setAttribute('cx', String(centerX))\n          this.currentCircle.setAttribute('cy', String(centerY))\n          this.currentCircle.setAttribute('r', String(radius))\n        }\n\n        const onMouseUpCircle = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveCircle)\n          document.removeEventListener('mouseup', onMouseUpCircle)\n\n          if (!this.currentCircle || !this.circleStartPoint) {\n            this.currentCircle = null\n            this.circleStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          if (radius === 0) {\n            this.root.removeChild(this.currentCircle)\n          } else {\n            this.currentCircle.setAttribute('cx', String(centerX))\n            this.currentCircle.setAttribute('cy', String(centerY))\n            this.currentCircle.setAttribute('r', String(radius))\n          }\n\n          this.currentCircle = null\n          this.circleStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveCircle)\n        document.addEventListener('mouseup', onMouseUpCircle)\n      } else if (this.toolkit.operation === 'ellipse') {\n        const point = this.getSvgPoint(e)\n        this.ellipseStartPoint = point\n\n        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n        ellipse.setAttribute('cx', String(point.x))\n        ellipse.setAttribute('cy', String(point.y))\n        ellipse.setAttribute('rx', '0')\n        ellipse.setAttribute('ry', '0')\n        ellipse.setAttribute('stroke', this.toolkit.color)\n        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        ellipse.setAttribute('fill', '#ffffff')\n\n        this.currentEllipse = ellipse\n        this.root.appendChild(ellipse)\n\n        const onMouseMoveEllipse = (moveEvent) => {\n          if (!this.currentEllipse || !this.ellipseStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          this.currentEllipse.setAttribute('cx', String(centerX))\n          this.currentEllipse.setAttribute('cy', String(centerY))\n          this.currentEllipse.setAttribute('rx', String(rx))\n          this.currentEllipse.setAttribute('ry', String(ry))\n        }\n\n        const onMouseUpEllipse = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveEllipse)\n          document.removeEventListener('mouseup', onMouseUpEllipse)\n\n          if (!this.currentEllipse || !this.ellipseStartPoint) {\n            this.currentEllipse = null\n            this.ellipseStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          if (rx === 0 && ry === 0) {\n            this.root.removeChild(this.currentEllipse)\n          } else {\n            this.currentEllipse.setAttribute('cx', String(centerX))\n            this.currentEllipse.setAttribute('cy', String(centerY))\n            this.currentEllipse.setAttribute('rx', String(rx))\n            this.currentEllipse.setAttribute('ry', String(ry))\n          }\n\n          this.currentEllipse = null\n          this.ellipseStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveEllipse)\n        document.addEventListener('mouseup', onMouseUpEllipse)\n      }\n    })\n\n    this.root.addEventListener('click', (e) => {\n      if (this.toolkit.operation === 'delete') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          this.root.removeChild(target)\n        }\n      } else if (this.toolkit.operation === 'fill') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          target.setAttribute('fill', this.toolkit.color)\n        }\n      }\n    })\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  getSvgPoint(e) {\n    if (!this.root) {\n      return { x: e.clientX, y: e.clientY }\n    }\n    const rect = this.root.getBoundingClientRect()\n    return {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top,\n    }\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.js,common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 32 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:22:1 › fill rect ─────────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"50\" y=\"50\" width=\"50\" height=\"50\" fill=\"#ffffff\" stroke=\"#000000\" stroke-width=\"9\"></rect>\n          - unexpected value \"#ffffff\"\n      32 |\n      33 |   // Fill\n    > 34 |   await expect(rect).toHaveAttribute('fill', 'white')\n         |                      ^\n      35 |   await page.locator('.fill').click()\n      36 |   await rect.click()\n      37 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:34:22\n    Error Context: test-results/task-6-fill-rect-chromium/error-context.md\n  2) [chromium] › test/task-6.spec.js:41:1 › fill ellipse ──────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse cx=\"75\" cy=\"75\" rx=\"25\" ry=\"25\" fill=\"#ffffff\" stroke=\"#000000\" stroke-width=\"9\"></ellipse>\n          - unexpected value \"#ffffff\"\n      51 |\n      52 |   // Fill\n    > 53 |   await expect(ellipse).toHaveAttribute('fill', 'white')\n         |                         ^\n      54 |   await page.locator('.fill').click()\n      55 |   await ellipse.click()\n      56 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:53:25\n    Error Context: test-results/task-6-fill-ellipse-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-6.spec.js:22:1 › fill rect ──────────────────────────────────────────────\n    [chromium] › test/task-6.spec.js:41:1 › fill ellipse ───────────────────────────────────────────\n  30 passed (7.3s)"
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
/common/Canvas.js
import { Toolkit } from './Toolkit'

export class Canvas {
  /**
   * @param {string} canvasSelector
   * @param {Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    /** @type {SVGSVGElement | null} */
    // @ts-ignore
    this.root = document.querySelector(canvasSelector)
    this.toolkit = toolkit

    /** @type {SVGLineElement | null} */
    this.currentLine = null
    /** @type {{ x: number, y: number } | null} */
    this.startPoint = null

    /** @type {SVGRectElement | null} */
    this.currentRect = null
    /** @type {{ x: number, y: number } | null} */
    this.rectStartPoint = null

    /** @type {SVGCircleElement | null} */
    this.currentCircle = null
    /** @type {{ x: number, y: number } | null} */
    this.circleStartPoint = null

    /** @type {SVGEllipseElement | null} */
    this.currentEllipse = null
    /** @type {{ x: number, y: number } | null} */
    this.ellipseStartPoint = null

    this.bindEvents()
  }

  bindEvents() {
    if (!this.root) return

    this.root.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation === 'line') {
        const point = this.getSvgPoint(e)
        this.startPoint = point

        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
        line.setAttribute('x1', String(point.x))
        line.setAttribute('y1', String(point.y))
        line.setAttribute('x2', String(point.x))
        line.setAttribute('y2', String(point.y))
        line.setAttribute('stroke', this.toolkit.color)
        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        line.setAttribute('stroke-linecap', 'round')
        line.setAttribute('fill', 'white')

        this.currentLine = line
        this.root.appendChild(line)

        const onMouseMove = (moveEvent) => {
          if (!this.currentLine) return
          const movePoint = this.getSvgPoint(moveEvent)
          this.currentLine.setAttribute('x2', String(movePoint.x))
          this.currentLine.setAttribute('y2', String(movePoint.y))
        }

        const onMouseUp = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMove)
          document.removeEventListener('mouseup', onMouseUp)

          if (!this.currentLine || !this.startPoint) {
            this.currentLine = null
            this.startPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          this.currentLine.setAttribute('x2', String(endPoint.x))
          this.currentLine.setAttribute('y2', String(endPoint.y))

          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {
            this.root.removeChild(this.currentLine)
          }

          this.currentLine = null
          this.startPoint = null
        }

        document.addEventListener('mousemove', onMouseMove)
        document.addEventListener('mouseup', onMouseUp)
      } else if (this.toolkit.operation === 'rect') {
        const point = this.getSvgPoint(e)
        this.rectStartPoint = point

        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
        rect.setAttribute('x', String(point.x))
        rect.setAttribute('y', String(point.y))
        rect.setAttribute('width', '0')
        rect.setAttribute('height', '0')
        rect.setAttribute('stroke', this.toolkit.color)
        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        rect.setAttribute('fill', 'white')

        this.currentRect = rect
        this.root.appendChild(rect)

        const onMouseMoveRect = (moveEvent) => {
          if (!this.currentRect || !this.rectStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)
          const x = Math.min(this.rectStartPoint.x, movePoint.x)
          const y = Math.min(this.rectStartPoint.y, movePoint.y)
          const width = Math.abs(movePoint.x - this.rectStartPoint.x)
          const height = Math.abs(movePoint.y - this.rectStartPoint.y)

          this.currentRect.setAttribute('x', String(x))
          this.currentRect.setAttribute('y', String(y))
          this.currentRect.setAttribute('width', String(width))
          this.currentRect.setAttribute('height', String(height))
        }

        const onMouseUpRect = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveRect)
          document.removeEventListener('mouseup', onMouseUpRect)

          if (!this.currentRect || !this.rectStartPoint) {
            this.currentRect = null
            this.rectStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          const x = Math.min(this.rectStartPoint.x, endPoint.x)
          const y = Math.min(this.rectStartPoint.y, endPoint.y)
          const width = Math.abs(endPoint.x - this.rectStartPoint.x)
          const height = Math.abs(endPoint.y - this.rectStartPoint.y)

          if (width === 0 && height === 0) {
            this.root.removeChild(this.currentRect)
          } else {
            this.currentRect.setAttribute('x', String(x))
            this.currentRect.setAttribute('y', String(y))
            this.currentRect.setAttribute('width', String(width))
            this.currentRect.setAttribute('height', String(height))
          }

          this.currentRect = null
          this.rectStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveRect)
        document.addEventListener('mouseup', onMouseUpRect)
      } else if (this.toolkit.operation === 'circle') {
        const point = this.getSvgPoint(e)
        this.circleStartPoint = point

        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
        circle.setAttribute('cx', String(point.x))
        circle.setAttribute('cy', String(point.y))
        circle.setAttribute('r', '0')
        circle.setAttribute('stroke', this.toolkit.color)
        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        circle.setAttribute('fill', 'white')

        this.currentCircle = circle
        this.root.appendChild(circle)

        const onMouseMoveCircle = (moveEvent) => {
          if (!this.currentCircle || !this.circleStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          this.currentCircle.setAttribute('cx', String(centerX))
          this.currentCircle.setAttribute('cy', String(centerY))
          this.currentCircle.setAttribute('r', String(radius))
        }

        const onMouseUpCircle = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveCircle)
          document.removeEventListener('mouseup', onMouseUpCircle)

          if (!this.currentCircle || !this.circleStartPoint) {
            this.currentCircle = null
            this.circleStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          if (radius === 0) {
            this.root.removeChild(this.currentCircle)
          } else {
            this.currentCircle.setAttribute('cx', String(centerX))
            this.currentCircle.setAttribute('cy', String(centerY))
            this.currentCircle.setAttribute('r', String(radius))
          }

          this.currentCircle = null
          this.circleStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveCircle)
        document.addEventListener('mouseup', onMouseUpCircle)
      } else if (this.toolkit.operation === 'ellipse') {
        const point = this.getSvgPoint(e)
        this.ellipseStartPoint = point

        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
        ellipse.setAttribute('cx', String(point.x))
        ellipse.setAttribute('cy', String(point.y))
        ellipse.setAttribute('rx', '0')
        ellipse.setAttribute('ry', '0')
        ellipse.setAttribute('stroke', this.toolkit.color)
        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        ellipse.setAttribute('fill', 'white')

        this.currentEllipse = ellipse
        this.root.appendChild(ellipse)

        const onMouseMoveEllipse = (moveEvent) => {
          if (!this.currentEllipse || !this.ellipseStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          this.currentEllipse.setAttribute('cx', String(centerX))
          this.currentEllipse.setAttribute('cy', String(centerY))
          this.currentEllipse.setAttribute('rx', String(rx))
          this.currentEllipse.setAttribute('ry', String(ry))
        }

        const onMouseUpEllipse = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveEllipse)
          document.removeEventListener('mouseup', onMouseUpEllipse)

          if (!this.currentEllipse || !this.ellipseStartPoint) {
            this.currentEllipse = null
            this.ellipseStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          if (rx === 0 && ry === 0) {
            this.root.removeChild(this.currentEllipse)
          } else {
            this.currentEllipse.setAttribute('cx', String(centerX))
            this.currentEllipse.setAttribute('cy', String(centerY))
            this.currentEllipse.setAttribute('rx', String(rx))
            this.currentEllipse.setAttribute('ry', String(ry))
          }

          this.currentEllipse = null
          this.ellipseStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveEllipse)
        document.addEventListener('mouseup', onMouseUpEllipse)
      }
    })

    this.root.addEventListener('click', (e) => {
      if (this.toolkit.operation === 'delete') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          this.root.removeChild(target)
        }
      } else if (this.toolkit.operation === 'fill') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          target.setAttribute('fill', this.toolkit.color)
        }
      }
    })
  }

  /**
   * @param {MouseEvent} e
   */
  getSvgPoint(e) {
    if (!this.root) {
      return { x: e.clientX, y: e.clientY }
    }
    const rect = this.root.getBoundingClientRect()
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top,
    }
  }
}

```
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
import { Canvas } from './common/Canvas'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = new Canvas('.canvas', toolkit)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { Toolkit } from './Toolkit'\n\nexport class Canvas {\n  /**\n   * @param {string} canvasSelector\n   * @param {Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    /** @type {SVGSVGElement | null} */\n    // @ts-ignore\n    this.root = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n\n    /** @type {SVGLineElement | null} */\n    this.currentLine = null\n    /** @type {{ x: number, y: number } | null} */\n    this.startPoint = null\n\n    /** @type {SVGRectElement | null} */\n    this.currentRect = null\n    /** @type {{ x: number, y: number } | null} */\n    this.rectStartPoint = null\n\n    /** @type {SVGCircleElement | null} */\n    this.currentCircle = null\n    /** @type {{ x: number, y: number } | null} */\n    this.circleStartPoint = null\n\n    /** @type {SVGEllipseElement | null} */\n    this.currentEllipse = null\n    /** @type {{ x: number, y: number } | null} */\n    this.ellipseStartPoint = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    if (!this.root) return\n\n    this.root.addEventListener('mousedown', (e) => {\n      if (this.toolkit.operation === 'line') {\n        const point = this.getSvgPoint(e)\n        this.startPoint = point\n\n        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n        line.setAttribute('x1', String(point.x))\n        line.setAttribute('y1', String(point.y))\n        line.setAttribute('x2', String(point.x))\n        line.setAttribute('y2', String(point.y))\n        line.setAttribute('stroke', this.toolkit.color)\n        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        line.setAttribute('stroke-linecap', 'round')\n        line.setAttribute('fill', 'white')\n\n        this.currentLine = line\n        this.root.appendChild(line)\n\n        const onMouseMove = (moveEvent) => {\n          if (!this.currentLine) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          this.currentLine.setAttribute('x2', String(movePoint.x))\n          this.currentLine.setAttribute('y2', String(movePoint.y))\n        }\n\n        const onMouseUp = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMove)\n          document.removeEventListener('mouseup', onMouseUp)\n\n          if (!this.currentLine || !this.startPoint) {\n            this.currentLine = null\n            this.startPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          this.currentLine.setAttribute('x2', String(endPoint.x))\n          this.currentLine.setAttribute('y2', String(endPoint.y))\n\n          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {\n            this.root.removeChild(this.currentLine)\n          }\n\n          this.currentLine = null\n          this.startPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMove)\n        document.addEventListener('mouseup', onMouseUp)\n      } else if (this.toolkit.operation === 'rect') {\n        const point = this.getSvgPoint(e)\n        this.rectStartPoint = point\n\n        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n        rect.setAttribute('x', String(point.x))\n        rect.setAttribute('y', String(point.y))\n        rect.setAttribute('width', '0')\n        rect.setAttribute('height', '0')\n        rect.setAttribute('stroke', this.toolkit.color)\n        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        rect.setAttribute('fill', 'white')\n\n        this.currentRect = rect\n        this.root.appendChild(rect)\n\n        const onMouseMoveRect = (moveEvent) => {\n          if (!this.currentRect || !this.rectStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          const x = Math.min(this.rectStartPoint.x, movePoint.x)\n          const y = Math.min(this.rectStartPoint.y, movePoint.y)\n          const width = Math.abs(movePoint.x - this.rectStartPoint.x)\n          const height = Math.abs(movePoint.y - this.rectStartPoint.y)\n\n          this.currentRect.setAttribute('x', String(x))\n          this.currentRect.setAttribute('y', String(y))\n          this.currentRect.setAttribute('width', String(width))\n          this.currentRect.setAttribute('height', String(height))\n        }\n\n        const onMouseUpRect = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveRect)\n          document.removeEventListener('mouseup', onMouseUpRect)\n\n          if (!this.currentRect || !this.rectStartPoint) {\n            this.currentRect = null\n            this.rectStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          const x = Math.min(this.rectStartPoint.x, endPoint.x)\n          const y = Math.min(this.rectStartPoint.y, endPoint.y)\n          const width = Math.abs(endPoint.x - this.rectStartPoint.x)\n          const height = Math.abs(endPoint.y - this.rectStartPoint.y)\n\n          if (width === 0 && height === 0) {\n            this.root.removeChild(this.currentRect)\n          } else {\n            this.currentRect.setAttribute('x', String(x))\n            this.currentRect.setAttribute('y', String(y))\n            this.currentRect.setAttribute('width', String(width))\n            this.currentRect.setAttribute('height', String(height))\n          }\n\n          this.currentRect = null\n          this.rectStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveRect)\n        document.addEventListener('mouseup', onMouseUpRect)\n      } else if (this.toolkit.operation === 'circle') {\n        const point = this.getSvgPoint(e)\n        this.circleStartPoint = point\n\n        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n        circle.setAttribute('cx', String(point.x))\n        circle.setAttribute('cy', String(point.y))\n        circle.setAttribute('r', '0')\n        circle.setAttribute('stroke', this.toolkit.color)\n        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        circle.setAttribute('fill', 'white')\n\n        this.currentCircle = circle\n        this.root.appendChild(circle)\n\n        const onMouseMoveCircle = (moveEvent) => {\n          if (!this.currentCircle || !this.circleStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          this.currentCircle.setAttribute('cx', String(centerX))\n          this.currentCircle.setAttribute('cy', String(centerY))\n          this.currentCircle.setAttribute('r', String(radius))\n        }\n\n        const onMouseUpCircle = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveCircle)\n          document.removeEventListener('mouseup', onMouseUpCircle)\n\n          if (!this.currentCircle || !this.circleStartPoint) {\n            this.currentCircle = null\n            this.circleStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          if (radius === 0) {\n            this.root.removeChild(this.currentCircle)\n          } else {\n            this.currentCircle.setAttribute('cx', String(centerX))\n            this.currentCircle.setAttribute('cy', String(centerY))\n            this.currentCircle.setAttribute('r', String(radius))\n          }\n\n          this.currentCircle = null\n          this.circleStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveCircle)\n        document.addEventListener('mouseup', onMouseUpCircle)\n      } else if (this.toolkit.operation === 'ellipse') {\n        const point = this.getSvgPoint(e)\n        this.ellipseStartPoint = point\n\n        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n        ellipse.setAttribute('cx', String(point.x))\n        ellipse.setAttribute('cy', String(point.y))\n        ellipse.setAttribute('rx', '0')\n        ellipse.setAttribute('ry', '0')\n        ellipse.setAttribute('stroke', this.toolkit.color)\n        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        ellipse.setAttribute('fill', 'white')\n\n        this.currentEllipse = ellipse\n        this.root.appendChild(ellipse)\n\n        const onMouseMoveEllipse = (moveEvent) => {\n          if (!this.currentEllipse || !this.ellipseStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          this.currentEllipse.setAttribute('cx', String(centerX))\n          this.currentEllipse.setAttribute('cy', String(centerY))\n          this.currentEllipse.setAttribute('rx', String(rx))\n          this.currentEllipse.setAttribute('ry', String(ry))\n        }\n\n        const onMouseUpEllipse = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveEllipse)\n          document.removeEventListener('mouseup', onMouseUpEllipse)\n\n          if (!this.currentEllipse || !this.ellipseStartPoint) {\n            this.currentEllipse = null\n            this.ellipseStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          if (rx === 0 && ry === 0) {\n            this.root.removeChild(this.currentEllipse)\n          } else {\n            this.currentEllipse.setAttribute('cx', String(centerX))\n            this.currentEllipse.setAttribute('cy', String(centerY))\n            this.currentEllipse.setAttribute('rx', String(rx))\n            this.currentEllipse.setAttribute('ry', String(ry))\n          }\n\n          this.currentEllipse = null\n          this.ellipseStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveEllipse)\n        document.addEventListener('mouseup', onMouseUpEllipse)\n      }\n    })\n\n    this.root.addEventListener('click', (e) => {\n      if (this.toolkit.operation === 'delete') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          this.root.removeChild(target)\n        }\n      } else if (this.toolkit.operation === 'fill') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          target.setAttribute('fill', this.toolkit.color)\n        }\n      }\n    })\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  getSvgPoint(e) {\n    if (!this.root) {\n      return { x: e.clientX, y: e.clientY }\n    }\n    const rect = this.root.getBoundingClientRect()\n    return {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top,\n    }\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/Canvas.js
import { Toolkit } from './Toolkit'

export class Canvas {
  /**
   * @param {string} canvasSelector
   * @param {Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    /** @type {SVGSVGElement | null} */
    // @ts-ignore
    this.root = document.querySelector(canvasSelector)
    this.toolkit = toolkit

    /** @type {SVGLineElement | null} */
    this.currentLine = null
    /** @type {{ x: number, y: number } | null} */
    this.startPoint = null

    /** @type {SVGRectElement | null} */
    this.currentRect = null
    /** @type {{ x: number, y: number } | null} */
    this.rectStartPoint = null

    /** @type {SVGCircleElement | null} */
    this.currentCircle = null
    /** @type {{ x: number, y: number } | null} */
    this.circleStartPoint = null

    /** @type {SVGEllipseElement | null} */
    this.currentEllipse = null
    /** @type {{ x: number, y: number } | null} */
    this.ellipseStartPoint = null

    this.bindEvents()
  }

  bindEvents() {
    if (!this.root) return

    this.root.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation === 'line') {
        const point = this.getSvgPoint(e)
        this.startPoint = point

        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
        line.setAttribute('x1', String(point.x))
        line.setAttribute('y1', String(point.y))
        line.setAttribute('x2', String(point.x))
        line.setAttribute('y2', String(point.y))
        line.setAttribute('stroke', this.toolkit.color)
        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        line.setAttribute('stroke-linecap', 'round')
        line.setAttribute('fill', 'white')

        this.currentLine = line
        this.root.appendChild(line)

        const onMouseMove = (moveEvent) => {
          if (!this.currentLine) return
          const movePoint = this.getSvgPoint(moveEvent)
          this.currentLine.setAttribute('x2', String(movePoint.x))
          this.currentLine.setAttribute('y2', String(movePoint.y))
        }

        const onMouseUp = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMove)
          document.removeEventListener('mouseup', onMouseUp)

          if (!this.currentLine || !this.startPoint) {
            this.currentLine = null
            this.startPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          this.currentLine.setAttribute('x2', String(endPoint.x))
          this.currentLine.setAttribute('y2', String(endPoint.y))

          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {
            this.root.removeChild(this.currentLine)
          }

          this.currentLine = null
          this.startPoint = null
        }

        document.addEventListener('mousemove', onMouseMove)
        document.addEventListener('mouseup', onMouseUp)
      } else if (this.toolkit.operation === 'rect') {
        const point = this.getSvgPoint(e)
        this.rectStartPoint = point

        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
        rect.setAttribute('x', String(point.x))
        rect.setAttribute('y', String(point.y))
        rect.setAttribute('width', '0')
        rect.setAttribute('height', '0')
        rect.setAttribute('stroke', this.toolkit.color)
        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        rect.setAttribute('fill', 'white')

        this.currentRect = rect
        this.root.appendChild(rect)

        const onMouseMoveRect = (moveEvent) => {
          if (!this.currentRect || !this.rectStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)
          const x = Math.min(this.rectStartPoint.x, movePoint.x)
          const y = Math.min(this.rectStartPoint.y, movePoint.y)
          const width = Math.abs(movePoint.x - this.rectStartPoint.x)
          const height = Math.abs(movePoint.y - this.rectStartPoint.y)

          this.currentRect.setAttribute('x', String(x))
          this.currentRect.setAttribute('y', String(y))
          this.currentRect.setAttribute('width', String(width))
          this.currentRect.setAttribute('height', String(height))
        }

        const onMouseUpRect = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveRect)
          document.removeEventListener('mouseup', onMouseUpRect)

          if (!this.currentRect || !this.rectStartPoint) {
            this.currentRect = null
            this.rectStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          const x = Math.min(this.rectStartPoint.x, endPoint.x)
          const y = Math.min(this.rectStartPoint.y, endPoint.y)
          const width = Math.abs(endPoint.x - this.rectStartPoint.x)
          const height = Math.abs(endPoint.y - this.rectStartPoint.y)

          if (width === 0 && height === 0) {
            this.root.removeChild(this.currentRect)
          } else {
            this.currentRect.setAttribute('x', String(x))
            this.currentRect.setAttribute('y', String(y))
            this.currentRect.setAttribute('width', String(width))
            this.currentRect.setAttribute('height', String(height))
          }

          this.currentRect = null
          this.rectStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveRect)
        document.addEventListener('mouseup', onMouseUpRect)
      } else if (this.toolkit.operation === 'circle') {
        const point = this.getSvgPoint(e)
        this.circleStartPoint = point

        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
        circle.setAttribute('cx', String(point.x))
        circle.setAttribute('cy', String(point.y))
        circle.setAttribute('r', '0')
        circle.setAttribute('stroke', this.toolkit.color)
        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        circle.setAttribute('fill', 'white')

        this.currentCircle = circle
        this.root.appendChild(circle)

        const onMouseMoveCircle = (moveEvent) => {
          if (!this.currentCircle || !this.circleStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          this.currentCircle.setAttribute('cx', String(centerX))
          this.currentCircle.setAttribute('cy', String(centerY))
          this.currentCircle.setAttribute('r', String(radius))
        }

        const onMouseUpCircle = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveCircle)
          document.removeEventListener('mouseup', onMouseUpCircle)

          if (!this.currentCircle || !this.circleStartPoint) {
            this.currentCircle = null
            this.circleStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          if (radius === 0) {
            this.root.removeChild(this.currentCircle)
          } else {
            this.currentCircle.setAttribute('cx', String(centerX))
            this.currentCircle.setAttribute('cy', String(centerY))
            this.currentCircle.setAttribute('r', String(radius))
          }

          this.currentCircle = null
          this.circleStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveCircle)
        document.addEventListener('mouseup', onMouseUpCircle)
      } else if (this.toolkit.operation === 'ellipse') {
        const point = this.getSvgPoint(e)
        this.ellipseStartPoint = point

        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
        ellipse.setAttribute('cx', String(point.x))
        ellipse.setAttribute('cy', String(point.y))
        ellipse.setAttribute('rx', '0')
        ellipse.setAttribute('ry', '0')
        ellipse.setAttribute('stroke', this.toolkit.color)
        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        ellipse.setAttribute('fill', 'white')

        this.currentEllipse = ellipse
        this.root.appendChild(ellipse)

        const onMouseMoveEllipse = (moveEvent) => {
          if (!this.currentEllipse || !this.ellipseStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          this.currentEllipse.setAttribute('cx', String(centerX))
          this.currentEllipse.setAttribute('cy', String(centerY))
          this.currentEllipse.setAttribute('rx', String(rx))
          this.currentEllipse.setAttribute('ry', String(ry))
        }

        const onMouseUpEllipse = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveEllipse)
          document.removeEventListener('mouseup', onMouseUpEllipse)

          if (!this.currentEllipse || !this.ellipseStartPoint) {
            this.currentEllipse = null
            this.ellipseStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          if (rx === 0 && ry === 0) {
            this.root.removeChild(this.currentEllipse)
          } else {
            this.currentEllipse.setAttribute('cx', String(centerX))
            this.currentEllipse.setAttribute('cy', String(centerY))
            this.currentEllipse.setAttribute('rx', String(rx))
            this.currentEllipse.setAttribute('ry', String(ry))
          }

          this.currentEllipse = null
          this.ellipseStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveEllipse)
        document.addEventListener('mouseup', onMouseUpEllipse)
      }
    })

    this.root.addEventListener('click', (e) => {
      if (this.toolkit.operation === 'delete') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          this.root.removeChild(target)
        }
      } else if (this.toolkit.operation === 'fill') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          target.setAttribute('fill', this.toolkit.color)
        }
      } else if (this.toolkit.operation === 'copy') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          const clone = /** @type {SVGElement} */ (target.cloneNode(true))

          const dx = 20
          const dy = 20

          if (clone instanceof SVGLineElement) {
            const x1 = parseFloat(clone.getAttribute('x1') || '0') + dx
            const y1 = parseFloat(clone.getAttribute('y1') || '0') + dy
            const x2 = parseFloat(clone.getAttribute('x2') || '0') + dx
            const y2 = parseFloat(clone.getAttribute('y2') || '0') + dy
            clone.setAttribute('x1', String(x1))
            clone.setAttribute('y1', String(y1))
            clone.setAttribute('x2', String(x2))
            clone.setAttribute('y2', String(y2))
          } else if (clone instanceof SVGRectElement) {
            const x = parseFloat(clone.getAttribute('x') || '0') + dx
            const y = parseFloat(clone.getAttribute('y') || '0') + dy
            clone.setAttribute('x', String(x))
            clone.setAttribute('y', String(y))
          } else if (clone instanceof SVGCircleElement) {
            const cx = parseFloat(clone.getAttribute('cx') || '0') + dx
            const cy = parseFloat(clone.getAttribute('cy') || '0') + dy
            clone.setAttribute('cx', String(cx))
            clone.setAttribute('cy', String(cy))
          } else if (clone instanceof SVGEllipseElement) {
            const cx = parseFloat(clone.getAttribute('cx') || '0') + dx
            const cy = parseFloat(clone.getAttribute('cy') || '0') + dy
            clone.setAttribute('cx', String(cx))
            clone.setAttribute('cy', String(cy))
          } else {
            const x = parseFloat(clone.getAttribute('x') || '0') + dx
            const y = parseFloat(clone.getAttribute('y') || '0') + dy
            if (!Number.isNaN(x)) {
              clone.setAttribute('x', String(x))
            }
            if (!Number.isNaN(y)) {
              clone.setAttribute('y', String(y))
            }
          }

          this.root.appendChild(clone)
        }
      }
    })
  }

  /**
   * @param {MouseEvent} e
   */
  getSvgPoint(e) {
    if (!this.root) {
      return { x: e.clientX, y: e.clientY }
    }
    const rect = this.root.getBoundingClientRect()
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top,
    }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { Toolkit } from './Toolkit'\n\nexport class Canvas {\n  /**\n   * @param {string} canvasSelector\n   * @param {Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    /** @type {SVGSVGElement | null} */\n    // @ts-ignore\n    this.root = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n\n    /** @type {SVGLineElement | null} */\n    this.currentLine = null\n    /** @type {{ x: number, y: number } | null} */\n    this.startPoint = null\n\n    /** @type {SVGRectElement | null} */\n    this.currentRect = null\n    /** @type {{ x: number, y: number } | null} */\n    this.rectStartPoint = null\n\n    /** @type {SVGCircleElement | null} */\n    this.currentCircle = null\n    /** @type {{ x: number, y: number } | null} */\n    this.circleStartPoint = null\n\n    /** @type {SVGEllipseElement | null} */\n    this.currentEllipse = null\n    /** @type {{ x: number, y: number } | null} */\n    this.ellipseStartPoint = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    if (!this.root) return\n\n    this.root.addEventListener('mousedown', (e) => {\n      if (this.toolkit.operation === 'line') {\n        const point = this.getSvgPoint(e)\n        this.startPoint = point\n\n        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n        line.setAttribute('x1', String(point.x))\n        line.setAttribute('y1', String(point.y))\n        line.setAttribute('x2', String(point.x))\n        line.setAttribute('y2', String(point.y))\n        line.setAttribute('stroke', this.toolkit.color)\n        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        line.setAttribute('stroke-linecap', 'round')\n        line.setAttribute('fill', 'white')\n\n        this.currentLine = line\n        this.root.appendChild(line)\n\n        const onMouseMove = (moveEvent) => {\n          if (!this.currentLine) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          this.currentLine.setAttribute('x2', String(movePoint.x))\n          this.currentLine.setAttribute('y2', String(movePoint.y))\n        }\n\n        const onMouseUp = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMove)\n          document.removeEventListener('mouseup', onMouseUp)\n\n          if (!this.currentLine || !this.startPoint) {\n            this.currentLine = null\n            this.startPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          this.currentLine.setAttribute('x2', String(endPoint.x))\n          this.currentLine.setAttribute('y2', String(endPoint.y))\n\n          if (this.startPoint.x === endPoint.x && this.startPoint.y === endPoint.y) {\n            this.root.removeChild(this.currentLine)\n          }\n\n          this.currentLine = null\n          this.startPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMove)\n        document.addEventListener('mouseup', onMouseUp)\n      } else if (this.toolkit.operation === 'rect') {\n        const point = this.getSvgPoint(e)\n        this.rectStartPoint = point\n\n        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n        rect.setAttribute('x', String(point.x))\n        rect.setAttribute('y', String(point.y))\n        rect.setAttribute('width', '0')\n        rect.setAttribute('height', '0')\n        rect.setAttribute('stroke', this.toolkit.color)\n        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        rect.setAttribute('fill', 'white')\n\n        this.currentRect = rect\n        this.root.appendChild(rect)\n\n        const onMouseMoveRect = (moveEvent) => {\n          if (!this.currentRect || !this.rectStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          const x = Math.min(this.rectStartPoint.x, movePoint.x)\n          const y = Math.min(this.rectStartPoint.y, movePoint.y)\n          const width = Math.abs(movePoint.x - this.rectStartPoint.x)\n          const height = Math.abs(movePoint.y - this.rectStartPoint.y)\n\n          this.currentRect.setAttribute('x', String(x))\n          this.currentRect.setAttribute('y', String(y))\n          this.currentRect.setAttribute('width', String(width))\n          this.currentRect.setAttribute('height', String(height))\n        }\n\n        const onMouseUpRect = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveRect)\n          document.removeEventListener('mouseup', onMouseUpRect)\n\n          if (!this.currentRect || !this.rectStartPoint) {\n            this.currentRect = null\n            this.rectStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          const x = Math.min(this.rectStartPoint.x, endPoint.x)\n          const y = Math.min(this.rectStartPoint.y, endPoint.y)\n          const width = Math.abs(endPoint.x - this.rectStartPoint.x)\n          const height = Math.abs(endPoint.y - this.rectStartPoint.y)\n\n          if (width === 0 && height === 0) {\n            this.root.removeChild(this.currentRect)\n          } else {\n            this.currentRect.setAttribute('x', String(x))\n            this.currentRect.setAttribute('y', String(y))\n            this.currentRect.setAttribute('width', String(width))\n            this.currentRect.setAttribute('height', String(height))\n          }\n\n          this.currentRect = null\n          this.rectStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveRect)\n        document.addEventListener('mouseup', onMouseUpRect)\n      } else if (this.toolkit.operation === 'circle') {\n        const point = this.getSvgPoint(e)\n        this.circleStartPoint = point\n\n        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n        circle.setAttribute('cx', String(point.x))\n        circle.setAttribute('cy', String(point.y))\n        circle.setAttribute('r', '0')\n        circle.setAttribute('stroke', this.toolkit.color)\n        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        circle.setAttribute('fill', 'white')\n\n        this.currentCircle = circle\n        this.root.appendChild(circle)\n\n        const onMouseMoveCircle = (moveEvent) => {\n          if (!this.currentCircle || !this.circleStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          this.currentCircle.setAttribute('cx', String(centerX))\n          this.currentCircle.setAttribute('cy', String(centerY))\n          this.currentCircle.setAttribute('r', String(radius))\n        }\n\n        const onMouseUpCircle = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveCircle)\n          document.removeEventListener('mouseup', onMouseUpCircle)\n\n          if (!this.currentCircle || !this.circleStartPoint) {\n            this.currentCircle = null\n            this.circleStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          if (radius === 0) {\n            this.root.removeChild(this.currentCircle)\n          } else {\n            this.currentCircle.setAttribute('cx', String(centerX))\n            this.currentCircle.setAttribute('cy', String(centerY))\n            this.currentCircle.setAttribute('r', String(radius))\n          }\n\n          this.currentCircle = null\n          this.circleStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveCircle)\n        document.addEventListener('mouseup', onMouseUpCircle)\n      } else if (this.toolkit.operation === 'ellipse') {\n        const point = this.getSvgPoint(e)\n        this.ellipseStartPoint = point\n\n        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n        ellipse.setAttribute('cx', String(point.x))\n        ellipse.setAttribute('cy', String(point.y))\n        ellipse.setAttribute('rx', '0')\n        ellipse.setAttribute('ry', '0')\n        ellipse.setAttribute('stroke', this.toolkit.color)\n        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        ellipse.setAttribute('fill', 'white')\n\n        this.currentEllipse = ellipse\n        this.root.appendChild(ellipse)\n\n        const onMouseMoveEllipse = (moveEvent) => {\n          if (!this.currentEllipse || !this.ellipseStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          this.currentEllipse.setAttribute('cx', String(centerX))\n          this.currentEllipse.setAttribute('cy', String(centerY))\n          this.currentEllipse.setAttribute('rx', String(rx))\n          this.currentEllipse.setAttribute('ry', String(ry))\n        }\n\n        const onMouseUpEllipse = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveEllipse)\n          document.removeEventListener('mouseup', onMouseUpEllipse)\n\n          if (!this.currentEllipse || !this.ellipseStartPoint) {\n            this.currentEllipse = null\n            this.ellipseStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          if (rx === 0 && ry === 0) {\n            this.root.removeChild(this.currentEllipse)\n          } else {\n            this.currentEllipse.setAttribute('cx', String(centerX))\n            this.currentEllipse.setAttribute('cy', String(centerY))\n            this.currentEllipse.setAttribute('rx', String(rx))\n            this.currentEllipse.setAttribute('ry', String(ry))\n          }\n\n          this.currentEllipse = null\n          this.ellipseStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveEllipse)\n        document.addEventListener('mouseup', onMouseUpEllipse)\n      }\n    })\n\n    this.root.addEventListener('click', (e) => {\n      if (this.toolkit.operation === 'delete') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          this.root.removeChild(target)\n        }\n      } else if (this.toolkit.operation === 'fill') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          target.setAttribute('fill', this.toolkit.color)\n        }\n      } else if (this.toolkit.operation === 'copy') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          const clone = /** @type {SVGElement} */ (target.cloneNode(true))\n\n          const dx = 20\n          const dy = 20\n\n          if (clone instanceof SVGLineElement) {\n            const x1 = parseFloat(clone.getAttribute('x1') || '0') + dx\n            const y1 = parseFloat(clone.getAttribute('y1') || '0') + dy\n            const x2 = parseFloat(clone.getAttribute('x2') || '0') + dx\n            const y2 = parseFloat(clone.getAttribute('y2') || '0') + dy\n            clone.setAttribute('x1', String(x1))\n            clone.setAttribute('y1', String(y1))\n            clone.setAttribute('x2', String(x2))\n            clone.setAttribute('y2', String(y2))\n          } else if (clone instanceof SVGRectElement) {\n            const x = parseFloat(clone.getAttribute('x') || '0') + dx\n            const y = parseFloat(clone.getAttribute('y') || '0') + dy\n            clone.setAttribute('x', String(x))\n            clone.setAttribute('y', String(y))\n          } else if (clone instanceof SVGCircleElement) {\n            const cx = parseFloat(clone.getAttribute('cx') || '0') + dx\n            const cy = parseFloat(clone.getAttribute('cy') || '0') + dy\n            clone.setAttribute('cx', String(cx))\n            clone.setAttribute('cy', String(cy))\n          } else if (clone instanceof SVGEllipseElement) {\n            const cx = parseFloat(clone.getAttribute('cx') || '0') + dx\n            const cy = parseFloat(clone.getAttribute('cy') || '0') + dy\n            clone.setAttribute('cx', String(cx))\n            clone.setAttribute('cy', String(cy))\n          } else {\n            const x = parseFloat(clone.getAttribute('x') || '0') + dx\n            const y = parseFloat(clone.getAttribute('y') || '0') + dy\n            if (!Number.isNaN(x)) {\n              clone.setAttribute('x', String(x))\n            }\n            if (!Number.isNaN(y)) {\n              clone.setAttribute('y', String(y))\n            }\n          }\n\n          this.root.appendChild(clone)\n        }\n      }\n    })\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  getSvgPoint(e) {\n    if (!this.root) {\n      return { x: e.clientX, y: e.clientY }\n    }\n    const rect = this.root.getBoundingClientRect()\n    return {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top,\n    }\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/Canvas.js
import { Toolkit } from './Toolkit'

export class Canvas {
  /**
   * @param {string} canvasSelector
   * @param {Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    /** @type {SVGSVGElement | null} */
    // @ts-ignore
    this.root = document.querySelector(canvasSelector)
    this.toolkit = toolkit

    /** @type {SVGLineElement | null} */
    this.currentLine = null
    /** @type {{ x: number, y: number } | null} */
    this.startPoint = null

    /** @type {SVGRectElement | null} */
    this.currentRect = null
    /** @type {{ x: number, y: number } | null} */
    this.rectStartPoint = null

    /** @type {SVGCircleElement | null} */
    this.currentCircle = null
    /** @type {{ x: number, y: number } | null} */
    this.circleStartPoint = null

    /** @type {SVGEllipseElement | null} */
    this.currentEllipse = null
    /** @type {{ x: number, y: number } | null} */
    this.ellipseStartPoint = null

    this.bindEvents()
  }

  bindEvents() {
    if (!this.root) return

    this.root.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation === 'line') {
        const point = this.getSvgPoint(e)
        this.startPoint = point

        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
        line.setAttribute('x1', String(point.x))
        line.setAttribute('y1', String(point.y))
        line.setAttribute('x2', String(point.x))
        line.setAttribute('y2', String(point.y))
        line.setAttribute('stroke', this.toolkit.color)
        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        line.setAttribute('stroke-linecap', 'round')
        line.setAttribute('fill', 'white')

        this.currentLine = line
        this.root.appendChild(line)

        const onMouseMove = (moveEvent) => {
          if (!this.currentLine) return
          const movePoint = this.getSvgPoint(moveEvent)
          this.currentLine.setAttribute('x2', String(movePoint.x))
          this.currentLine.setAttribute('y2', String(movePoint.y))
        }

        const onMouseUp = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMove)
          document.removeEventListener('mouseup', onMouseUp)

          if (!this.currentLine || !this.startPoint) {
            this.currentLine = null
            this.startPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          this.currentLine.setAttribute('x2', String(endPoint.x))
          this.currentLine.setAttribute('y2', String(endPoint.y))

          const dx = endPoint.x - this.startPoint.x
          const dy = endPoint.y - this.startPoint.y
          const length = Math.sqrt(dx * dx + dy * dy)

          if (length === 0) {
            this.root.removeChild(this.currentLine)
          } else if (length < this.toolkit.lineWidth) {
            const scale = this.toolkit.lineWidth / length
            const newX2 = this.startPoint.x + dx * scale
            const newY2 = this.startPoint.y + dy * scale
            this.currentLine.setAttribute('x2', String(newX2))
            this.currentLine.setAttribute('y2', String(newY2))
          }

          this.currentLine = null
          this.startPoint = null
        }

        document.addEventListener('mousemove', onMouseMove)
        document.addEventListener('mouseup', onMouseUp)
      } else if (this.toolkit.operation === 'rect') {
        const point = this.getSvgPoint(e)
        this.rectStartPoint = point

        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
        rect.setAttribute('x', String(point.x))
        rect.setAttribute('y', String(point.y))
        rect.setAttribute('width', '0')
        rect.setAttribute('height', '0')
        rect.setAttribute('stroke', this.toolkit.color)
        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        rect.setAttribute('fill', 'white')

        this.currentRect = rect
        this.root.appendChild(rect)

        const onMouseMoveRect = (moveEvent) => {
          if (!this.currentRect || !this.rectStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)
          const x = Math.min(this.rectStartPoint.x, movePoint.x)
          const y = Math.min(this.rectStartPoint.y, movePoint.y)
          let width = Math.abs(movePoint.x - this.rectStartPoint.x)
          let height = Math.abs(movePoint.y - this.rectStartPoint.y)

          if (width < this.toolkit.lineWidth) {
            width = this.toolkit.lineWidth
          }
          if (height < this.toolkit.lineWidth) {
            height = this.toolkit.lineWidth
          }

          this.currentRect.setAttribute('x', String(x))
          this.currentRect.setAttribute('y', String(y))
          this.currentRect.setAttribute('width', String(width))
          this.currentRect.setAttribute('height', String(height))
        }

        const onMouseUpRect = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveRect)
          document.removeEventListener('mouseup', onMouseUpRect)

          if (!this.currentRect || !this.rectStartPoint) {
            this.currentRect = null
            this.rectStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          const x = Math.min(this.rectStartPoint.x, endPoint.x)
          const y = Math.min(this.rectStartPoint.y, endPoint.y)
          let width = Math.abs(endPoint.x - this.rectStartPoint.x)
          let height = Math.abs(endPoint.y - this.rectStartPoint.y)

          if (width === 0 && height === 0) {
            this.root.removeChild(this.currentRect)
          } else {
            if (width < this.toolkit.lineWidth) {
              width = this.toolkit.lineWidth
            }
            if (height < this.toolkit.lineWidth) {
              height = this.toolkit.lineWidth
            }
            this.currentRect.setAttribute('x', String(x))
            this.currentRect.setAttribute('y', String(y))
            this.currentRect.setAttribute('width', String(width))
            this.currentRect.setAttribute('height', String(height))
          }

          this.currentRect = null
          this.rectStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveRect)
        document.addEventListener('mouseup', onMouseUpRect)
      } else if (this.toolkit.operation === 'circle') {
        const point = this.getSvgPoint(e)
        this.circleStartPoint = point

        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
        circle.setAttribute('cx', String(point.x))
        circle.setAttribute('cy', String(point.y))
        circle.setAttribute('r', '0')
        circle.setAttribute('stroke', this.toolkit.color)
        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        circle.setAttribute('fill', 'white')

        this.currentCircle = circle
        this.root.appendChild(circle)

        const onMouseMoveCircle = (moveEvent) => {
          if (!this.currentCircle || !this.circleStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          this.currentCircle.setAttribute('cx', String(centerX))
          this.currentCircle.setAttribute('cy', String(centerY))
          this.currentCircle.setAttribute('r', String(radius))
        }

        const onMouseUpCircle = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveCircle)
          document.removeEventListener('mouseup', onMouseUpCircle)

          if (!this.currentCircle || !this.circleStartPoint) {
            this.currentCircle = null
            this.circleStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          if (radius === 0) {
            this.root.removeChild(this.currentCircle)
          } else {
            this.currentCircle.setAttribute('cx', String(centerX))
            this.currentCircle.setAttribute('cy', String(centerY))
            this.currentCircle.setAttribute('r', String(radius))
          }

          this.currentCircle = null
          this.circleStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveCircle)
        document.addEventListener('mouseup', onMouseUpCircle)
      } else if (this.toolkit.operation === 'ellipse') {
        const point = this.getSvgPoint(e)
        this.ellipseStartPoint = point

        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
        ellipse.setAttribute('cx', String(point.x))
        ellipse.setAttribute('cy', String(point.y))
        ellipse.setAttribute('rx', '0')
        ellipse.setAttribute('ry', '0')
        ellipse.setAttribute('stroke', this.toolkit.color)
        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        ellipse.setAttribute('fill', 'white')

        this.currentEllipse = ellipse
        this.root.appendChild(ellipse)

        const onMouseMoveEllipse = (moveEvent) => {
          if (!this.currentEllipse || !this.ellipseStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          this.currentEllipse.setAttribute('cx', String(centerX))
          this.currentEllipse.setAttribute('cy', String(centerY))
          this.currentEllipse.setAttribute('rx', String(rx))
          this.currentEllipse.setAttribute('ry', String(ry))
        }

        const onMouseUpEllipse = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveEllipse)
          document.removeEventListener('mouseup', onMouseUpEllipse)

          if (!this.currentEllipse || !this.ellipseStartPoint) {
            this.currentEllipse = null
            this.ellipseStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          if (rx === 0 && ry === 0) {
            this.root.removeChild(this.currentEllipse)
          } else {
            this.currentEllipse.setAttribute('cx', String(centerX))
            this.currentEllipse.setAttribute('cy', String(centerY))
            this.currentEllipse.setAttribute('rx', String(rx))
            this.currentEllipse.setAttribute('ry', String(ry))
          }

          this.currentEllipse = null
          this.ellipseStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveEllipse)
        document.addEventListener('mouseup', onMouseUpEllipse)
      }
    })

    this.root.addEventListener('click', (e) => {
      if (this.toolkit.operation === 'delete') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          this.root.removeChild(target)
        }
      } else if (this.toolkit.operation === 'fill') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          target.setAttribute('fill', this.toolkit.color)
        }
      } else if (this.toolkit.operation === 'copy') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          const clone = /** @type {SVGElement} */ (target.cloneNode(true))

          const dx = 20
          const dy = 20

          if (clone instanceof SVGLineElement) {
            const x1 = parseFloat(clone.getAttribute('x1') || '0') + dx
            const y1 = parseFloat(clone.getAttribute('y1') || '0') + dy
            const x2 = parseFloat(clone.getAttribute('x2') || '0') + dx
            const y2 = parseFloat(clone.getAttribute('y2') || '0') + dy
            clone.setAttribute('x1', String(x1))
            clone.setAttribute('y1', String(y1))
            clone.setAttribute('x2', String(x2))
            clone.setAttribute('y2', String(y2))
          } else if (clone instanceof SVGRectElement) {
            const x = parseFloat(clone.getAttribute('x') || '0') + dx
            const y = parseFloat(clone.getAttribute('y') || '0') + dy
            clone.setAttribute('x', String(x))
            clone.setAttribute('y', String(y))
          } else if (clone instanceof SVGCircleElement) {
            const cx = parseFloat(clone.getAttribute('cx') || '0') + dx
            const cy = parseFloat(clone.getAttribute('cy') || '0') + dy
            clone.setAttribute('cx', String(cx))
            clone.setAttribute('cy', String(cy))
          } else if (clone instanceof SVGEllipseElement) {
            const cx = parseFloat(clone.getAttribute('cx') || '0') + dx
            const cy = parseFloat(clone.getAttribute('cy') || '0') + dy
            clone.setAttribute('cx', String(cx))
            clone.setAttribute('cy', String(cy))
          } else {
            const x = parseFloat(clone.getAttribute('x') || '0') + dx
            const y = parseFloat(clone.getAttribute('y') || '0') + dy
            if (!Number.isNaN(x)) {
              clone.setAttribute('x', String(x))
            }
            if (!Number.isNaN(y)) {
              clone.setAttribute('y', String(y))
            }
          }

          this.root.appendChild(clone)
        }
      }
    })
  }

  /**
   * @param {MouseEvent} e
   */
  getSvgPoint(e) {
    if (!this.root) {
      return { x: e.clientX, y: e.clientY }
    }
    const rect = this.root.getBoundingClientRect()
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top,
    }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.js\nimport { Toolkit } from './Toolkit'\n\nexport class Canvas {\n  /**\n   * @param {string} canvasSelector\n   * @param {Toolkit} toolkit\n   */\n  constructor(canvasSelector, toolkit) {\n    /** @type {SVGSVGElement | null} */\n    // @ts-ignore\n    this.root = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n\n    /** @type {SVGLineElement | null} */\n    this.currentLine = null\n    /** @type {{ x: number, y: number } | null} */\n    this.startPoint = null\n\n    /** @type {SVGRectElement | null} */\n    this.currentRect = null\n    /** @type {{ x: number, y: number } | null} */\n    this.rectStartPoint = null\n\n    /** @type {SVGCircleElement | null} */\n    this.currentCircle = null\n    /** @type {{ x: number, y: number } | null} */\n    this.circleStartPoint = null\n\n    /** @type {SVGEllipseElement | null} */\n    this.currentEllipse = null\n    /** @type {{ x: number, y: number } | null} */\n    this.ellipseStartPoint = null\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    if (!this.root) return\n\n    this.root.addEventListener('mousedown', (e) => {\n      if (this.toolkit.operation === 'line') {\n        const point = this.getSvgPoint(e)\n        this.startPoint = point\n\n        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n        line.setAttribute('x1', String(point.x))\n        line.setAttribute('y1', String(point.y))\n        line.setAttribute('x2', String(point.x))\n        line.setAttribute('y2', String(point.y))\n        line.setAttribute('stroke', this.toolkit.color)\n        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        line.setAttribute('stroke-linecap', 'round')\n        line.setAttribute('fill', 'white')\n\n        this.currentLine = line\n        this.root.appendChild(line)\n\n        const onMouseMove = (moveEvent) => {\n          if (!this.currentLine) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          this.currentLine.setAttribute('x2', String(movePoint.x))\n          this.currentLine.setAttribute('y2', String(movePoint.y))\n        }\n\n        const onMouseUp = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMove)\n          document.removeEventListener('mouseup', onMouseUp)\n\n          if (!this.currentLine || !this.startPoint) {\n            this.currentLine = null\n            this.startPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          this.currentLine.setAttribute('x2', String(endPoint.x))\n          this.currentLine.setAttribute('y2', String(endPoint.y))\n\n          const dx = endPoint.x - this.startPoint.x\n          const dy = endPoint.y - this.startPoint.y\n          const length = Math.sqrt(dx * dx + dy * dy)\n\n          if (length === 0) {\n            this.root.removeChild(this.currentLine)\n          } else if (length < this.toolkit.lineWidth) {\n            const scale = this.toolkit.lineWidth / length\n            const newX2 = this.startPoint.x + dx * scale\n            const newY2 = this.startPoint.y + dy * scale\n            this.currentLine.setAttribute('x2', String(newX2))\n            this.currentLine.setAttribute('y2', String(newY2))\n          }\n\n          this.currentLine = null\n          this.startPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMove)\n        document.addEventListener('mouseup', onMouseUp)\n      } else if (this.toolkit.operation === 'rect') {\n        const point = this.getSvgPoint(e)\n        this.rectStartPoint = point\n\n        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n        rect.setAttribute('x', String(point.x))\n        rect.setAttribute('y', String(point.y))\n        rect.setAttribute('width', '0')\n        rect.setAttribute('height', '0')\n        rect.setAttribute('stroke', this.toolkit.color)\n        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        rect.setAttribute('fill', 'white')\n\n        this.currentRect = rect\n        this.root.appendChild(rect)\n\n        const onMouseMoveRect = (moveEvent) => {\n          if (!this.currentRect || !this.rectStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n          const x = Math.min(this.rectStartPoint.x, movePoint.x)\n          const y = Math.min(this.rectStartPoint.y, movePoint.y)\n          let width = Math.abs(movePoint.x - this.rectStartPoint.x)\n          let height = Math.abs(movePoint.y - this.rectStartPoint.y)\n\n          if (width < this.toolkit.lineWidth) {\n            width = this.toolkit.lineWidth\n          }\n          if (height < this.toolkit.lineWidth) {\n            height = this.toolkit.lineWidth\n          }\n\n          this.currentRect.setAttribute('x', String(x))\n          this.currentRect.setAttribute('y', String(y))\n          this.currentRect.setAttribute('width', String(width))\n          this.currentRect.setAttribute('height', String(height))\n        }\n\n        const onMouseUpRect = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveRect)\n          document.removeEventListener('mouseup', onMouseUpRect)\n\n          if (!this.currentRect || !this.rectStartPoint) {\n            this.currentRect = null\n            this.rectStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n          const x = Math.min(this.rectStartPoint.x, endPoint.x)\n          const y = Math.min(this.rectStartPoint.y, endPoint.y)\n          let width = Math.abs(endPoint.x - this.rectStartPoint.x)\n          let height = Math.abs(endPoint.y - this.rectStartPoint.y)\n\n          if (width === 0 && height === 0) {\n            this.root.removeChild(this.currentRect)\n          } else {\n            if (width < this.toolkit.lineWidth) {\n              width = this.toolkit.lineWidth\n            }\n            if (height < this.toolkit.lineWidth) {\n              height = this.toolkit.lineWidth\n            }\n            this.currentRect.setAttribute('x', String(x))\n            this.currentRect.setAttribute('y', String(y))\n            this.currentRect.setAttribute('width', String(width))\n            this.currentRect.setAttribute('height', String(height))\n          }\n\n          this.currentRect = null\n          this.rectStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveRect)\n        document.addEventListener('mouseup', onMouseUpRect)\n      } else if (this.toolkit.operation === 'circle') {\n        const point = this.getSvgPoint(e)\n        this.circleStartPoint = point\n\n        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n        circle.setAttribute('cx', String(point.x))\n        circle.setAttribute('cy', String(point.y))\n        circle.setAttribute('r', '0')\n        circle.setAttribute('stroke', this.toolkit.color)\n        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        circle.setAttribute('fill', 'white')\n\n        this.currentCircle = circle\n        this.root.appendChild(circle)\n\n        const onMouseMoveCircle = (moveEvent) => {\n          if (!this.currentCircle || !this.circleStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          this.currentCircle.setAttribute('cx', String(centerX))\n          this.currentCircle.setAttribute('cy', String(centerY))\n          this.currentCircle.setAttribute('r', String(radius))\n        }\n\n        const onMouseUpCircle = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveCircle)\n          document.removeEventListener('mouseup', onMouseUpCircle)\n\n          if (!this.currentCircle || !this.circleStartPoint) {\n            this.currentCircle = null\n            this.circleStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.circleStartPoint.x\n          const y1 = this.circleStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const radius = Math.abs(x2 - x1) / 2\n\n          if (radius === 0) {\n            this.root.removeChild(this.currentCircle)\n          } else {\n            this.currentCircle.setAttribute('cx', String(centerX))\n            this.currentCircle.setAttribute('cy', String(centerY))\n            this.currentCircle.setAttribute('r', String(radius))\n          }\n\n          this.currentCircle = null\n          this.circleStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveCircle)\n        document.addEventListener('mouseup', onMouseUpCircle)\n      } else if (this.toolkit.operation === 'ellipse') {\n        const point = this.getSvgPoint(e)\n        this.ellipseStartPoint = point\n\n        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n        ellipse.setAttribute('cx', String(point.x))\n        ellipse.setAttribute('cy', String(point.y))\n        ellipse.setAttribute('rx', '0')\n        ellipse.setAttribute('ry', '0')\n        ellipse.setAttribute('stroke', this.toolkit.color)\n        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))\n        ellipse.setAttribute('fill', 'white')\n\n        this.currentEllipse = ellipse\n        this.root.appendChild(ellipse)\n\n        const onMouseMoveEllipse = (moveEvent) => {\n          if (!this.currentEllipse || !this.ellipseStartPoint) return\n          const movePoint = this.getSvgPoint(moveEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = movePoint.x\n          const y2 = movePoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          this.currentEllipse.setAttribute('cx', String(centerX))\n          this.currentEllipse.setAttribute('cy', String(centerY))\n          this.currentEllipse.setAttribute('rx', String(rx))\n          this.currentEllipse.setAttribute('ry', String(ry))\n        }\n\n        const onMouseUpEllipse = (upEvent) => {\n          document.removeEventListener('mousemove', onMouseMoveEllipse)\n          document.removeEventListener('mouseup', onMouseUpEllipse)\n\n          if (!this.currentEllipse || !this.ellipseStartPoint) {\n            this.currentEllipse = null\n            this.ellipseStartPoint = null\n            return\n          }\n\n          const endPoint = this.getSvgPoint(upEvent)\n\n          const x1 = this.ellipseStartPoint.x\n          const y1 = this.ellipseStartPoint.y\n          const x2 = endPoint.x\n          const y2 = endPoint.y\n\n          const centerX = (x1 + x2) / 2\n          const centerY = (y1 + y2) / 2\n          const rx = Math.abs(x2 - x1) / 2\n          const ry = Math.abs(y2 - y1) / 2\n\n          if (rx === 0 && ry === 0) {\n            this.root.removeChild(this.currentEllipse)\n          } else {\n            this.currentEllipse.setAttribute('cx', String(centerX))\n            this.currentEllipse.setAttribute('cy', String(centerY))\n            this.currentEllipse.setAttribute('rx', String(rx))\n            this.currentEllipse.setAttribute('ry', String(ry))\n          }\n\n          this.currentEllipse = null\n          this.ellipseStartPoint = null\n        }\n\n        document.addEventListener('mousemove', onMouseMoveEllipse)\n        document.addEventListener('mouseup', onMouseUpEllipse)\n      }\n    })\n\n    this.root.addEventListener('click', (e) => {\n      if (this.toolkit.operation === 'delete') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          this.root.removeChild(target)\n        }\n      } else if (this.toolkit.operation === 'fill') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          target.setAttribute('fill', this.toolkit.color)\n        }\n      } else if (this.toolkit.operation === 'copy') {\n        const target = /** @type {SVGElement} */ (e.target)\n        if (target && target !== this.root) {\n          const clone = /** @type {SVGElement} */ (target.cloneNode(true))\n\n          const dx = 20\n          const dy = 20\n\n          if (clone instanceof SVGLineElement) {\n            const x1 = parseFloat(clone.getAttribute('x1') || '0') + dx\n            const y1 = parseFloat(clone.getAttribute('y1') || '0') + dy\n            const x2 = parseFloat(clone.getAttribute('x2') || '0') + dx\n            const y2 = parseFloat(clone.getAttribute('y2') || '0') + dy\n            clone.setAttribute('x1', String(x1))\n            clone.setAttribute('y1', String(y1))\n            clone.setAttribute('x2', String(x2))\n            clone.setAttribute('y2', String(y2))\n          } else if (clone instanceof SVGRectElement) {\n            const x = parseFloat(clone.getAttribute('x') || '0') + dx\n            const y = parseFloat(clone.getAttribute('y') || '0') + dy\n            clone.setAttribute('x', String(x))\n            clone.setAttribute('y', String(y))\n          } else if (clone instanceof SVGCircleElement) {\n            const cx = parseFloat(clone.getAttribute('cx') || '0') + dx\n            const cy = parseFloat(clone.getAttribute('cy') || '0') + dy\n            clone.setAttribute('cx', String(cx))\n            clone.setAttribute('cy', String(cy))\n          } else if (clone instanceof SVGEllipseElement) {\n            const cx = parseFloat(clone.getAttribute('cx') || '0') + dx\n            const cy = parseFloat(clone.getAttribute('cy') || '0') + dy\n            clone.setAttribute('cx', String(cx))\n            clone.setAttribute('cy', String(cy))\n          } else {\n            const x = parseFloat(clone.getAttribute('x') || '0') + dx\n            const y = parseFloat(clone.getAttribute('y') || '0') + dy\n            if (!Number.isNaN(x)) {\n              clone.setAttribute('x', String(x))\n            }\n            if (!Number.isNaN(y)) {\n              clone.setAttribute('y', String(y))\n            }\n          }\n\n          this.root.appendChild(clone)\n        }\n      }\n    })\n  }\n\n  /**\n   * @param {MouseEvent} e\n   */\n  getSvgPoint(e) {\n    if (!this.root) {\n      return { x: e.clientX, y: e.clientY }\n    }\n    const rect = this.root.getBoundingClientRect()\n    return {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top,\n    }\n  }\n}\n``````common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\nimport { Canvas } from './common/Canvas'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const canvas = new Canvas('.canvas', toolkit)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.js,common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 42 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:22:1 › create minimal line ───────────────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('.canvas').locator('line')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('line')\n      29 |   await page.mouse.up()\n      30 |\n    > 31 |   await expect(shape).toBeAttached()\n         |                       ^\n      32 |   // await expect(line).toBeVisible() // playwright, height = 0, hidden\n      33 |   await expect(shape).toHaveAttribute('x1', '50')\n      34 |   await expect(shape).toHaveAttribute('y1', '50')\n        at ./task-8.spec.js:31:23\n    Error Context: test-results/task-8-create-minimal-line-chromium/error-context.md\n  2) [chromium] › test/task-8.spec.js:80:1 › create minimal rect ───────────────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('.canvas').locator('rect')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n      88 |\n      89 |   const lineWidth = parseFloat((await page.locator('.line-width').inputValue()) ?? '0')\n    > 90 |   await expect(shape).toBeAttached()\n         |                       ^\n      91 |   await expect(shape).toHaveAttribute('x', '50')\n      92 |   await expect(shape).toHaveAttribute('y', '50')\n      93 |   await expect(shape).toHaveAttribute('width', '9')\n        at ./task-8.spec.js:90:23\n    Error Context: test-results/task-8-create-minimal-rect-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-8.spec.js:22:1 › create minimal line ────────────────────────────────────\n    [chromium] › test/task-8.spec.js:80:1 › create minimal rect ────────────────────────────────────\n  40 passed (7.5s)"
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
/common/Canvas.js
import { Toolkit } from './Toolkit'

export class Canvas {
  /**
   * @param {string} canvasSelector
   * @param {Toolkit} toolkit
   */
  constructor(canvasSelector, toolkit) {
    /** @type {SVGSVGElement | null} */
    // @ts-ignore
    this.root = document.querySelector(canvasSelector)
    this.toolkit = toolkit

    /** @type {SVGLineElement | null} */
    this.currentLine = null
    /** @type {{ x: number, y: number } | null} */
    this.startPoint = null

    /** @type {SVGRectElement | null} */
    this.currentRect = null
    /** @type {{ x: number, y: number } | null} */
    this.rectStartPoint = null

    /** @type {SVGCircleElement | null} */
    this.currentCircle = null
    /** @type {{ x: number, y: number } | null} */
    this.circleStartPoint = null

    /** @type {SVGEllipseElement | null} */
    this.currentEllipse = null
    /** @type {{ x: number, y: number } | null} */
    this.ellipseStartPoint = null

    this.bindEvents()
  }

  bindEvents() {
    if (!this.root) return

    this.root.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation === 'line') {
        const point = this.getSvgPoint(e)
        this.startPoint = point

        const line = document.createElementNS('http://www.w3.org/2000/svg', 'line')
        line.setAttribute('x1', String(point.x))
        line.setAttribute('y1', String(point.y))
        line.setAttribute('x2', String(point.x))
        line.setAttribute('y2', String(point.y))
        line.setAttribute('stroke', this.toolkit.color)
        line.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        line.setAttribute('stroke-linecap', 'round')
        line.setAttribute('fill', 'white')

        this.currentLine = line
        this.root.appendChild(line)

        const onMouseMove = (moveEvent) => {
          if (!this.currentLine) return
          const movePoint = this.getSvgPoint(moveEvent)
          this.currentLine.setAttribute('x2', String(movePoint.x))
          this.currentLine.setAttribute('y2', String(movePoint.y))
        }

        const onMouseUp = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMove)
          document.removeEventListener('mouseup', onMouseUp)

          if (!this.currentLine || !this.startPoint) {
            this.currentLine = null
            this.startPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          this.currentLine.setAttribute('x2', String(endPoint.x))
          this.currentLine.setAttribute('y2', String(endPoint.y))

          const dx = endPoint.x - this.startPoint.x
          const dy = endPoint.y - this.startPoint.y
          const length = Math.sqrt(dx * dx + dy * dy)

          if (length === 0) {
            // keep minimal line with length equal to line width
            const half = this.toolkit.lineWidth / 2
            const newX1 = this.startPoint.x - half
            const newX2 = this.startPoint.x + half
            this.currentLine.setAttribute('x1', String(newX1))
            this.currentLine.setAttribute('y1', String(this.startPoint.y))
            this.currentLine.setAttribute('x2', String(newX2))
            this.currentLine.setAttribute('y2', String(this.startPoint.y))
          } else if (length < this.toolkit.lineWidth) {
            const scale = this.toolkit.lineWidth / length
            const newX2 = this.startPoint.x + dx * scale
            const newY2 = this.startPoint.y + dy * scale
            this.currentLine.setAttribute('x2', String(newX2))
            this.currentLine.setAttribute('y2', String(newY2))
          }

          this.currentLine = null
          this.startPoint = null
        }

        document.addEventListener('mousemove', onMouseMove)
        document.addEventListener('mouseup', onMouseUp)
      } else if (this.toolkit.operation === 'rect') {
        const point = this.getSvgPoint(e)
        this.rectStartPoint = point

        const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
        rect.setAttribute('x', String(point.x))
        rect.setAttribute('y', String(point.y))
        rect.setAttribute('width', '0')
        rect.setAttribute('height', '0')
        rect.setAttribute('stroke', this.toolkit.color)
        rect.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        rect.setAttribute('fill', 'white')

        this.currentRect = rect
        this.root.appendChild(rect)

        const onMouseMoveRect = (moveEvent) => {
          if (!this.currentRect || !this.rectStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)
          const x = Math.min(this.rectStartPoint.x, movePoint.x)
          const y = Math.min(this.rectStartPoint.y, movePoint.y)
          let width = Math.abs(movePoint.x - this.rectStartPoint.x)
          let height = Math.abs(movePoint.y - this.rectStartPoint.y)

          if (width < this.toolkit.lineWidth) {
            width = this.toolkit.lineWidth
          }
          if (height < this.toolkit.lineWidth) {
            height = this.toolkit.lineWidth
          }

          this.currentRect.setAttribute('x', String(x))
          this.currentRect.setAttribute('y', String(y))
          this.currentRect.setAttribute('width', String(width))
          this.currentRect.setAttribute('height', String(height))
        }

        const onMouseUpRect = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveRect)
          document.removeEventListener('mouseup', onMouseUpRect)

          if (!this.currentRect || !this.rectStartPoint) {
            this.currentRect = null
            this.rectStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)
          const x = Math.min(this.rectStartPoint.x, endPoint.x)
          const y = Math.min(this.rectStartPoint.y, endPoint.y)
          let width = Math.abs(endPoint.x - this.rectStartPoint.x)
          let height = Math.abs(endPoint.y - this.rectStartPoint.y)

          if (width === 0 && height === 0) {
            // keep minimal rect with width/height equal to line width
            const size = this.toolkit.lineWidth
            this.currentRect.setAttribute('x', String(this.rectStartPoint.x))
            this.currentRect.setAttribute('y', String(this.rectStartPoint.y))
            this.currentRect.setAttribute('width', String(size))
            this.currentRect.setAttribute('height', String(size))
          } else {
            if (width < this.toolkit.lineWidth) {
              width = this.toolkit.lineWidth
            }
            if (height < this.toolkit.lineWidth) {
              height = this.toolkit.lineWidth
            }
            this.currentRect.setAttribute('x', String(x))
            this.currentRect.setAttribute('y', String(y))
            this.currentRect.setAttribute('width', String(width))
            this.currentRect.setAttribute('height', String(height))
          }

          this.currentRect = null
          this.rectStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveRect)
        document.addEventListener('mouseup', onMouseUpRect)
      } else if (this.toolkit.operation === 'circle') {
        const point = this.getSvgPoint(e)
        this.circleStartPoint = point

        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
        circle.setAttribute('cx', String(point.x))
        circle.setAttribute('cy', String(point.y))
        circle.setAttribute('r', '0')
        circle.setAttribute('stroke', this.toolkit.color)
        circle.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        circle.setAttribute('fill', 'white')

        this.currentCircle = circle
        this.root.appendChild(circle)

        const onMouseMoveCircle = (moveEvent) => {
          if (!this.currentCircle || !this.circleStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          this.currentCircle.setAttribute('cx', String(centerX))
          this.currentCircle.setAttribute('cy', String(centerY))
          this.currentCircle.setAttribute('r', String(radius))
        }

        const onMouseUpCircle = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveCircle)
          document.removeEventListener('mouseup', onMouseUpCircle)

          if (!this.currentCircle || !this.circleStartPoint) {
            this.currentCircle = null
            this.circleStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.circleStartPoint.x
          const y1 = this.circleStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const radius = Math.abs(x2 - x1) / 2

          if (radius === 0) {
            this.root.removeChild(this.currentCircle)
          } else {
            this.currentCircle.setAttribute('cx', String(centerX))
            this.currentCircle.setAttribute('cy', String(centerY))
            this.currentCircle.setAttribute('r', String(radius))
          }

          this.currentCircle = null
          this.circleStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveCircle)
        document.addEventListener('mouseup', onMouseUpCircle)
      } else if (this.toolkit.operation === 'ellipse') {
        const point = this.getSvgPoint(e)
        this.ellipseStartPoint = point

        const ellipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
        ellipse.setAttribute('cx', String(point.x))
        ellipse.setAttribute('cy', String(point.y))
        ellipse.setAttribute('rx', '0')
        ellipse.setAttribute('ry', '0')
        ellipse.setAttribute('stroke', this.toolkit.color)
        ellipse.setAttribute('stroke-width', String(this.toolkit.lineWidth))
        ellipse.setAttribute('fill', 'white')

        this.currentEllipse = ellipse
        this.root.appendChild(ellipse)

        const onMouseMoveEllipse = (moveEvent) => {
          if (!this.currentEllipse || !this.ellipseStartPoint) return
          const movePoint = this.getSvgPoint(moveEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = movePoint.x
          const y2 = movePoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          this.currentEllipse.setAttribute('cx', String(centerX))
          this.currentEllipse.setAttribute('cy', String(centerY))
          this.currentEllipse.setAttribute('rx', String(rx))
          this.currentEllipse.setAttribute('ry', String(ry))
        }

        const onMouseUpEllipse = (upEvent) => {
          document.removeEventListener('mousemove', onMouseMoveEllipse)
          document.removeEventListener('mouseup', onMouseUpEllipse)

          if (!this.currentEllipse || !this.ellipseStartPoint) {
            this.currentEllipse = null
            this.ellipseStartPoint = null
            return
          }

          const endPoint = this.getSvgPoint(upEvent)

          const x1 = this.ellipseStartPoint.x
          const y1 = this.ellipseStartPoint.y
          const x2 = endPoint.x
          const y2 = endPoint.y

          const centerX = (x1 + x2) / 2
          const centerY = (y1 + y2) / 2
          const rx = Math.abs(x2 - x1) / 2
          const ry = Math.abs(y2 - y1) / 2

          if (rx === 0 && ry === 0) {
            this.root.removeChild(this.currentEllipse)
          } else {
            this.currentEllipse.setAttribute('cx', String(centerX))
            this.currentEllipse.setAttribute('cy', String(centerY))
            this.currentEllipse.setAttribute('rx', String(rx))
            this.currentEllipse.setAttribute('ry', String(ry))
          }

          this.currentEllipse = null
          this.ellipseStartPoint = null
        }

        document.addEventListener('mousemove', onMouseMoveEllipse)
        document.addEventListener('mouseup', onMouseUpEllipse)
      }
    })

    this.root.addEventListener('click', (e) => {
      if (this.toolkit.operation === 'delete') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          this.root.removeChild(target)
        }
      } else if (this.toolkit.operation === 'fill') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          target.setAttribute('fill', this.toolkit.color)
        }
      } else if (this.toolkit.operation === 'copy') {
        const target = /** @type {SVGElement} */ (e.target)
        if (target && target !== this.root) {
          const clone = /** @type {SVGElement} */ (target.cloneNode(true))

          const dx = 20
          const dy = 20

          if (clone instanceof SVGLineElement) {
            const x1 = parseFloat(clone.getAttribute('x1') || '0') + dx
            const y1 = parseFloat(clone.getAttribute('y1') || '0') + dy
            const x2 = parseFloat(clone.getAttribute('x2') || '0') + dx
            const y2 = parseFloat(clone.getAttribute('y2') || '0') + dy
            clone.setAttribute('x1', String(x1))
            clone.setAttribute('y1', String(y1))
            clone.setAttribute('x2', String(x2))
            clone.setAttribute('y2', String(y2))
          } else if (clone instanceof SVGRectElement) {
            const x = parseFloat(clone.getAttribute('x') || '0') + dx
            const y = parseFloat(clone.getAttribute('y') || '0') + dy
            clone.setAttribute('x', String(x))
            clone.setAttribute('y', String(y))
          } else if (clone instanceof SVGCircleElement) {
            const cx = parseFloat(clone.getAttribute('cx') || '0') + dx
            const cy = parseFloat(clone.getAttribute('cy') || '0') + dy
            clone.setAttribute('cx', String(cx))
            clone.setAttribute('cy', String(cy))
          } else if (clone instanceof SVGEllipseElement) {
            const cx = parseFloat(clone.getAttribute('cx') || '0') + dx
            const cy = parseFloat(clone.getAttribute('cy') || '0') + dy
            clone.setAttribute('cx', String(cx))
            clone.setAttribute('cy', String(cy))
          } else {
            const x = parseFloat(clone.getAttribute('x') || '0') + dx
            const y = parseFloat(clone.getAttribute('y') || '0') + dy
            if (!Number.isNaN(x)) {
              clone.setAttribute('x', String(x))
            }
            if (!Number.isNaN(y)) {
              clone.setAttribute('y', String(y))
            }
          }

          this.root.appendChild(clone)
        }
      }
    })
  }

  /**
   * @param {MouseEvent} e
   */
  getSvgPoint(e) {
    if (!this.root) {
      return { x: e.clientX, y: e.clientY }
    }
    const rect = this.root.getBoundingClientRect()
    return {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top,
    }
  }
}
```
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
import { Canvas } from './common/Canvas'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const canvas = new Canvas('.canvas', toolkit)
})
```
```scss
/index.scss
@use './common/config';
@use './common/Toolkit';
@use './common/Canvas';
```
