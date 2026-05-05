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
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
}
```

## Response
```index.js
import { Toolkit } from './common/Toolkit'

class DrawingCanvas {
  constructor(canvasSelector, toolkit) {
    this.canvas = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentLine = null
    
    this.bindEvents()
  }

  bindEvents() {
    this.canvas.addEventListener('mousedown', (e) => {
      if (this.toolkit.operation === 'line') {
        this.startDrawing(e)
      }
    })

    this.canvas.addEventListener('mousemove', (e) => {
      if (this.isDrawing && this.toolkit.operation === 'line') {
        this.updateLine(e)
      }
    })

    this.canvas.addEventListener('mouseup', (e) => {
      if (this.isDrawing && this.toolkit.operation === 'line') {
        this.finishDrawing(e)
      }
    })
  }

  startDrawing(e) {
    this.isDrawing = true
    const rect = this.canvas.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    this.currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    this.currentLine.setAttribute('x1', this.startPoint.x)
    this.currentLine.setAttribute('y1', this.startPoint.y)
    this.currentLine.setAttribute('x2', this.startPoint.x)
    this.currentLine.setAttribute('y2', this.startPoint.y)
    this.currentLine.setAttribute('stroke', this.toolkit.color)
    this.currentLine.setAttribute('stroke-width', this.toolkit.lineWidth)
    this.currentLine.setAttribute('stroke-linecap', 'round')
    
    this.canvas.appendChild(this.currentLine)
  }

  updateLine(e) {
    if (!this.currentLine) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    this.currentLine.setAttribute('x2', currentPoint.x)
    this.currentLine.setAttribute('y2', currentPoint.y)
  }

  finishDrawing(e) {
    this.isDrawing = false
    this.startPoint = null
    this.currentLine = null
  }
}

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)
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
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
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
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\nclass DrawingCanvas {\n  constructor(canvasSelector, toolkit) {\n    this.canvas = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentLine = null\n    \n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.canvas.addEventListener('mousedown', (e) => {\n      if (this.toolkit.operation === 'line') {\n        this.startDrawing(e)\n      }\n    })\n\n    this.canvas.addEventListener('mousemove', (e) => {\n      if (this.isDrawing && this.toolkit.operation === 'line') {\n        this.updateLine(e)\n      }\n    })\n\n    this.canvas.addEventListener('mouseup', (e) => {\n      if (this.isDrawing && this.toolkit.operation === 'line') {\n        this.finishDrawing(e)\n      }\n    })\n  }\n\n  startDrawing(e) {\n    this.isDrawing = true\n    const rect = this.canvas.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    this.currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    this.currentLine.setAttribute('x1', this.startPoint.x)\n    this.currentLine.setAttribute('y1', this.startPoint.y)\n    this.currentLine.setAttribute('x2', this.startPoint.x)\n    this.currentLine.setAttribute('y2', this.startPoint.y)\n    this.currentLine.setAttribute('stroke', this.toolkit.color)\n    this.currentLine.setAttribute('stroke-width', this.toolkit.lineWidth)\n    this.currentLine.setAttribute('stroke-linecap', 'round')\n    \n    this.canvas.appendChild(this.currentLine)\n  }\n\n  updateLine(e) {\n    if (!this.currentLine) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    this.currentLine.setAttribute('x2', currentPoint.x)\n    this.currentLine.setAttribute('y2', currentPoint.y)\n  }\n\n  finishDrawing(e) {\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentLine = null\n  }\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)\n})\n```"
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
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
}
```

## Response
```javascript
index.js
import { Toolkit } from './common/Toolkit'

class DrawingCanvas {
  constructor(canvasSelector, toolkit) {
    this.canvas = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
    
    this.bindEvents()
  }

  bindEvents() {
    this.canvas.addEventListener('mousedown', (e) => {
      const operation = this.toolkit.operation
      if (operation === 'line' || operation === 'rect') {
        this.startDrawing(e)
      }
    })

    this.canvas.addEventListener('mousemove', (e) => {
      if (this.isDrawing) {
        const operation = this.toolkit.operation
        if (operation === 'line') {
          this.updateLine(e)
        } else if (operation === 'rect') {
          this.updateRect(e)
        }
      }
    })

    this.canvas.addEventListener('mouseup', (e) => {
      if (this.isDrawing) {
        this.finishDrawing(e)
      }
    })
  }

  startDrawing(e) {
    this.isDrawing = true
    const rect = this.canvas.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const operation = this.toolkit.operation
    
    if (operation === 'line') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      this.currentShape.setAttribute('x1', this.startPoint.x)
      this.currentShape.setAttribute('y1', this.startPoint.y)
      this.currentShape.setAttribute('x2', this.startPoint.x)
      this.currentShape.setAttribute('y2', this.startPoint.y)
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
      this.currentShape.setAttribute('stroke-linecap', 'round')
    } else if (operation === 'rect') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      this.currentShape.setAttribute('x', this.startPoint.x)
      this.currentShape.setAttribute('y', this.startPoint.y)
      this.currentShape.setAttribute('width', 0)
      this.currentShape.setAttribute('height', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    }
    
    this.canvas.appendChild(this.currentShape)
  }

  updateLine(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    this.currentShape.setAttribute('x2', currentPoint.x)
    this.currentShape.setAttribute('y2', currentPoint.y)
  }

  updateRect(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    this.currentShape.setAttribute('x', x)
    this.currentShape.setAttribute('y', y)
    this.currentShape.setAttribute('width', width)
    this.currentShape.setAttribute('height', height)
  }

  finishDrawing(e) {
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
  }
}

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)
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
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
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
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\nclass DrawingCanvas {\n  constructor(canvasSelector, toolkit) {\n    this.canvas = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n    \n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.canvas.addEventListener('mousedown', (e) => {\n      const operation = this.toolkit.operation\n      if (operation === 'line' || operation === 'rect') {\n        this.startDrawing(e)\n      }\n    })\n\n    this.canvas.addEventListener('mousemove', (e) => {\n      if (this.isDrawing) {\n        const operation = this.toolkit.operation\n        if (operation === 'line') {\n          this.updateLine(e)\n        } else if (operation === 'rect') {\n          this.updateRect(e)\n        }\n      }\n    })\n\n    this.canvas.addEventListener('mouseup', (e) => {\n      if (this.isDrawing) {\n        this.finishDrawing(e)\n      }\n    })\n  }\n\n  startDrawing(e) {\n    this.isDrawing = true\n    const rect = this.canvas.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const operation = this.toolkit.operation\n    \n    if (operation === 'line') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      this.currentShape.setAttribute('x1', this.startPoint.x)\n      this.currentShape.setAttribute('y1', this.startPoint.y)\n      this.currentShape.setAttribute('x2', this.startPoint.x)\n      this.currentShape.setAttribute('y2', this.startPoint.y)\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n      this.currentShape.setAttribute('stroke-linecap', 'round')\n    } else if (operation === 'rect') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      this.currentShape.setAttribute('x', this.startPoint.x)\n      this.currentShape.setAttribute('y', this.startPoint.y)\n      this.currentShape.setAttribute('width', 0)\n      this.currentShape.setAttribute('height', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    }\n    \n    this.canvas.appendChild(this.currentShape)\n  }\n\n  updateLine(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    this.currentShape.setAttribute('x2', currentPoint.x)\n    this.currentShape.setAttribute('y2', currentPoint.y)\n  }\n\n  updateRect(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    this.currentShape.setAttribute('x', x)\n    this.currentShape.setAttribute('y', y)\n    this.currentShape.setAttribute('width', width)\n    this.currentShape.setAttribute('height', height)\n  }\n\n  finishDrawing(e) {\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n  }\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)\n})\n```"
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
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
}
```

## Response
```javascript
index.js
import { Toolkit } from './common/Toolkit'

class DrawingCanvas {
  constructor(canvasSelector, toolkit) {
    this.canvas = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
    
    this.bindEvents()
  }

  bindEvents() {
    this.canvas.addEventListener('mousedown', (e) => {
      const operation = this.toolkit.operation
      if (operation === 'line' || operation === 'rect' || operation === 'circle') {
        this.startDrawing(e)
      }
    })

    this.canvas.addEventListener('mousemove', (e) => {
      if (this.isDrawing) {
        const operation = this.toolkit.operation
        if (operation === 'line') {
          this.updateLine(e)
        } else if (operation === 'rect') {
          this.updateRect(e)
        } else if (operation === 'circle') {
          this.updateCircle(e)
        }
      }
    })

    this.canvas.addEventListener('mouseup', (e) => {
      if (this.isDrawing) {
        this.finishDrawing(e)
      }
    })
  }

  startDrawing(e) {
    this.isDrawing = true
    const rect = this.canvas.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const operation = this.toolkit.operation
    
    if (operation === 'line') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      this.currentShape.setAttribute('x1', this.startPoint.x)
      this.currentShape.setAttribute('y1', this.startPoint.y)
      this.currentShape.setAttribute('x2', this.startPoint.x)
      this.currentShape.setAttribute('y2', this.startPoint.y)
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
      this.currentShape.setAttribute('stroke-linecap', 'round')
    } else if (operation === 'rect') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      this.currentShape.setAttribute('x', this.startPoint.x)
      this.currentShape.setAttribute('y', this.startPoint.y)
      this.currentShape.setAttribute('width', 0)
      this.currentShape.setAttribute('height', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'circle') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('r', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    }
    
    this.canvas.appendChild(this.currentShape)
  }

  updateLine(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    this.currentShape.setAttribute('x2', currentPoint.x)
    this.currentShape.setAttribute('y2', currentPoint.y)
  }

  updateRect(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    this.currentShape.setAttribute('x', x)
    this.currentShape.setAttribute('y', y)
    this.currentShape.setAttribute('width', width)
    this.currentShape.setAttribute('height', height)
  }

  updateCircle(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radius = width / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('r', radius)
  }

  finishDrawing(e) {
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
  }
}

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)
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
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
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
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\nclass DrawingCanvas {\n  constructor(canvasSelector, toolkit) {\n    this.canvas = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n    \n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.canvas.addEventListener('mousedown', (e) => {\n      const operation = this.toolkit.operation\n      if (operation === 'line' || operation === 'rect' || operation === 'circle') {\n        this.startDrawing(e)\n      }\n    })\n\n    this.canvas.addEventListener('mousemove', (e) => {\n      if (this.isDrawing) {\n        const operation = this.toolkit.operation\n        if (operation === 'line') {\n          this.updateLine(e)\n        } else if (operation === 'rect') {\n          this.updateRect(e)\n        } else if (operation === 'circle') {\n          this.updateCircle(e)\n        }\n      }\n    })\n\n    this.canvas.addEventListener('mouseup', (e) => {\n      if (this.isDrawing) {\n        this.finishDrawing(e)\n      }\n    })\n  }\n\n  startDrawing(e) {\n    this.isDrawing = true\n    const rect = this.canvas.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const operation = this.toolkit.operation\n    \n    if (operation === 'line') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      this.currentShape.setAttribute('x1', this.startPoint.x)\n      this.currentShape.setAttribute('y1', this.startPoint.y)\n      this.currentShape.setAttribute('x2', this.startPoint.x)\n      this.currentShape.setAttribute('y2', this.startPoint.y)\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n      this.currentShape.setAttribute('stroke-linecap', 'round')\n    } else if (operation === 'rect') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      this.currentShape.setAttribute('x', this.startPoint.x)\n      this.currentShape.setAttribute('y', this.startPoint.y)\n      this.currentShape.setAttribute('width', 0)\n      this.currentShape.setAttribute('height', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'circle') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('r', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    }\n    \n    this.canvas.appendChild(this.currentShape)\n  }\n\n  updateLine(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    this.currentShape.setAttribute('x2', currentPoint.x)\n    this.currentShape.setAttribute('y2', currentPoint.y)\n  }\n\n  updateRect(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    this.currentShape.setAttribute('x', x)\n    this.currentShape.setAttribute('y', y)\n    this.currentShape.setAttribute('width', width)\n    this.currentShape.setAttribute('height', height)\n  }\n\n  updateCircle(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radius = width / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('r', radius)\n  }\n\n  finishDrawing(e) {\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n  }\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)\n})\n```"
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
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
}
```

## Response
```index.js
import { Toolkit } from './common/Toolkit'

class DrawingCanvas {
  constructor(canvasSelector, toolkit) {
    this.canvas = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
    
    this.bindEvents()
  }

  bindEvents() {
    this.canvas.addEventListener('mousedown', (e) => {
      const operation = this.toolkit.operation
      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
        this.startDrawing(e)
      }
    })

    this.canvas.addEventListener('mousemove', (e) => {
      if (this.isDrawing) {
        const operation = this.toolkit.operation
        if (operation === 'line') {
          this.updateLine(e)
        } else if (operation === 'rect') {
          this.updateRect(e)
        } else if (operation === 'circle') {
          this.updateCircle(e)
        } else if (operation === 'ellipse') {
          this.updateEllipse(e)
        }
      }
    })

    this.canvas.addEventListener('mouseup', (e) => {
      if (this.isDrawing) {
        this.finishDrawing(e)
      }
    })
  }

  startDrawing(e) {
    this.isDrawing = true
    const rect = this.canvas.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const operation = this.toolkit.operation
    
    if (operation === 'line') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      this.currentShape.setAttribute('x1', this.startPoint.x)
      this.currentShape.setAttribute('y1', this.startPoint.y)
      this.currentShape.setAttribute('x2', this.startPoint.x)
      this.currentShape.setAttribute('y2', this.startPoint.y)
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
      this.currentShape.setAttribute('stroke-linecap', 'round')
    } else if (operation === 'rect') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      this.currentShape.setAttribute('x', this.startPoint.x)
      this.currentShape.setAttribute('y', this.startPoint.y)
      this.currentShape.setAttribute('width', 0)
      this.currentShape.setAttribute('height', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'circle') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('r', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'ellipse') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('rx', 0)
      this.currentShape.setAttribute('ry', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    }
    
    this.canvas.appendChild(this.currentShape)
  }

  updateLine(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    this.currentShape.setAttribute('x2', currentPoint.x)
    this.currentShape.setAttribute('y2', currentPoint.y)
  }

  updateRect(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    this.currentShape.setAttribute('x', x)
    this.currentShape.setAttribute('y', y)
    this.currentShape.setAttribute('width', width)
    this.currentShape.setAttribute('height', height)
  }

  updateCircle(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radius = width / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('r', radius)
  }

  updateEllipse(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radiusX = width / 2
    const radiusY = height / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('rx', radiusX)
    this.currentShape.setAttribute('ry', radiusY)
  }

  finishDrawing(e) {
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
  }
}

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)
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
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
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
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\nclass DrawingCanvas {\n  constructor(canvasSelector, toolkit) {\n    this.canvas = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n    \n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.canvas.addEventListener('mousedown', (e) => {\n      const operation = this.toolkit.operation\n      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n        this.startDrawing(e)\n      }\n    })\n\n    this.canvas.addEventListener('mousemove', (e) => {\n      if (this.isDrawing) {\n        const operation = this.toolkit.operation\n        if (operation === 'line') {\n          this.updateLine(e)\n        } else if (operation === 'rect') {\n          this.updateRect(e)\n        } else if (operation === 'circle') {\n          this.updateCircle(e)\n        } else if (operation === 'ellipse') {\n          this.updateEllipse(e)\n        }\n      }\n    })\n\n    this.canvas.addEventListener('mouseup', (e) => {\n      if (this.isDrawing) {\n        this.finishDrawing(e)\n      }\n    })\n  }\n\n  startDrawing(e) {\n    this.isDrawing = true\n    const rect = this.canvas.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const operation = this.toolkit.operation\n    \n    if (operation === 'line') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      this.currentShape.setAttribute('x1', this.startPoint.x)\n      this.currentShape.setAttribute('y1', this.startPoint.y)\n      this.currentShape.setAttribute('x2', this.startPoint.x)\n      this.currentShape.setAttribute('y2', this.startPoint.y)\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n      this.currentShape.setAttribute('stroke-linecap', 'round')\n    } else if (operation === 'rect') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      this.currentShape.setAttribute('x', this.startPoint.x)\n      this.currentShape.setAttribute('y', this.startPoint.y)\n      this.currentShape.setAttribute('width', 0)\n      this.currentShape.setAttribute('height', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'circle') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('r', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'ellipse') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('rx', 0)\n      this.currentShape.setAttribute('ry', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    }\n    \n    this.canvas.appendChild(this.currentShape)\n  }\n\n  updateLine(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    this.currentShape.setAttribute('x2', currentPoint.x)\n    this.currentShape.setAttribute('y2', currentPoint.y)\n  }\n\n  updateRect(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    this.currentShape.setAttribute('x', x)\n    this.currentShape.setAttribute('y', y)\n    this.currentShape.setAttribute('width', width)\n    this.currentShape.setAttribute('height', height)\n  }\n\n  updateCircle(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radius = width / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('r', radius)\n  }\n\n  updateEllipse(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radiusX = width / 2\n    const radiusY = height / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('rx', radiusX)\n    this.currentShape.setAttribute('ry', radiusY)\n  }\n\n  finishDrawing(e) {\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n  }\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)\n})\n```"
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
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
}
```

## Response
```javascript
index.js
import { Toolkit } from './common/Toolkit'

class DrawingCanvas {
  constructor(canvasSelector, toolkit) {
    this.canvas = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
    
    this.bindEvents()
  }

  bindEvents() {
    this.canvas.addEventListener('mousedown', (e) => {
      const operation = this.toolkit.operation
      
      // Check if clicking on an existing shape for deletion
      if (operation === 'delete' && e.target !== this.canvas) {
        e.target.remove()
        return
      }
      
      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
        this.startDrawing(e)
      }
    })

    this.canvas.addEventListener('mousemove', (e) => {
      if (this.isDrawing) {
        const operation = this.toolkit.operation
        if (operation === 'line') {
          this.updateLine(e)
        } else if (operation === 'rect') {
          this.updateRect(e)
        } else if (operation === 'circle') {
          this.updateCircle(e)
        } else if (operation === 'ellipse') {
          this.updateEllipse(e)
        }
      }
    })

    this.canvas.addEventListener('mouseup', (e) => {
      if (this.isDrawing) {
        this.finishDrawing(e)
      }
    })
  }

  startDrawing(e) {
    this.isDrawing = true
    const rect = this.canvas.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const operation = this.toolkit.operation
    
    if (operation === 'line') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      this.currentShape.setAttribute('x1', this.startPoint.x)
      this.currentShape.setAttribute('y1', this.startPoint.y)
      this.currentShape.setAttribute('x2', this.startPoint.x)
      this.currentShape.setAttribute('y2', this.startPoint.y)
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
      this.currentShape.setAttribute('stroke-linecap', 'round')
    } else if (operation === 'rect') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      this.currentShape.setAttribute('x', this.startPoint.x)
      this.currentShape.setAttribute('y', this.startPoint.y)
      this.currentShape.setAttribute('width', 0)
      this.currentShape.setAttribute('height', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'circle') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('r', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'ellipse') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('rx', 0)
      this.currentShape.setAttribute('ry', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    }
    
    this.canvas.appendChild(this.currentShape)
  }

  updateLine(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    this.currentShape.setAttribute('x2', currentPoint.x)
    this.currentShape.setAttribute('y2', currentPoint.y)
  }

  updateRect(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    this.currentShape.setAttribute('x', x)
    this.currentShape.setAttribute('y', y)
    this.currentShape.setAttribute('width', width)
    this.currentShape.setAttribute('height', height)
  }

  updateCircle(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radius = width / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('r', radius)
  }

  updateEllipse(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radiusX = width / 2
    const radiusY = height / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('rx', radiusX)
    this.currentShape.setAttribute('ry', radiusY)
  }

  finishDrawing(e) {
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
  }
}

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)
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
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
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
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\nclass DrawingCanvas {\n  constructor(canvasSelector, toolkit) {\n    this.canvas = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n    \n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.canvas.addEventListener('mousedown', (e) => {\n      const operation = this.toolkit.operation\n      \n      // Check if clicking on an existing shape for deletion\n      if (operation === 'delete' && e.target !== this.canvas) {\n        e.target.remove()\n        return\n      }\n      \n      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n        this.startDrawing(e)\n      }\n    })\n\n    this.canvas.addEventListener('mousemove', (e) => {\n      if (this.isDrawing) {\n        const operation = this.toolkit.operation\n        if (operation === 'line') {\n          this.updateLine(e)\n        } else if (operation === 'rect') {\n          this.updateRect(e)\n        } else if (operation === 'circle') {\n          this.updateCircle(e)\n        } else if (operation === 'ellipse') {\n          this.updateEllipse(e)\n        }\n      }\n    })\n\n    this.canvas.addEventListener('mouseup', (e) => {\n      if (this.isDrawing) {\n        this.finishDrawing(e)\n      }\n    })\n  }\n\n  startDrawing(e) {\n    this.isDrawing = true\n    const rect = this.canvas.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const operation = this.toolkit.operation\n    \n    if (operation === 'line') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      this.currentShape.setAttribute('x1', this.startPoint.x)\n      this.currentShape.setAttribute('y1', this.startPoint.y)\n      this.currentShape.setAttribute('x2', this.startPoint.x)\n      this.currentShape.setAttribute('y2', this.startPoint.y)\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n      this.currentShape.setAttribute('stroke-linecap', 'round')\n    } else if (operation === 'rect') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      this.currentShape.setAttribute('x', this.startPoint.x)\n      this.currentShape.setAttribute('y', this.startPoint.y)\n      this.currentShape.setAttribute('width', 0)\n      this.currentShape.setAttribute('height', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'circle') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('r', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'ellipse') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('rx', 0)\n      this.currentShape.setAttribute('ry', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    }\n    \n    this.canvas.appendChild(this.currentShape)\n  }\n\n  updateLine(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    this.currentShape.setAttribute('x2', currentPoint.x)\n    this.currentShape.setAttribute('y2', currentPoint.y)\n  }\n\n  updateRect(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    this.currentShape.setAttribute('x', x)\n    this.currentShape.setAttribute('y', y)\n    this.currentShape.setAttribute('width', width)\n    this.currentShape.setAttribute('height', height)\n  }\n\n  updateCircle(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radius = width / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('r', radius)\n  }\n\n  updateEllipse(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radiusX = width / 2\n    const radiusY = height / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('rx', radiusX)\n    this.currentShape.setAttribute('ry', radiusY)\n  }\n\n  finishDrawing(e) {\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n  }\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)\n})\n```"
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
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
}
```

## Response
```javascript
index.js
import { Toolkit } from './common/Toolkit'

class DrawingCanvas {
  constructor(canvasSelector, toolkit) {
    this.canvas = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
    
    this.bindEvents()
  }

  bindEvents() {
    this.canvas.addEventListener('mousedown', (e) => {
      const operation = this.toolkit.operation
      
      // Check if clicking on an existing shape for deletion
      if (operation === 'delete' && e.target !== this.canvas) {
        e.target.remove()
        return
      }

      // Check if clicking on an existing shape for filling
      if (operation === 'fill' && e.target !== this.canvas) {
        e.target.setAttribute('fill', this.toolkit.color)
        return
      }
      
      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
        this.startDrawing(e)
      }
    })

    this.canvas.addEventListener('mousemove', (e) => {
      if (this.isDrawing) {
        const operation = this.toolkit.operation
        if (operation === 'line') {
          this.updateLine(e)
        } else if (operation === 'rect') {
          this.updateRect(e)
        } else if (operation === 'circle') {
          this.updateCircle(e)
        } else if (operation === 'ellipse') {
          this.updateEllipse(e)
        }
      }
    })

    this.canvas.addEventListener('mouseup', (e) => {
      if (this.isDrawing) {
        this.finishDrawing(e)
      }
    })
  }

  startDrawing(e) {
    this.isDrawing = true
    const rect = this.canvas.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const operation = this.toolkit.operation
    
    if (operation === 'line') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      this.currentShape.setAttribute('x1', this.startPoint.x)
      this.currentShape.setAttribute('y1', this.startPoint.y)
      this.currentShape.setAttribute('x2', this.startPoint.x)
      this.currentShape.setAttribute('y2', this.startPoint.y)
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
      this.currentShape.setAttribute('stroke-linecap', 'round')
    } else if (operation === 'rect') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      this.currentShape.setAttribute('x', this.startPoint.x)
      this.currentShape.setAttribute('y', this.startPoint.y)
      this.currentShape.setAttribute('width', 0)
      this.currentShape.setAttribute('height', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'circle') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('r', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'ellipse') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('rx', 0)
      this.currentShape.setAttribute('ry', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    }
    
    this.canvas.appendChild(this.currentShape)
  }

  updateLine(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    this.currentShape.setAttribute('x2', currentPoint.x)
    this.currentShape.setAttribute('y2', currentPoint.y)
  }

  updateRect(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    this.currentShape.setAttribute('x', x)
    this.currentShape.setAttribute('y', y)
    this.currentShape.setAttribute('width', width)
    this.currentShape.setAttribute('height', height)
  }

  updateCircle(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radius = width / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('r', radius)
  }

  updateEllipse(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radiusX = width / 2
    const radiusY = height / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('rx', radiusX)
    this.currentShape.setAttribute('ry', radiusY)
  }

  finishDrawing(e) {
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
  }
}

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)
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
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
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
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\nclass DrawingCanvas {\n  constructor(canvasSelector, toolkit) {\n    this.canvas = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n    \n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.canvas.addEventListener('mousedown', (e) => {\n      const operation = this.toolkit.operation\n      \n      // Check if clicking on an existing shape for deletion\n      if (operation === 'delete' && e.target !== this.canvas) {\n        e.target.remove()\n        return\n      }\n\n      // Check if clicking on an existing shape for filling\n      if (operation === 'fill' && e.target !== this.canvas) {\n        e.target.setAttribute('fill', this.toolkit.color)\n        return\n      }\n      \n      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n        this.startDrawing(e)\n      }\n    })\n\n    this.canvas.addEventListener('mousemove', (e) => {\n      if (this.isDrawing) {\n        const operation = this.toolkit.operation\n        if (operation === 'line') {\n          this.updateLine(e)\n        } else if (operation === 'rect') {\n          this.updateRect(e)\n        } else if (operation === 'circle') {\n          this.updateCircle(e)\n        } else if (operation === 'ellipse') {\n          this.updateEllipse(e)\n        }\n      }\n    })\n\n    this.canvas.addEventListener('mouseup', (e) => {\n      if (this.isDrawing) {\n        this.finishDrawing(e)\n      }\n    })\n  }\n\n  startDrawing(e) {\n    this.isDrawing = true\n    const rect = this.canvas.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const operation = this.toolkit.operation\n    \n    if (operation === 'line') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      this.currentShape.setAttribute('x1', this.startPoint.x)\n      this.currentShape.setAttribute('y1', this.startPoint.y)\n      this.currentShape.setAttribute('x2', this.startPoint.x)\n      this.currentShape.setAttribute('y2', this.startPoint.y)\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n      this.currentShape.setAttribute('stroke-linecap', 'round')\n    } else if (operation === 'rect') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      this.currentShape.setAttribute('x', this.startPoint.x)\n      this.currentShape.setAttribute('y', this.startPoint.y)\n      this.currentShape.setAttribute('width', 0)\n      this.currentShape.setAttribute('height', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'circle') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('r', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'ellipse') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('rx', 0)\n      this.currentShape.setAttribute('ry', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    }\n    \n    this.canvas.appendChild(this.currentShape)\n  }\n\n  updateLine(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    this.currentShape.setAttribute('x2', currentPoint.x)\n    this.currentShape.setAttribute('y2', currentPoint.y)\n  }\n\n  updateRect(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    this.currentShape.setAttribute('x', x)\n    this.currentShape.setAttribute('y', y)\n    this.currentShape.setAttribute('width', width)\n    this.currentShape.setAttribute('height', height)\n  }\n\n  updateCircle(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radius = width / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('r', radius)\n  }\n\n  updateEllipse(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radiusX = width / 2\n    const radiusY = height / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('rx', radiusX)\n    this.currentShape.setAttribute('ry', radiusY)\n  }\n\n  finishDrawing(e) {\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n  }\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)\n})\n```"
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
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
}
```

## Response
```javascript
index.js
import { Toolkit } from './common/Toolkit'

class DrawingCanvas {
  constructor(canvasSelector, toolkit) {
    this.canvas = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
    
    this.bindEvents()
  }

  bindEvents() {
    this.canvas.addEventListener('mousedown', (e) => {
      const operation = this.toolkit.operation
      
      // Check if clicking on an existing shape for deletion
      if (operation === 'delete' && e.target !== this.canvas) {
        e.target.remove()
        return
      }

      // Check if clicking on an existing shape for filling
      if (operation === 'fill' && e.target !== this.canvas) {
        e.target.setAttribute('fill', this.toolkit.color)
        return
      }

      // Check if clicking on an existing shape for copying
      if (operation === 'copy' && e.target !== this.canvas) {
        this.copyShape(e.target)
        return
      }
      
      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
        this.startDrawing(e)
      }
    })

    this.canvas.addEventListener('mousemove', (e) => {
      if (this.isDrawing) {
        const operation = this.toolkit.operation
        if (operation === 'line') {
          this.updateLine(e)
        } else if (operation === 'rect') {
          this.updateRect(e)
        } else if (operation === 'circle') {
          this.updateCircle(e)
        } else if (operation === 'ellipse') {
          this.updateEllipse(e)
        }
      }
    })

    this.canvas.addEventListener('mouseup', (e) => {
      if (this.isDrawing) {
        this.finishDrawing(e)
      }
    })
  }

  copyShape(shape) {
    const clone = shape.cloneNode(true)
    
    if (shape.tagName === 'line') {
      const x1 = parseFloat(shape.getAttribute('x1'))
      const y1 = parseFloat(shape.getAttribute('y1'))
      const x2 = parseFloat(shape.getAttribute('x2'))
      const y2 = parseFloat(shape.getAttribute('y2'))
      
      clone.setAttribute('x1', x1 + 20)
      clone.setAttribute('y1', y1 + 20)
      clone.setAttribute('x2', x2 + 20)
      clone.setAttribute('y2', y2 + 20)
    } else if (shape.tagName === 'rect') {
      const x = parseFloat(shape.getAttribute('x'))
      const y = parseFloat(shape.getAttribute('y'))
      
      clone.setAttribute('x', x + 20)
      clone.setAttribute('y', y + 20)
    } else if (shape.tagName === 'circle') {
      const cx = parseFloat(shape.getAttribute('cx'))
      const cy = parseFloat(shape.getAttribute('cy'))
      
      clone.setAttribute('cx', cx + 20)
      clone.setAttribute('cy', cy + 20)
    } else if (shape.tagName === 'ellipse') {
      const cx = parseFloat(shape.getAttribute('cx'))
      const cy = parseFloat(shape.getAttribute('cy'))
      
      clone.setAttribute('cx', cx + 20)
      clone.setAttribute('cy', cy + 20)
    }
    
    this.canvas.appendChild(clone)
  }

  startDrawing(e) {
    this.isDrawing = true
    const rect = this.canvas.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const operation = this.toolkit.operation
    
    if (operation === 'line') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      this.currentShape.setAttribute('x1', this.startPoint.x)
      this.currentShape.setAttribute('y1', this.startPoint.y)
      this.currentShape.setAttribute('x2', this.startPoint.x)
      this.currentShape.setAttribute('y2', this.startPoint.y)
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
      this.currentShape.setAttribute('stroke-linecap', 'round')
    } else if (operation === 'rect') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      this.currentShape.setAttribute('x', this.startPoint.x)
      this.currentShape.setAttribute('y', this.startPoint.y)
      this.currentShape.setAttribute('width', 0)
      this.currentShape.setAttribute('height', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'circle') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('r', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'ellipse') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('rx', 0)
      this.currentShape.setAttribute('ry', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    }
    
    this.canvas.appendChild(this.currentShape)
  }

  updateLine(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    this.currentShape.setAttribute('x2', currentPoint.x)
    this.currentShape.setAttribute('y2', currentPoint.y)
  }

  updateRect(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    this.currentShape.setAttribute('x', x)
    this.currentShape.setAttribute('y', y)
    this.currentShape.setAttribute('width', width)
    this.currentShape.setAttribute('height', height)
  }

  updateCircle(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radius = width / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('r', radius)
  }

  updateEllipse(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radiusX = width / 2
    const radiusY = height / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('rx', radiusX)
    this.currentShape.setAttribute('ry', radiusY)
  }

  finishDrawing(e) {
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
  }
}

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)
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
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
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
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\nclass DrawingCanvas {\n  constructor(canvasSelector, toolkit) {\n    this.canvas = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n    \n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.canvas.addEventListener('mousedown', (e) => {\n      const operation = this.toolkit.operation\n      \n      // Check if clicking on an existing shape for deletion\n      if (operation === 'delete' && e.target !== this.canvas) {\n        e.target.remove()\n        return\n      }\n\n      // Check if clicking on an existing shape for filling\n      if (operation === 'fill' && e.target !== this.canvas) {\n        e.target.setAttribute('fill', this.toolkit.color)\n        return\n      }\n\n      // Check if clicking on an existing shape for copying\n      if (operation === 'copy' && e.target !== this.canvas) {\n        this.copyShape(e.target)\n        return\n      }\n      \n      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n        this.startDrawing(e)\n      }\n    })\n\n    this.canvas.addEventListener('mousemove', (e) => {\n      if (this.isDrawing) {\n        const operation = this.toolkit.operation\n        if (operation === 'line') {\n          this.updateLine(e)\n        } else if (operation === 'rect') {\n          this.updateRect(e)\n        } else if (operation === 'circle') {\n          this.updateCircle(e)\n        } else if (operation === 'ellipse') {\n          this.updateEllipse(e)\n        }\n      }\n    })\n\n    this.canvas.addEventListener('mouseup', (e) => {\n      if (this.isDrawing) {\n        this.finishDrawing(e)\n      }\n    })\n  }\n\n  copyShape(shape) {\n    const clone = shape.cloneNode(true)\n    \n    if (shape.tagName === 'line') {\n      const x1 = parseFloat(shape.getAttribute('x1'))\n      const y1 = parseFloat(shape.getAttribute('y1'))\n      const x2 = parseFloat(shape.getAttribute('x2'))\n      const y2 = parseFloat(shape.getAttribute('y2'))\n      \n      clone.setAttribute('x1', x1 + 20)\n      clone.setAttribute('y1', y1 + 20)\n      clone.setAttribute('x2', x2 + 20)\n      clone.setAttribute('y2', y2 + 20)\n    } else if (shape.tagName === 'rect') {\n      const x = parseFloat(shape.getAttribute('x'))\n      const y = parseFloat(shape.getAttribute('y'))\n      \n      clone.setAttribute('x', x + 20)\n      clone.setAttribute('y', y + 20)\n    } else if (shape.tagName === 'circle') {\n      const cx = parseFloat(shape.getAttribute('cx'))\n      const cy = parseFloat(shape.getAttribute('cy'))\n      \n      clone.setAttribute('cx', cx + 20)\n      clone.setAttribute('cy', cy + 20)\n    } else if (shape.tagName === 'ellipse') {\n      const cx = parseFloat(shape.getAttribute('cx'))\n      const cy = parseFloat(shape.getAttribute('cy'))\n      \n      clone.setAttribute('cx', cx + 20)\n      clone.setAttribute('cy', cy + 20)\n    }\n    \n    this.canvas.appendChild(clone)\n  }\n\n  startDrawing(e) {\n    this.isDrawing = true\n    const rect = this.canvas.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const operation = this.toolkit.operation\n    \n    if (operation === 'line') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      this.currentShape.setAttribute('x1', this.startPoint.x)\n      this.currentShape.setAttribute('y1', this.startPoint.y)\n      this.currentShape.setAttribute('x2', this.startPoint.x)\n      this.currentShape.setAttribute('y2', this.startPoint.y)\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n      this.currentShape.setAttribute('stroke-linecap', 'round')\n    } else if (operation === 'rect') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      this.currentShape.setAttribute('x', this.startPoint.x)\n      this.currentShape.setAttribute('y', this.startPoint.y)\n      this.currentShape.setAttribute('width', 0)\n      this.currentShape.setAttribute('height', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'circle') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('r', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'ellipse') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('rx', 0)\n      this.currentShape.setAttribute('ry', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    }\n    \n    this.canvas.appendChild(this.currentShape)\n  }\n\n  updateLine(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    this.currentShape.setAttribute('x2', currentPoint.x)\n    this.currentShape.setAttribute('y2', currentPoint.y)\n  }\n\n  updateRect(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    this.currentShape.setAttribute('x', x)\n    this.currentShape.setAttribute('y', y)\n    this.currentShape.setAttribute('width', width)\n    this.currentShape.setAttribute('height', height)\n  }\n\n  updateCircle(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radius = width / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('r', radius)\n  }\n\n  updateEllipse(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radiusX = width / 2\n    const radiusY = height / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('rx', radiusX)\n    this.currentShape.setAttribute('ry', radiusY)\n  }\n\n  finishDrawing(e) {\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n  }\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)\n})\n```"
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
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
}
```

## Response
```javascript
index.js
import { Toolkit } from './common/Toolkit'

class DrawingCanvas {
  constructor(canvasSelector, toolkit) {
    this.canvas = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
    
    this.bindEvents()
  }

  bindEvents() {
    this.canvas.addEventListener('mousedown', (e) => {
      const operation = this.toolkit.operation
      
      // Check if clicking on an existing shape for deletion
      if (operation === 'delete' && e.target !== this.canvas) {
        e.target.remove()
        return
      }

      // Check if clicking on an existing shape for filling
      if (operation === 'fill' && e.target !== this.canvas) {
        e.target.setAttribute('fill', this.toolkit.color)
        return
      }

      // Check if clicking on an existing shape for copying
      if (operation === 'copy' && e.target !== this.canvas) {
        this.copyShape(e.target)
        return
      }
      
      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
        this.startDrawing(e)
      }
    })

    this.canvas.addEventListener('mousemove', (e) => {
      if (this.isDrawing) {
        const operation = this.toolkit.operation
        if (operation === 'line') {
          this.updateLine(e)
        } else if (operation === 'rect') {
          this.updateRect(e)
        } else if (operation === 'circle') {
          this.updateCircle(e)
        } else if (operation === 'ellipse') {
          this.updateEllipse(e)
        }
      }
    })

    this.canvas.addEventListener('mouseup', (e) => {
      if (this.isDrawing) {
        this.finishDrawing(e)
      }
    })
  }

  copyShape(shape) {
    const clone = shape.cloneNode(true)
    
    if (shape.tagName === 'line') {
      const x1 = parseFloat(shape.getAttribute('x1'))
      const y1 = parseFloat(shape.getAttribute('y1'))
      const x2 = parseFloat(shape.getAttribute('x2'))
      const y2 = parseFloat(shape.getAttribute('y2'))
      
      clone.setAttribute('x1', x1 + 20)
      clone.setAttribute('y1', y1 + 20)
      clone.setAttribute('x2', x2 + 20)
      clone.setAttribute('y2', y2 + 20)
    } else if (shape.tagName === 'rect') {
      const x = parseFloat(shape.getAttribute('x'))
      const y = parseFloat(shape.getAttribute('y'))
      
      clone.setAttribute('x', x + 20)
      clone.setAttribute('y', y + 20)
    } else if (shape.tagName === 'circle') {
      const cx = parseFloat(shape.getAttribute('cx'))
      const cy = parseFloat(shape.getAttribute('cy'))
      
      clone.setAttribute('cx', cx + 20)
      clone.setAttribute('cy', cy + 20)
    } else if (shape.tagName === 'ellipse') {
      const cx = parseFloat(shape.getAttribute('cx'))
      const cy = parseFloat(shape.getAttribute('cy'))
      
      clone.setAttribute('cx', cx + 20)
      clone.setAttribute('cy', cy + 20)
    }
    
    this.canvas.appendChild(clone)
  }

  startDrawing(e) {
    this.isDrawing = true
    const rect = this.canvas.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const operation = this.toolkit.operation
    
    if (operation === 'line') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      this.currentShape.setAttribute('x1', this.startPoint.x)
      this.currentShape.setAttribute('y1', this.startPoint.y)
      this.currentShape.setAttribute('x2', this.startPoint.x)
      this.currentShape.setAttribute('y2', this.startPoint.y)
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
      this.currentShape.setAttribute('stroke-linecap', 'round')
    } else if (operation === 'rect') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      this.currentShape.setAttribute('x', this.startPoint.x)
      this.currentShape.setAttribute('y', this.startPoint.y)
      this.currentShape.setAttribute('width', 0)
      this.currentShape.setAttribute('height', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'circle') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('r', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'ellipse') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('rx', 0)
      this.currentShape.setAttribute('ry', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    }
    
    this.canvas.appendChild(this.currentShape)
  }

  updateLine(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const deltaX = currentPoint.x - this.startPoint.x
    const deltaY = currentPoint.y - this.startPoint.y
    const length = Math.sqrt(deltaX * deltaX + deltaY * deltaY)
    const minLength = this.toolkit.lineWidth

    if (length < minLength && length > 0) {
      const scale = minLength / length
      currentPoint.x = this.startPoint.x + deltaX * scale
      currentPoint.y = this.startPoint.y + deltaY * scale
    }

    this.currentShape.setAttribute('x2', currentPoint.x)
    this.currentShape.setAttribute('y2', currentPoint.y)
  }

  updateRect(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    let width = Math.abs(currentPoint.x - this.startPoint.x)
    let height = Math.abs(currentPoint.y - this.startPoint.y)

    const minSize = this.toolkit.lineWidth
    if (width < minSize) width = minSize
    if (height < minSize) height = minSize

    this.currentShape.setAttribute('x', x)
    this.currentShape.setAttribute('y', y)
    this.currentShape.setAttribute('width', width)
    this.currentShape.setAttribute('height', height)
  }

  updateCircle(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radius = width / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('r', radius)
  }

  updateEllipse(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radiusX = width / 2
    const radiusY = height / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('rx', radiusX)
    this.currentShape.setAttribute('ry', radiusY)
  }

  finishDrawing(e) {
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
  }
}

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)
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
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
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
          "text": "```index.js\nimport { Toolkit } from './common/Toolkit'\n\nclass DrawingCanvas {\n  constructor(canvasSelector, toolkit) {\n    this.canvas = document.querySelector(canvasSelector)\n    this.toolkit = toolkit\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n    \n    this.bindEvents()\n  }\n\n  bindEvents() {\n    this.canvas.addEventListener('mousedown', (e) => {\n      const operation = this.toolkit.operation\n      \n      // Check if clicking on an existing shape for deletion\n      if (operation === 'delete' && e.target !== this.canvas) {\n        e.target.remove()\n        return\n      }\n\n      // Check if clicking on an existing shape for filling\n      if (operation === 'fill' && e.target !== this.canvas) {\n        e.target.setAttribute('fill', this.toolkit.color)\n        return\n      }\n\n      // Check if clicking on an existing shape for copying\n      if (operation === 'copy' && e.target !== this.canvas) {\n        this.copyShape(e.target)\n        return\n      }\n      \n      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {\n        this.startDrawing(e)\n      }\n    })\n\n    this.canvas.addEventListener('mousemove', (e) => {\n      if (this.isDrawing) {\n        const operation = this.toolkit.operation\n        if (operation === 'line') {\n          this.updateLine(e)\n        } else if (operation === 'rect') {\n          this.updateRect(e)\n        } else if (operation === 'circle') {\n          this.updateCircle(e)\n        } else if (operation === 'ellipse') {\n          this.updateEllipse(e)\n        }\n      }\n    })\n\n    this.canvas.addEventListener('mouseup', (e) => {\n      if (this.isDrawing) {\n        this.finishDrawing(e)\n      }\n    })\n  }\n\n  copyShape(shape) {\n    const clone = shape.cloneNode(true)\n    \n    if (shape.tagName === 'line') {\n      const x1 = parseFloat(shape.getAttribute('x1'))\n      const y1 = parseFloat(shape.getAttribute('y1'))\n      const x2 = parseFloat(shape.getAttribute('x2'))\n      const y2 = parseFloat(shape.getAttribute('y2'))\n      \n      clone.setAttribute('x1', x1 + 20)\n      clone.setAttribute('y1', y1 + 20)\n      clone.setAttribute('x2', x2 + 20)\n      clone.setAttribute('y2', y2 + 20)\n    } else if (shape.tagName === 'rect') {\n      const x = parseFloat(shape.getAttribute('x'))\n      const y = parseFloat(shape.getAttribute('y'))\n      \n      clone.setAttribute('x', x + 20)\n      clone.setAttribute('y', y + 20)\n    } else if (shape.tagName === 'circle') {\n      const cx = parseFloat(shape.getAttribute('cx'))\n      const cy = parseFloat(shape.getAttribute('cy'))\n      \n      clone.setAttribute('cx', cx + 20)\n      clone.setAttribute('cy', cy + 20)\n    } else if (shape.tagName === 'ellipse') {\n      const cx = parseFloat(shape.getAttribute('cx'))\n      const cy = parseFloat(shape.getAttribute('cy'))\n      \n      clone.setAttribute('cx', cx + 20)\n      clone.setAttribute('cy', cy + 20)\n    }\n    \n    this.canvas.appendChild(clone)\n  }\n\n  startDrawing(e) {\n    this.isDrawing = true\n    const rect = this.canvas.getBoundingClientRect()\n    this.startPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const operation = this.toolkit.operation\n    \n    if (operation === 'line') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      this.currentShape.setAttribute('x1', this.startPoint.x)\n      this.currentShape.setAttribute('y1', this.startPoint.y)\n      this.currentShape.setAttribute('x2', this.startPoint.x)\n      this.currentShape.setAttribute('y2', this.startPoint.y)\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n      this.currentShape.setAttribute('stroke-linecap', 'round')\n    } else if (operation === 'rect') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      this.currentShape.setAttribute('x', this.startPoint.x)\n      this.currentShape.setAttribute('y', this.startPoint.y)\n      this.currentShape.setAttribute('width', 0)\n      this.currentShape.setAttribute('height', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'circle') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('r', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    } else if (operation === 'ellipse') {\n      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      this.currentShape.setAttribute('cx', this.startPoint.x)\n      this.currentShape.setAttribute('cy', this.startPoint.y)\n      this.currentShape.setAttribute('rx', 0)\n      this.currentShape.setAttribute('ry', 0)\n      this.currentShape.setAttribute('fill', 'white')\n      this.currentShape.setAttribute('stroke', this.toolkit.color)\n      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)\n    }\n    \n    this.canvas.appendChild(this.currentShape)\n  }\n\n  updateLine(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const deltaX = currentPoint.x - this.startPoint.x\n    const deltaY = currentPoint.y - this.startPoint.y\n    const length = Math.sqrt(deltaX * deltaX + deltaY * deltaY)\n    const minLength = this.toolkit.lineWidth\n\n    if (length < minLength && length > 0) {\n      const scale = minLength / length\n      currentPoint.x = this.startPoint.x + deltaX * scale\n      currentPoint.y = this.startPoint.y + deltaY * scale\n    }\n\n    this.currentShape.setAttribute('x2', currentPoint.x)\n    this.currentShape.setAttribute('y2', currentPoint.y)\n  }\n\n  updateRect(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    let width = Math.abs(currentPoint.x - this.startPoint.x)\n    let height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const minSize = this.toolkit.lineWidth\n    if (width < minSize) width = minSize\n    if (height < minSize) height = minSize\n\n    this.currentShape.setAttribute('x', x)\n    this.currentShape.setAttribute('y', y)\n    this.currentShape.setAttribute('width', width)\n    this.currentShape.setAttribute('height', height)\n  }\n\n  updateCircle(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radius = width / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('r', radius)\n  }\n\n  updateEllipse(e) {\n    if (!this.currentShape) return\n    \n    const rect = this.canvas.getBoundingClientRect()\n    const currentPoint = {\n      x: e.clientX - rect.left,\n      y: e.clientY - rect.top\n    }\n\n    const x = Math.min(this.startPoint.x, currentPoint.x)\n    const y = Math.min(this.startPoint.y, currentPoint.y)\n    const width = Math.abs(currentPoint.x - this.startPoint.x)\n    const height = Math.abs(currentPoint.y - this.startPoint.y)\n\n    const centerX = x + width / 2\n    const centerY = y + height / 2\n    const radiusX = width / 2\n    const radiusY = height / 2\n\n    this.currentShape.setAttribute('cx', centerX)\n    this.currentShape.setAttribute('cy', centerY)\n    this.currentShape.setAttribute('rx', radiusX)\n    this.currentShape.setAttribute('ry', radiusY)\n  }\n\n  finishDrawing(e) {\n    this.isDrawing = false\n    this.startPoint = null\n    this.currentShape = null\n  }\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)\n})\n```"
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
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  ._dist,common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 42 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:22:1 › create minimal line ───────────────────────────────────\n    Error: expect(received).toBeCloseTo(expected)\n    Expected: 9\n    Received: 0\n    Expected precision:    2\n    Expected difference: < 0.005\n    Received difference:   9\n      35 |\n      36 |   const offset = await getOffsetByLocator(shape)\n    > 37 |   await expect(Math.sqrt(offset.width ** 2 + offset.height ** 2)).toBeCloseTo(9)\n         |                                                                   ^\n      38 | })\n      39 |\n      40 | test('create minimal line 2', async ({ page }) => {\n        at ./task-8.spec.js:37:67\n    Error Context: test-results/task-8-create-minimal-line-chromium/error-context.md\n  2) [chromium] › test/task-8.spec.js:80:1 › create minimal rect ───────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"9\"\n    Received: \"0\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"50\" y=\"50\" width=\"0\" height=\"0\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></rect>\n          - unexpected value \"0\"\n      91 |   await expect(shape).toHaveAttribute('x', '50')\n      92 |   await expect(shape).toHaveAttribute('y', '50')\n    > 93 |   await expect(shape).toHaveAttribute('width', '9')\n         |                       ^\n      94 |   await expect(shape).toHaveAttribute('height', '9')\n      95 | })\n      96 |\n        at ./task-8.spec.js:93:23\n    Error Context: test-results/task-8-create-minimal-rect-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-8.spec.js:22:1 › create minimal line ────────────────────────────────────\n    [chromium] › test/task-8.spec.js:80:1 › create minimal rect ────────────────────────────────────\n  40 passed (8.5s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
}
```

## Response
```javascript
index.js
import { Toolkit } from './common/Toolkit'

class DrawingCanvas {
  constructor(canvasSelector, toolkit) {
    this.canvas = document.querySelector(canvasSelector)
    this.toolkit = toolkit
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
    
    this.bindEvents()
  }

  bindEvents() {
    this.canvas.addEventListener('mousedown', (e) => {
      const operation = this.toolkit.operation
      
      // Check if clicking on an existing shape for deletion
      if (operation === 'delete' && e.target !== this.canvas) {
        e.target.remove()
        return
      }

      // Check if clicking on an existing shape for filling
      if (operation === 'fill' && e.target !== this.canvas) {
        e.target.setAttribute('fill', this.toolkit.color)
        return
      }

      // Check if clicking on an existing shape for copying
      if (operation === 'copy' && e.target !== this.canvas) {
        this.copyShape(e.target)
        return
      }
      
      if (operation === 'line' || operation === 'rect' || operation === 'circle' || operation === 'ellipse') {
        this.startDrawing(e)
      }
    })

    this.canvas.addEventListener('mousemove', (e) => {
      if (this.isDrawing) {
        const operation = this.toolkit.operation
        if (operation === 'line') {
          this.updateLine(e)
        } else if (operation === 'rect') {
          this.updateRect(e)
        } else if (operation === 'circle') {
          this.updateCircle(e)
        } else if (operation === 'ellipse') {
          this.updateEllipse(e)
        }
      }
    })

    this.canvas.addEventListener('mouseup', (e) => {
      if (this.isDrawing) {
        this.finishDrawing(e)
      }
    })
  }

  copyShape(shape) {
    const clone = shape.cloneNode(true)
    
    if (shape.tagName === 'line') {
      const x1 = parseFloat(shape.getAttribute('x1'))
      const y1 = parseFloat(shape.getAttribute('y1'))
      const x2 = parseFloat(shape.getAttribute('x2'))
      const y2 = parseFloat(shape.getAttribute('y2'))
      
      clone.setAttribute('x1', x1 + 20)
      clone.setAttribute('y1', y1 + 20)
      clone.setAttribute('x2', x2 + 20)
      clone.setAttribute('y2', y2 + 20)
    } else if (shape.tagName === 'rect') {
      const x = parseFloat(shape.getAttribute('x'))
      const y = parseFloat(shape.getAttribute('y'))
      
      clone.setAttribute('x', x + 20)
      clone.setAttribute('y', y + 20)
    } else if (shape.tagName === 'circle') {
      const cx = parseFloat(shape.getAttribute('cx'))
      const cy = parseFloat(shape.getAttribute('cy'))
      
      clone.setAttribute('cx', cx + 20)
      clone.setAttribute('cy', cy + 20)
    } else if (shape.tagName === 'ellipse') {
      const cx = parseFloat(shape.getAttribute('cx'))
      const cy = parseFloat(shape.getAttribute('cy'))
      
      clone.setAttribute('cx', cx + 20)
      clone.setAttribute('cy', cy + 20)
    }
    
    this.canvas.appendChild(clone)
  }

  startDrawing(e) {
    this.isDrawing = true
    const rect = this.canvas.getBoundingClientRect()
    this.startPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const operation = this.toolkit.operation
    
    if (operation === 'line') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      this.currentShape.setAttribute('x1', this.startPoint.x)
      this.currentShape.setAttribute('y1', this.startPoint.y)
      this.currentShape.setAttribute('x2', this.startPoint.x)
      this.currentShape.setAttribute('y2', this.startPoint.y)
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
      this.currentShape.setAttribute('stroke-linecap', 'round')
    } else if (operation === 'rect') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      this.currentShape.setAttribute('x', this.startPoint.x)
      this.currentShape.setAttribute('y', this.startPoint.y)
      this.currentShape.setAttribute('width', this.toolkit.lineWidth)
      this.currentShape.setAttribute('height', this.toolkit.lineWidth)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'circle') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('r', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    } else if (operation === 'ellipse') {
      this.currentShape = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      this.currentShape.setAttribute('cx', this.startPoint.x)
      this.currentShape.setAttribute('cy', this.startPoint.y)
      this.currentShape.setAttribute('rx', 0)
      this.currentShape.setAttribute('ry', 0)
      this.currentShape.setAttribute('fill', 'white')
      this.currentShape.setAttribute('stroke', this.toolkit.color)
      this.currentShape.setAttribute('stroke-width', this.toolkit.lineWidth)
    }
    
    this.canvas.appendChild(this.currentShape)
  }

  updateLine(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const deltaX = currentPoint.x - this.startPoint.x
    const deltaY = currentPoint.y - this.startPoint.y
    const length = Math.sqrt(deltaX * deltaX + deltaY * deltaY)
    const minLength = this.toolkit.lineWidth

    if (length < minLength && length > 0) {
      const scale = minLength / length
      currentPoint.x = this.startPoint.x + deltaX * scale
      currentPoint.y = this.startPoint.y + deltaY * scale
    } else if (length === 0) {
      // If no movement, create a minimal line in the direction of line width
      currentPoint.x = this.startPoint.x + minLength
      currentPoint.y = this.startPoint.y
    }

    this.currentShape.setAttribute('x2', currentPoint.x)
    this.currentShape.setAttribute('y2', currentPoint.y)
  }

  updateRect(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    let width = Math.abs(currentPoint.x - this.startPoint.x)
    let height = Math.abs(currentPoint.y - this.startPoint.y)

    const minSize = this.toolkit.lineWidth
    if (width < minSize) width = minSize
    if (height < minSize) height = minSize

    this.currentShape.setAttribute('x', x)
    this.currentShape.setAttribute('y', y)
    this.currentShape.setAttribute('width', width)
    this.currentShape.setAttribute('height', height)
  }

  updateCircle(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radius = width / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('r', radius)
  }

  updateEllipse(e) {
    if (!this.currentShape) return
    
    const rect = this.canvas.getBoundingClientRect()
    const currentPoint = {
      x: e.clientX - rect.left,
      y: e.clientY - rect.top
    }

    const x = Math.min(this.startPoint.x, currentPoint.x)
    const y = Math.min(this.startPoint.y, currentPoint.y)
    const width = Math.abs(currentPoint.x - this.startPoint.x)
    const height = Math.abs(currentPoint.y - this.startPoint.y)

    const centerX = x + width / 2
    const centerY = y + height / 2
    const radiusX = width / 2
    const radiusY = height / 2

    this.currentShape.setAttribute('cx', centerX)
    this.currentShape.setAttribute('cy', centerY)
    this.currentShape.setAttribute('rx', radiusX)
    this.currentShape.setAttribute('ry', radiusY)
  }

  finishDrawing(e) {
    this.isDrawing = false
    this.startPoint = null
    this.currentShape = null
  }
}

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')
  const drawingCanvas = new DrawingCanvas('.canvas', toolkit)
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

```scss
index.scss
@use './common/config';
@use './common/Toolkit';
@use './common/Canvas';
```
