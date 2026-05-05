# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: css-tokens\ndescription: Provides foundational CSS design tokens (custom properties) for typography, spacing, colors, borders, z-index, and transitions. Use when setting up a base token system for a web project.\n---\n\n# CSS Design Tokens Skill\n\n## Purpose\n\nThis skill provides a comprehensive set of CSS design tokens (custom properties) to establish a consistent design foundation for web projects. Use this skill when the user requests a base token system or design tokens for their CSS.\n\n## When to Use This Skill\n\nUse this skill when the user asks for:\n\n- \"Add design tokens to my project\"\n- \"Set up CSS tokens\"\n- \"Create a tokens file\"\n- \"Add base CSS variables\"\n- Similar requests for foundational CSS custom properties\n\n## When NOT to Use This Skill\n\n- User already has an existing design token system (suggest modifications instead)\n- User specifically requests a framework-specific token system (e.g., Tailwind config, CSS-in-JS tokens)\n- User only needs a subset of tokens (offer to extract specific categories)\n\n## What This Skill Provides\n\nA complete `tokens.css` file with a comprehensive design token system:\n\n- **Typography**: Font families, weights, and a modular size scale (xs to 4xl)\n- **Spacing**: Consistent size scale from 4px to 96px, named by pixel value\n- **Colors**: Using `oklch()` color space for perceptually uniform colors with light/dark mode variants for surfaces, text, brand, interactive elements, and semantic states\n- **Borders**: Radius values derived from the size scale (sm to full)\n- **Z-index**: Named layers for stacking context (dropdown, modal, toast, etc.)\n- **Transitions**: Standard timing values (fast, base, slow)\n\nUsers can reference individual tokens using CSS custom property syntax: `var(--token-name)`\n\n## Token Content\n\nThe complete token definitions are located in `references/tokens.css` within this skill directory. This file contains all the CSS custom property declarations organized by category.\n\n## How to Use This Skill\n\n### 1. Detect CSS Directory\n\nSearch the project for common CSS directory names:\n\n- `css/`\n- `styles/`\n- `assets/css/`\n- `stylesheets/`\n- `src/css/`\n- `src/styles/`\n\nCheck directories at multiple levels (root, `src/`, `public/`, `assets/`).\n\n### 2. Confirm Location with User\n\n**If a CSS directory is found:**\n\nPresent the discovered location and ask for confirmation:\n\n```text\nI found a CSS directory at [path]. Should I add the design tokens to this directory in a file named `tokens.css`?\n\nIf you'd like a different location or filename, please specify both.\n```\n\n**If no CSS directory is found:**\n\nAsk the user directly:\n\n```text\nI couldn't find an existing CSS directory in your project. Please specify:\n1. The directory path where you'd like the tokens file (I can create it if needed)\n2. The filename (e.g., `tokens.css`, `design-tokens.css`)\n```\n\n### 3. Write the Tokens File\n\nOnce confirmed, write the complete tokens file to the specified location. Use the exact content from `references/tokens.css` in this skill directory.\n\n### 4. Inform User About Import\n\nAfter successfully writing the file, inform the user:\n\n✓ Design tokens written to [full-path]\n\nTo use these tokens in your project, import this file in your main CSS file or HTML:\n\n**In CSS:**\n\n```css\n@import url('path/to/tokens.css');\n```\n\n**In HTML:**\n\n```html\n<link rel=\"stylesheet\" href=\"path/to/tokens.css\" />\n```\n\nThe tokens are now available as CSS custom properties throughout your project (e.g., `var(--color-primary)`, `var(--size-16)`).\n\n## Customization\n\nThese tokens provide a solid foundation but are meant to be customized for your project:\n\n- Adjust color values to match your brand\n- Modify the spacing scale to fit your design system\n- Add project-specific tokens as needed\n- Extend categories with additional tokens (animations, shadows, etc.)\n\nThis is a **scaffolding skill** - it sets up the initial structure but doesn't handle ongoing modifications.\n\n## Important Notes\n\n- **Do NOT make assumptions** about directory structure or filename if the user hasn't specified\n- **Always confirm** the location before writing\n- **Create directories** if needed and confirmed by user\n- The tokens file includes both light and dark mode color schemes using `prefers-color-scheme`\n- The `oklch()` color space provides perceptually uniform colors for better accessibility and consistency\n\n"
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

  const getPoint = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (evt) => {
    if (toolkit.operation !== 'line') return

    isDrawing = true
    const { x, y } = getPoint(evt)
    startX = x
    startY = y

    currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    currentLine.setAttribute('x1', startX)
    currentLine.setAttribute('y1', startY)
    currentLine.setAttribute('x2', startX)
    currentLine.setAttribute('y2', startY)
    currentLine.setAttribute('stroke', toolkit.color)
    currentLine.setAttribute('stroke-width', toolkit.lineWidth)
    currentLine.setAttribute('stroke-linecap', 'round')

    svg.appendChild(currentLine)
  })

  svg.addEventListener('mousemove', (evt) => {
    if (!isDrawing || toolkit.operation !== 'line' || !currentLine) return

    const { x, y } = getPoint(evt)
    currentLine.setAttribute('x2', x)
    currentLine.setAttribute('y2', y)
  })

  const endDrawing = (evt) => {
    if (!isDrawing || toolkit.operation !== 'line') return

    isDrawing = false
    const { x, y } = getPoint(evt)
    if (currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
      currentLine = null
    }
  }

  svg.addEventListener('mouseup', endDrawing)
  svg.addEventListener('mouseleave', () => {
    if (isDrawing && currentLine) {
      svg.removeChild(currentLine)
      currentLine = null
      isDrawing = false
    }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: css-tokens\ndescription: Provides foundational CSS design tokens (custom properties) for typography, spacing, colors, borders, z-index, and transitions. Use when setting up a base token system for a web project.\n---\n\n# CSS Design Tokens Skill\n\n## Purpose\n\nThis skill provides a comprehensive set of CSS design tokens (custom properties) to establish a consistent design foundation for web projects. Use this skill when the user requests a base token system or design tokens for their CSS.\n\n## When to Use This Skill\n\nUse this skill when the user asks for:\n\n- \"Add design tokens to my project\"\n- \"Set up CSS tokens\"\n- \"Create a tokens file\"\n- \"Add base CSS variables\"\n- Similar requests for foundational CSS custom properties\n\n## When NOT to Use This Skill\n\n- User already has an existing design token system (suggest modifications instead)\n- User specifically requests a framework-specific token system (e.g., Tailwind config, CSS-in-JS tokens)\n- User only needs a subset of tokens (offer to extract specific categories)\n\n## What This Skill Provides\n\nA complete `tokens.css` file with a comprehensive design token system:\n\n- **Typography**: Font families, weights, and a modular size scale (xs to 4xl)\n- **Spacing**: Consistent size scale from 4px to 96px, named by pixel value\n- **Colors**: Using `oklch()` color space for perceptually uniform colors with light/dark mode variants for surfaces, text, brand, interactive elements, and semantic states\n- **Borders**: Radius values derived from the size scale (sm to full)\n- **Z-index**: Named layers for stacking context (dropdown, modal, toast, etc.)\n- **Transitions**: Standard timing values (fast, base, slow)\n\nUsers can reference individual tokens using CSS custom property syntax: `var(--token-name)`\n\n## Token Content\n\nThe complete token definitions are located in `references/tokens.css` within this skill directory. This file contains all the CSS custom property declarations organized by category.\n\n## How to Use This Skill\n\n### 1. Detect CSS Directory\n\nSearch the project for common CSS directory names:\n\n- `css/`\n- `styles/`\n- `assets/css/`\n- `stylesheets/`\n- `src/css/`\n- `src/styles/`\n\nCheck directories at multiple levels (root, `src/`, `public/`, `assets/`).\n\n### 2. Confirm Location with User\n\n**If a CSS directory is found:**\n\nPresent the discovered location and ask for confirmation:\n\n```text\nI found a CSS directory at [path]. Should I add the design tokens to this directory in a file named `tokens.css`?\n\nIf you'd like a different location or filename, please specify both.\n```\n\n**If no CSS directory is found:**\n\nAsk the user directly:\n\n```text\nI couldn't find an existing CSS directory in your project. Please specify:\n1. The directory path where you'd like the tokens file (I can create it if needed)\n2. The filename (e.g., `tokens.css`, `design-tokens.css`)\n```\n\n### 3. Write the Tokens File\n\nOnce confirmed, write the complete tokens file to the specified location. Use the exact content from `references/tokens.css` in this skill directory.\n\n### 4. Inform User About Import\n\nAfter successfully writing the file, inform the user:\n\n✓ Design tokens written to [full-path]\n\nTo use these tokens in your project, import this file in your main CSS file or HTML:\n\n**In CSS:**\n\n```css\n@import url('path/to/tokens.css');\n```\n\n**In HTML:**\n\n```html\n<link rel=\"stylesheet\" href=\"path/to/tokens.css\" />\n```\n\nThe tokens are now available as CSS custom properties throughout your project (e.g., `var(--color-primary)`, `var(--size-16)`).\n\n## Customization\n\nThese tokens provide a solid foundation but are meant to be customized for your project:\n\n- Adjust color values to match your brand\n- Modify the spacing scale to fit your design system\n- Add project-specific tokens as needed\n- Extend categories with additional tokens (animations, shadows, etc.)\n\nThis is a **scaffolding skill** - it sets up the initial structure but doesn't handle ongoing modifications.\n\n## Important Notes\n\n- **Do NOT make assumptions** about directory structure or filename if the user hasn't specified\n- **Always confirm** the location before writing\n- **Create directories** if needed and confirmed by user\n- The tokens file includes both light and dark mode color schemes using `prefers-color-scheme`\n- The `oklch()` color space provides perceptually uniform colors for better accessibility and consistency\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let startX = 0\n  let startY = 0\n\n  const getPoint = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (evt) => {\n    if (toolkit.operation !== 'line') return\n\n    isDrawing = true\n    const { x, y } = getPoint(evt)\n    startX = x\n    startY = y\n\n    currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    currentLine.setAttribute('x1', startX)\n    currentLine.setAttribute('y1', startY)\n    currentLine.setAttribute('x2', startX)\n    currentLine.setAttribute('y2', startY)\n    currentLine.setAttribute('stroke', toolkit.color)\n    currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n    currentLine.setAttribute('stroke-linecap', 'round')\n\n    svg.appendChild(currentLine)\n  })\n\n  svg.addEventListener('mousemove', (evt) => {\n    if (!isDrawing || toolkit.operation !== 'line' || !currentLine) return\n\n    const { x, y } = getPoint(evt)\n    currentLine.setAttribute('x2', x)\n    currentLine.setAttribute('y2', y)\n  })\n\n  const endDrawing = (evt) => {\n    if (!isDrawing || toolkit.operation !== 'line') return\n\n    isDrawing = false\n    const { x, y } = getPoint(evt)\n    if (currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n      currentLine = null\n    }\n  }\n\n  svg.addEventListener('mouseup', endDrawing)\n  svg.addEventListener('mouseleave', () => {\n    if (isDrawing && currentLine) {\n      svg.removeChild(currentLine)\n      currentLine = null\n      isDrawing = false\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const getPoint = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (evt) => {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect') return

    isDrawing = true
    const { x, y } = getPoint(evt)
    startX = x
    startY = y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    }
  })

  svg.addEventListener('mousemove', (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
    }
  })

  const endDrawing = (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
      currentRect = null
    }

    isDrawing = false
  }

  svg.addEventListener('mouseup', endDrawing)
  svg.addEventListener('mouseleave', () => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      svg.removeChild(currentLine)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect) {
      svg.removeChild(currentRect)
      currentRect = null
    }

    isDrawing = false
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: css-tokens\ndescription: Provides foundational CSS design tokens (custom properties) for typography, spacing, colors, borders, z-index, and transitions. Use when setting up a base token system for a web project.\n---\n\n# CSS Design Tokens Skill\n\n## Purpose\n\nThis skill provides a comprehensive set of CSS design tokens (custom properties) to establish a consistent design foundation for web projects. Use this skill when the user requests a base token system or design tokens for their CSS.\n\n## When to Use This Skill\n\nUse this skill when the user asks for:\n\n- \"Add design tokens to my project\"\n- \"Set up CSS tokens\"\n- \"Create a tokens file\"\n- \"Add base CSS variables\"\n- Similar requests for foundational CSS custom properties\n\n## When NOT to Use This Skill\n\n- User already has an existing design token system (suggest modifications instead)\n- User specifically requests a framework-specific token system (e.g., Tailwind config, CSS-in-JS tokens)\n- User only needs a subset of tokens (offer to extract specific categories)\n\n## What This Skill Provides\n\nA complete `tokens.css` file with a comprehensive design token system:\n\n- **Typography**: Font families, weights, and a modular size scale (xs to 4xl)\n- **Spacing**: Consistent size scale from 4px to 96px, named by pixel value\n- **Colors**: Using `oklch()` color space for perceptually uniform colors with light/dark mode variants for surfaces, text, brand, interactive elements, and semantic states\n- **Borders**: Radius values derived from the size scale (sm to full)\n- **Z-index**: Named layers for stacking context (dropdown, modal, toast, etc.)\n- **Transitions**: Standard timing values (fast, base, slow)\n\nUsers can reference individual tokens using CSS custom property syntax: `var(--token-name)`\n\n## Token Content\n\nThe complete token definitions are located in `references/tokens.css` within this skill directory. This file contains all the CSS custom property declarations organized by category.\n\n## How to Use This Skill\n\n### 1. Detect CSS Directory\n\nSearch the project for common CSS directory names:\n\n- `css/`\n- `styles/`\n- `assets/css/`\n- `stylesheets/`\n- `src/css/`\n- `src/styles/`\n\nCheck directories at multiple levels (root, `src/`, `public/`, `assets/`).\n\n### 2. Confirm Location with User\n\n**If a CSS directory is found:**\n\nPresent the discovered location and ask for confirmation:\n\n```text\nI found a CSS directory at [path]. Should I add the design tokens to this directory in a file named `tokens.css`?\n\nIf you'd like a different location or filename, please specify both.\n```\n\n**If no CSS directory is found:**\n\nAsk the user directly:\n\n```text\nI couldn't find an existing CSS directory in your project. Please specify:\n1. The directory path where you'd like the tokens file (I can create it if needed)\n2. The filename (e.g., `tokens.css`, `design-tokens.css`)\n```\n\n### 3. Write the Tokens File\n\nOnce confirmed, write the complete tokens file to the specified location. Use the exact content from `references/tokens.css` in this skill directory.\n\n### 4. Inform User About Import\n\nAfter successfully writing the file, inform the user:\n\n✓ Design tokens written to [full-path]\n\nTo use these tokens in your project, import this file in your main CSS file or HTML:\n\n**In CSS:**\n\n```css\n@import url('path/to/tokens.css');\n```\n\n**In HTML:**\n\n```html\n<link rel=\"stylesheet\" href=\"path/to/tokens.css\" />\n```\n\nThe tokens are now available as CSS custom properties throughout your project (e.g., `var(--color-primary)`, `var(--size-16)`).\n\n## Customization\n\nThese tokens provide a solid foundation but are meant to be customized for your project:\n\n- Adjust color values to match your brand\n- Modify the spacing scale to fit your design system\n- Add project-specific tokens as needed\n- Extend categories with additional tokens (animations, shadows, etc.)\n\nThis is a **scaffolding skill** - it sets up the initial structure but doesn't handle ongoing modifications.\n\n## Important Notes\n\n- **Do NOT make assumptions** about directory structure or filename if the user hasn't specified\n- **Always confirm** the location before writing\n- **Create directories** if needed and confirmed by user\n- The tokens file includes both light and dark mode color schemes using `prefers-color-scheme`\n- The `oklch()` color space provides perceptually uniform colors for better accessibility and consistency\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let startX = 0\n  let startY = 0\n\n  const getPoint = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (evt) => {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect') return\n\n    isDrawing = true\n    const { x, y } = getPoint(evt)\n    startX = x\n    startY = y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    }\n  })\n\n  svg.addEventListener('mousemove', (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n    }\n  })\n\n  const endDrawing = (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n      currentRect = null\n    }\n\n    isDrawing = false\n  }\n\n  svg.addEventListener('mouseup', endDrawing)\n  svg.addEventListener('mouseleave', () => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      svg.removeChild(currentLine)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      svg.removeChild(currentRect)\n      currentRect = null\n    }\n\n    isDrawing = false\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label circle, use mouse in canvas to draw a svg circle (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The circle's center is the rect center, radius is the half rect width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const getPoint = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (evt) => {
    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle') return

    isDrawing = true
    const { x, y } = getPoint(evt)
    startX = x
    startY = y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    }
  })

  svg.addEventListener('mousemove', (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = rectWidth / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    }
  })

  const endDrawing = (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = rectWidth / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      currentRect = null
      currentCircle = null
    }

    isDrawing = false
  }

  svg.addEventListener('mouseup', endDrawing)
  svg.addEventListener('mouseleave', () => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      svg.removeChild(currentLine)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle) {
      svg.removeChild(currentRect)
      currentRect = null
    } else if (toolkit.operation === 'circle') {
      if (currentCircle) {
        svg.removeChild(currentCircle)
        currentCircle = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    }

    isDrawing = false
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: css-tokens\ndescription: Provides foundational CSS design tokens (custom properties) for typography, spacing, colors, borders, z-index, and transitions. Use when setting up a base token system for a web project.\n---\n\n# CSS Design Tokens Skill\n\n## Purpose\n\nThis skill provides a comprehensive set of CSS design tokens (custom properties) to establish a consistent design foundation for web projects. Use this skill when the user requests a base token system or design tokens for their CSS.\n\n## When to Use This Skill\n\nUse this skill when the user asks for:\n\n- \"Add design tokens to my project\"\n- \"Set up CSS tokens\"\n- \"Create a tokens file\"\n- \"Add base CSS variables\"\n- Similar requests for foundational CSS custom properties\n\n## When NOT to Use This Skill\n\n- User already has an existing design token system (suggest modifications instead)\n- User specifically requests a framework-specific token system (e.g., Tailwind config, CSS-in-JS tokens)\n- User only needs a subset of tokens (offer to extract specific categories)\n\n## What This Skill Provides\n\nA complete `tokens.css` file with a comprehensive design token system:\n\n- **Typography**: Font families, weights, and a modular size scale (xs to 4xl)\n- **Spacing**: Consistent size scale from 4px to 96px, named by pixel value\n- **Colors**: Using `oklch()` color space for perceptually uniform colors with light/dark mode variants for surfaces, text, brand, interactive elements, and semantic states\n- **Borders**: Radius values derived from the size scale (sm to full)\n- **Z-index**: Named layers for stacking context (dropdown, modal, toast, etc.)\n- **Transitions**: Standard timing values (fast, base, slow)\n\nUsers can reference individual tokens using CSS custom property syntax: `var(--token-name)`\n\n## Token Content\n\nThe complete token definitions are located in `references/tokens.css` within this skill directory. This file contains all the CSS custom property declarations organized by category.\n\n## How to Use This Skill\n\n### 1. Detect CSS Directory\n\nSearch the project for common CSS directory names:\n\n- `css/`\n- `styles/`\n- `assets/css/`\n- `stylesheets/`\n- `src/css/`\n- `src/styles/`\n\nCheck directories at multiple levels (root, `src/`, `public/`, `assets/`).\n\n### 2. Confirm Location with User\n\n**If a CSS directory is found:**\n\nPresent the discovered location and ask for confirmation:\n\n```text\nI found a CSS directory at [path]. Should I add the design tokens to this directory in a file named `tokens.css`?\n\nIf you'd like a different location or filename, please specify both.\n```\n\n**If no CSS directory is found:**\n\nAsk the user directly:\n\n```text\nI couldn't find an existing CSS directory in your project. Please specify:\n1. The directory path where you'd like the tokens file (I can create it if needed)\n2. The filename (e.g., `tokens.css`, `design-tokens.css`)\n```\n\n### 3. Write the Tokens File\n\nOnce confirmed, write the complete tokens file to the specified location. Use the exact content from `references/tokens.css` in this skill directory.\n\n### 4. Inform User About Import\n\nAfter successfully writing the file, inform the user:\n\n✓ Design tokens written to [full-path]\n\nTo use these tokens in your project, import this file in your main CSS file or HTML:\n\n**In CSS:**\n\n```css\n@import url('path/to/tokens.css');\n```\n\n**In HTML:**\n\n```html\n<link rel=\"stylesheet\" href=\"path/to/tokens.css\" />\n```\n\nThe tokens are now available as CSS custom properties throughout your project (e.g., `var(--color-primary)`, `var(--size-16)`).\n\n## Customization\n\nThese tokens provide a solid foundation but are meant to be customized for your project:\n\n- Adjust color values to match your brand\n- Modify the spacing scale to fit your design system\n- Add project-specific tokens as needed\n- Extend categories with additional tokens (animations, shadows, etc.)\n\nThis is a **scaffolding skill** - it sets up the initial structure but doesn't handle ongoing modifications.\n\n## Important Notes\n\n- **Do NOT make assumptions** about directory structure or filename if the user hasn't specified\n- **Always confirm** the location before writing\n- **Create directories** if needed and confirmed by user\n- The tokens file includes both light and dark mode color schemes using `prefers-color-scheme`\n- The `oklch()` color space provides perceptually uniform colors for better accessibility and consistency\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let startX = 0\n  let startY = 0\n\n  const getPoint = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (evt) => {\n    if (toolkit.operation !== 'line' && toolkit.operation !== 'rect' && toolkit.operation !== 'circle') return\n\n    isDrawing = true\n    const { x, y } = getPoint(evt)\n    startX = x\n    startY = y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    }\n  })\n\n  svg.addEventListener('mousemove', (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = rectWidth / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    }\n  })\n\n  const endDrawing = (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = rectWidth / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      currentRect = null\n      currentCircle = null\n    }\n\n    isDrawing = false\n  }\n\n  svg.addEventListener('mouseup', endDrawing)\n  svg.addEventListener('mouseleave', () => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      svg.removeChild(currentLine)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle) {\n      svg.removeChild(currentRect)\n      currentRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (currentCircle) {\n        svg.removeChild(currentCircle)\n        currentCircle = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    }\n\n    isDrawing = false\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const getPoint = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true
    const { x, y } = getPoint(evt)
    startX = x
    startY = y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = rectWidth / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radiusX = rectWidth / 2
      const radiusY = rectHeight / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const endDrawing = (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = rectWidth / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      currentRect = null
      currentCircle = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radiusX = rectWidth / 2
      const radiusY = rectHeight / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      currentRect = null
      currentEllipse = null
    }

    isDrawing = false
  }

  svg.addEventListener('mouseup', endDrawing)
  svg.addEventListener('mouseleave', () => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      svg.removeChild(currentLine)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      svg.removeChild(currentRect)
      currentRect = null
    } else if (toolkit.operation === 'circle') {
      if (currentCircle) {
        svg.removeChild(currentCircle)
        currentCircle = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    } else if (toolkit.operation === 'ellipse') {
      if (currentEllipse) {
        svg.removeChild(currentEllipse)
        currentEllipse = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    }

    isDrawing = false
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: css-tokens\ndescription: Provides foundational CSS design tokens (custom properties) for typography, spacing, colors, borders, z-index, and transitions. Use when setting up a base token system for a web project.\n---\n\n# CSS Design Tokens Skill\n\n## Purpose\n\nThis skill provides a comprehensive set of CSS design tokens (custom properties) to establish a consistent design foundation for web projects. Use this skill when the user requests a base token system or design tokens for their CSS.\n\n## When to Use This Skill\n\nUse this skill when the user asks for:\n\n- \"Add design tokens to my project\"\n- \"Set up CSS tokens\"\n- \"Create a tokens file\"\n- \"Add base CSS variables\"\n- Similar requests for foundational CSS custom properties\n\n## When NOT to Use This Skill\n\n- User already has an existing design token system (suggest modifications instead)\n- User specifically requests a framework-specific token system (e.g., Tailwind config, CSS-in-JS tokens)\n- User only needs a subset of tokens (offer to extract specific categories)\n\n## What This Skill Provides\n\nA complete `tokens.css` file with a comprehensive design token system:\n\n- **Typography**: Font families, weights, and a modular size scale (xs to 4xl)\n- **Spacing**: Consistent size scale from 4px to 96px, named by pixel value\n- **Colors**: Using `oklch()` color space for perceptually uniform colors with light/dark mode variants for surfaces, text, brand, interactive elements, and semantic states\n- **Borders**: Radius values derived from the size scale (sm to full)\n- **Z-index**: Named layers for stacking context (dropdown, modal, toast, etc.)\n- **Transitions**: Standard timing values (fast, base, slow)\n\nUsers can reference individual tokens using CSS custom property syntax: `var(--token-name)`\n\n## Token Content\n\nThe complete token definitions are located in `references/tokens.css` within this skill directory. This file contains all the CSS custom property declarations organized by category.\n\n## How to Use This Skill\n\n### 1. Detect CSS Directory\n\nSearch the project for common CSS directory names:\n\n- `css/`\n- `styles/`\n- `assets/css/`\n- `stylesheets/`\n- `src/css/`\n- `src/styles/`\n\nCheck directories at multiple levels (root, `src/`, `public/`, `assets/`).\n\n### 2. Confirm Location with User\n\n**If a CSS directory is found:**\n\nPresent the discovered location and ask for confirmation:\n\n```text\nI found a CSS directory at [path]. Should I add the design tokens to this directory in a file named `tokens.css`?\n\nIf you'd like a different location or filename, please specify both.\n```\n\n**If no CSS directory is found:**\n\nAsk the user directly:\n\n```text\nI couldn't find an existing CSS directory in your project. Please specify:\n1. The directory path where you'd like the tokens file (I can create it if needed)\n2. The filename (e.g., `tokens.css`, `design-tokens.css`)\n```\n\n### 3. Write the Tokens File\n\nOnce confirmed, write the complete tokens file to the specified location. Use the exact content from `references/tokens.css` in this skill directory.\n\n### 4. Inform User About Import\n\nAfter successfully writing the file, inform the user:\n\n✓ Design tokens written to [full-path]\n\nTo use these tokens in your project, import this file in your main CSS file or HTML:\n\n**In CSS:**\n\n```css\n@import url('path/to/tokens.css');\n```\n\n**In HTML:**\n\n```html\n<link rel=\"stylesheet\" href=\"path/to/tokens.css\" />\n```\n\nThe tokens are now available as CSS custom properties throughout your project (e.g., `var(--color-primary)`, `var(--size-16)`).\n\n## Customization\n\nThese tokens provide a solid foundation but are meant to be customized for your project:\n\n- Adjust color values to match your brand\n- Modify the spacing scale to fit your design system\n- Add project-specific tokens as needed\n- Extend categories with additional tokens (animations, shadows, etc.)\n\nThis is a **scaffolding skill** - it sets up the initial structure but doesn't handle ongoing modifications.\n\n## Important Notes\n\n- **Do NOT make assumptions** about directory structure or filename if the user hasn't specified\n- **Always confirm** the location before writing\n- **Create directories** if needed and confirmed by user\n- The tokens file includes both light and dark mode color schemes using `prefers-color-scheme`\n- The `oklch()` color space provides perceptually uniform colors for better accessibility and consistency\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getPoint = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n    const { x, y } = getPoint(evt)\n    startX = x\n    startY = y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = rectWidth / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radiusX = rectWidth / 2\n      const radiusY = rectHeight / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const endDrawing = (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = rectWidth / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      currentRect = null\n      currentCircle = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radiusX = rectWidth / 2\n      const radiusY = rectHeight / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      currentRect = null\n      currentEllipse = null\n    }\n\n    isDrawing = false\n  }\n\n  svg.addEventListener('mouseup', endDrawing)\n  svg.addEventListener('mouseleave', () => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      svg.removeChild(currentLine)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      svg.removeChild(currentRect)\n      currentRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (currentCircle) {\n        svg.removeChild(currentCircle)\n        currentCircle = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    } else if (toolkit.operation === 'ellipse') {\n      if (currentEllipse) {\n        svg.removeChild(currentEllipse)\n        currentEllipse = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    }\n\n    isDrawing = false\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const getPoint = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true
    const { x, y } = getPoint(evt)
    startX = x
    startY = y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = rectWidth / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radiusX = rectWidth / 2
      const radiusY = rectHeight / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const endDrawing = (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = rectWidth / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      currentRect = null
      currentCircle = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radiusX = rectWidth / 2
      const radiusY = rectHeight / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      currentRect = null
      currentEllipse = null
    }

    isDrawing = false
  }

  svg.addEventListener('mouseup', endDrawing)
  svg.addEventListener('mouseleave', () => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      svg.removeChild(currentLine)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      svg.removeChild(currentRect)
      currentRect = null
    } else if (toolkit.operation === 'circle') {
      if (currentCircle) {
        svg.removeChild(currentCircle)
        currentCircle = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    } else if (toolkit.operation === 'ellipse') {
      if (currentEllipse) {
        svg.removeChild(currentEllipse)
        currentEllipse = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    }

    isDrawing = false
  })

  svg.addEventListener('click', (evt) => {
    if (toolkit.operation === 'delete') {
      const target = evt.target
      if (target instanceof SVGElement && target !== svg) {
        svg.removeChild(target)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: css-tokens\ndescription: Provides foundational CSS design tokens (custom properties) for typography, spacing, colors, borders, z-index, and transitions. Use when setting up a base token system for a web project.\n---\n\n# CSS Design Tokens Skill\n\n## Purpose\n\nThis skill provides a comprehensive set of CSS design tokens (custom properties) to establish a consistent design foundation for web projects. Use this skill when the user requests a base token system or design tokens for their CSS.\n\n## When to Use This Skill\n\nUse this skill when the user asks for:\n\n- \"Add design tokens to my project\"\n- \"Set up CSS tokens\"\n- \"Create a tokens file\"\n- \"Add base CSS variables\"\n- Similar requests for foundational CSS custom properties\n\n## When NOT to Use This Skill\n\n- User already has an existing design token system (suggest modifications instead)\n- User specifically requests a framework-specific token system (e.g., Tailwind config, CSS-in-JS tokens)\n- User only needs a subset of tokens (offer to extract specific categories)\n\n## What This Skill Provides\n\nA complete `tokens.css` file with a comprehensive design token system:\n\n- **Typography**: Font families, weights, and a modular size scale (xs to 4xl)\n- **Spacing**: Consistent size scale from 4px to 96px, named by pixel value\n- **Colors**: Using `oklch()` color space for perceptually uniform colors with light/dark mode variants for surfaces, text, brand, interactive elements, and semantic states\n- **Borders**: Radius values derived from the size scale (sm to full)\n- **Z-index**: Named layers for stacking context (dropdown, modal, toast, etc.)\n- **Transitions**: Standard timing values (fast, base, slow)\n\nUsers can reference individual tokens using CSS custom property syntax: `var(--token-name)`\n\n## Token Content\n\nThe complete token definitions are located in `references/tokens.css` within this skill directory. This file contains all the CSS custom property declarations organized by category.\n\n## How to Use This Skill\n\n### 1. Detect CSS Directory\n\nSearch the project for common CSS directory names:\n\n- `css/`\n- `styles/`\n- `assets/css/`\n- `stylesheets/`\n- `src/css/`\n- `src/styles/`\n\nCheck directories at multiple levels (root, `src/`, `public/`, `assets/`).\n\n### 2. Confirm Location with User\n\n**If a CSS directory is found:**\n\nPresent the discovered location and ask for confirmation:\n\n```text\nI found a CSS directory at [path]. Should I add the design tokens to this directory in a file named `tokens.css`?\n\nIf you'd like a different location or filename, please specify both.\n```\n\n**If no CSS directory is found:**\n\nAsk the user directly:\n\n```text\nI couldn't find an existing CSS directory in your project. Please specify:\n1. The directory path where you'd like the tokens file (I can create it if needed)\n2. The filename (e.g., `tokens.css`, `design-tokens.css`)\n```\n\n### 3. Write the Tokens File\n\nOnce confirmed, write the complete tokens file to the specified location. Use the exact content from `references/tokens.css` in this skill directory.\n\n### 4. Inform User About Import\n\nAfter successfully writing the file, inform the user:\n\n✓ Design tokens written to [full-path]\n\nTo use these tokens in your project, import this file in your main CSS file or HTML:\n\n**In CSS:**\n\n```css\n@import url('path/to/tokens.css');\n```\n\n**In HTML:**\n\n```html\n<link rel=\"stylesheet\" href=\"path/to/tokens.css\" />\n```\n\nThe tokens are now available as CSS custom properties throughout your project (e.g., `var(--color-primary)`, `var(--size-16)`).\n\n## Customization\n\nThese tokens provide a solid foundation but are meant to be customized for your project:\n\n- Adjust color values to match your brand\n- Modify the spacing scale to fit your design system\n- Add project-specific tokens as needed\n- Extend categories with additional tokens (animations, shadows, etc.)\n\nThis is a **scaffolding skill** - it sets up the initial structure but doesn't handle ongoing modifications.\n\n## Important Notes\n\n- **Do NOT make assumptions** about directory structure or filename if the user hasn't specified\n- **Always confirm** the location before writing\n- **Create directories** if needed and confirmed by user\n- The tokens file includes both light and dark mode color schemes using `prefers-color-scheme`\n- The `oklch()` color space provides perceptually uniform colors for better accessibility and consistency\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getPoint = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n    const { x, y } = getPoint(evt)\n    startX = x\n    startY = y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = rectWidth / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radiusX = rectWidth / 2\n      const radiusY = rectHeight / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const endDrawing = (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = rectWidth / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      currentRect = null\n      currentCircle = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radiusX = rectWidth / 2\n      const radiusY = rectHeight / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      currentRect = null\n      currentEllipse = null\n    }\n\n    isDrawing = false\n  }\n\n  svg.addEventListener('mouseup', endDrawing)\n  svg.addEventListener('mouseleave', () => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      svg.removeChild(currentLine)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      svg.removeChild(currentRect)\n      currentRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (currentCircle) {\n        svg.removeChild(currentCircle)\n        currentCircle = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    } else if (toolkit.operation === 'ellipse') {\n      if (currentEllipse) {\n        svg.removeChild(currentEllipse)\n        currentEllipse = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    }\n\n    isDrawing = false\n  })\n\n  svg.addEventListener('click', (evt) => {\n    if (toolkit.operation === 'delete') {\n      const target = evt.target\n      if (target instanceof SVGElement && target !== svg) {\n        svg.removeChild(target)\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const getPoint = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true
    const { x, y } = getPoint(evt)
    startX = x
    startY = y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = rectWidth / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radiusX = rectWidth / 2
      const radiusY = rectHeight / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const endDrawing = (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = rectWidth / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      currentRect = null
      currentCircle = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radiusX = rectWidth / 2
      const radiusY = rectHeight / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      currentRect = null
      currentEllipse = null
    }

    isDrawing = false
  }

  svg.addEventListener('mouseup', endDrawing)
  svg.addEventListener('mouseleave', () => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      svg.removeChild(currentLine)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      svg.removeChild(currentRect)
      currentRect = null
    } else if (toolkit.operation === 'circle') {
      if (currentCircle) {
        svg.removeChild(currentCircle)
        currentCircle = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    } else if (toolkit.operation === 'ellipse') {
      if (currentEllipse) {
        svg.removeChild(currentEllipse)
        currentEllipse = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    }

    isDrawing = false
  })

  svg.addEventListener('click', (evt) => {
    if (toolkit.operation === 'delete') {
      const target = evt.target
      if (target instanceof SVGElement && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = evt.target
      if (target instanceof SVGElement && target !== svg) {
        if (target.tagName === 'line' || target.tagName === 'polyline' || target.tagName === 'path') {
          target.setAttribute('stroke', toolkit.color)
        } else {
          target.setAttribute('fill', toolkit.color)
        }
      }
    }
  })
})
```
# task-7 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: css-tokens\ndescription: Provides foundational CSS design tokens (custom properties) for typography, spacing, colors, borders, z-index, and transitions. Use when setting up a base token system for a web project.\n---\n\n# CSS Design Tokens Skill\n\n## Purpose\n\nThis skill provides a comprehensive set of CSS design tokens (custom properties) to establish a consistent design foundation for web projects. Use this skill when the user requests a base token system or design tokens for their CSS.\n\n## When to Use This Skill\n\nUse this skill when the user asks for:\n\n- \"Add design tokens to my project\"\n- \"Set up CSS tokens\"\n- \"Create a tokens file\"\n- \"Add base CSS variables\"\n- Similar requests for foundational CSS custom properties\n\n## When NOT to Use This Skill\n\n- User already has an existing design token system (suggest modifications instead)\n- User specifically requests a framework-specific token system (e.g., Tailwind config, CSS-in-JS tokens)\n- User only needs a subset of tokens (offer to extract specific categories)\n\n## What This Skill Provides\n\nA complete `tokens.css` file with a comprehensive design token system:\n\n- **Typography**: Font families, weights, and a modular size scale (xs to 4xl)\n- **Spacing**: Consistent size scale from 4px to 96px, named by pixel value\n- **Colors**: Using `oklch()` color space for perceptually uniform colors with light/dark mode variants for surfaces, text, brand, interactive elements, and semantic states\n- **Borders**: Radius values derived from the size scale (sm to full)\n- **Z-index**: Named layers for stacking context (dropdown, modal, toast, etc.)\n- **Transitions**: Standard timing values (fast, base, slow)\n\nUsers can reference individual tokens using CSS custom property syntax: `var(--token-name)`\n\n## Token Content\n\nThe complete token definitions are located in `references/tokens.css` within this skill directory. This file contains all the CSS custom property declarations organized by category.\n\n## How to Use This Skill\n\n### 1. Detect CSS Directory\n\nSearch the project for common CSS directory names:\n\n- `css/`\n- `styles/`\n- `assets/css/`\n- `stylesheets/`\n- `src/css/`\n- `src/styles/`\n\nCheck directories at multiple levels (root, `src/`, `public/`, `assets/`).\n\n### 2. Confirm Location with User\n\n**If a CSS directory is found:**\n\nPresent the discovered location and ask for confirmation:\n\n```text\nI found a CSS directory at [path]. Should I add the design tokens to this directory in a file named `tokens.css`?\n\nIf you'd like a different location or filename, please specify both.\n```\n\n**If no CSS directory is found:**\n\nAsk the user directly:\n\n```text\nI couldn't find an existing CSS directory in your project. Please specify:\n1. The directory path where you'd like the tokens file (I can create it if needed)\n2. The filename (e.g., `tokens.css`, `design-tokens.css`)\n```\n\n### 3. Write the Tokens File\n\nOnce confirmed, write the complete tokens file to the specified location. Use the exact content from `references/tokens.css` in this skill directory.\n\n### 4. Inform User About Import\n\nAfter successfully writing the file, inform the user:\n\n✓ Design tokens written to [full-path]\n\nTo use these tokens in your project, import this file in your main CSS file or HTML:\n\n**In CSS:**\n\n```css\n@import url('path/to/tokens.css');\n```\n\n**In HTML:**\n\n```html\n<link rel=\"stylesheet\" href=\"path/to/tokens.css\" />\n```\n\nThe tokens are now available as CSS custom properties throughout your project (e.g., `var(--color-primary)`, `var(--size-16)`).\n\n## Customization\n\nThese tokens provide a solid foundation but are meant to be customized for your project:\n\n- Adjust color values to match your brand\n- Modify the spacing scale to fit your design system\n- Add project-specific tokens as needed\n- Extend categories with additional tokens (animations, shadows, etc.)\n\nThis is a **scaffolding skill** - it sets up the initial structure but doesn't handle ongoing modifications.\n\n## Important Notes\n\n- **Do NOT make assumptions** about directory structure or filename if the user hasn't specified\n- **Always confirm** the location before writing\n- **Create directories** if needed and confirmed by user\n- The tokens file includes both light and dark mode color schemes using `prefers-color-scheme`\n- The `oklch()` color space provides perceptually uniform colors for better accessibility and consistency\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getPoint = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n    const { x, y } = getPoint(evt)\n    startX = x\n    startY = y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = rectWidth / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radiusX = rectWidth / 2\n      const radiusY = rectHeight / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const endDrawing = (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = rectWidth / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      currentRect = null\n      currentCircle = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radiusX = rectWidth / 2\n      const radiusY = rectHeight / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      currentRect = null\n      currentEllipse = null\n    }\n\n    isDrawing = false\n  }\n\n  svg.addEventListener('mouseup', endDrawing)\n  svg.addEventListener('mouseleave', () => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      svg.removeChild(currentLine)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      svg.removeChild(currentRect)\n      currentRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (currentCircle) {\n        svg.removeChild(currentCircle)\n        currentCircle = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    } else if (toolkit.operation === 'ellipse') {\n      if (currentEllipse) {\n        svg.removeChild(currentEllipse)\n        currentEllipse = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    }\n\n    isDrawing = false\n  })\n\n  svg.addEventListener('click', (evt) => {\n    if (toolkit.operation === 'delete') {\n      const target = evt.target\n      if (target instanceof SVGElement && target !== svg) {\n        svg.removeChild(target)\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = evt.target\n      if (target instanceof SVGElement && target !== svg) {\n        if (target.tagName === 'line' || target.tagName === 'polyline' || target.tagName === 'path') {\n          target.setAttribute('stroke', toolkit.color)\n        } else {\n          target.setAttribute('fill', toolkit.color)\n        }\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const getPoint = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  const copyShape = (target) => {
    const tag = target.tagName.toLowerCase()
    const NS = 'http://www.w3.org/2000/svg'
    const offset = 20

    const cloneCommonAttributes = (source, dest) => {
      Array.from(source.attributes).forEach((attr) => {
        if (attr.name === 'id') return
        dest.setAttribute(attr.name, attr.value)
      })
    }

    let clone = null

    if (tag === 'line') {
      clone = document.createElementNS(NS, 'line')
      cloneCommonAttributes(target, clone)
      const x1 = parseFloat(target.getAttribute('x1') || '0') + offset
      const y1 = parseFloat(target.getAttribute('y1') || '0') + offset
      const x2 = parseFloat(target.getAttribute('x2') || '0') + offset
      const y2 = parseFloat(target.getAttribute('y2') || '0') + offset
      clone.setAttribute('x1', x1)
      clone.setAttribute('y1', y1)
      clone.setAttribute('x2', x2)
      clone.setAttribute('y2', y2)
    } else if (tag === 'rect') {
      clone = document.createElementNS(NS, 'rect')
      cloneCommonAttributes(target, clone)
      const x = parseFloat(target.getAttribute('x') || '0') + offset
      const y = parseFloat(target.getAttribute('y') || '0') + offset
      clone.setAttribute('x', x)
      clone.setAttribute('y', y)
    } else if (tag === 'circle') {
      clone = document.createElementNS(NS, 'circle')
      cloneCommonAttributes(target, clone)
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
    } else if (tag === 'ellipse') {
      clone = document.createElementNS(NS, 'ellipse')
      cloneCommonAttributes(target, clone)
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
    } else if (tag === 'polyline') {
      clone = document.createElementNS(NS, 'polyline')
      cloneCommonAttributes(target, clone)
      const points = (target.getAttribute('points') || '')
        .trim()
        .split(/\s+/)
        .map((pair) => {
          const [px, py] = pair.split(',').map(parseFloat)
          if (isNaN(px) || isNaN(py)) return null
          return `${px + offset},${py + offset}`
        })
        .filter(Boolean)
        .join(' ')
      clone.setAttribute('points', points)
    } else if (tag === 'path') {
      clone = document.createElementNS(NS, 'path')
      cloneCommonAttributes(target, clone)
      const transform = target.getAttribute('transform') || ''
      const translate = `translate(${offset},${offset})`
      const newTransform = transform ? `${transform} ${translate}` : translate
      clone.setAttribute('transform', newTransform)
    }

    if (clone) {
      svg.appendChild(clone)
    }
  }

  svg.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true
    const { x, y } = getPoint(evt)
    startX = x
    startY = y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = rectWidth / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radiusX = rectWidth / 2
      const radiusY = rectHeight / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const endDrawing = (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      currentLine.setAttribute('x2', x)
      currentLine.setAttribute('y2', y)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = rectWidth / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      currentRect = null
      currentCircle = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const rectX = Math.min(startX, x)
      const rectY = Math.min(startY, y)
      const rectWidth = Math.abs(x - startX)
      const rectHeight = Math.abs(y - startY)

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radiusX = rectWidth / 2
      const radiusY = rectHeight / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      currentRect = null
      currentEllipse = null
    }

    isDrawing = false
  }

  svg.addEventListener('mouseup', endDrawing)
  svg.addEventListener('mouseleave', () => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      svg.removeChild(currentLine)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      svg.removeChild(currentRect)
      currentRect = null
    } else if (toolkit.operation === 'circle') {
      if (currentCircle) {
        svg.removeChild(currentCircle)
        currentCircle = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    } else if (toolkit.operation === 'ellipse') {
      if (currentEllipse) {
        svg.removeChild(currentEllipse)
        currentEllipse = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    }

    isDrawing = false
  })

  svg.addEventListener('click', (evt) => {
    const target = evt.target
    if (!(target instanceof SVGElement) || target === svg) return

    if (toolkit.operation === 'delete') {
      svg.removeChild(target)
    } else if (toolkit.operation === 'fill') {
      if (target.tagName === 'line' || target.tagName === 'polyline' || target.tagName === 'path') {
        target.setAttribute('stroke', toolkit.color)
      } else {
        target.setAttribute('fill', toolkit.color)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: css-tokens\ndescription: Provides foundational CSS design tokens (custom properties) for typography, spacing, colors, borders, z-index, and transitions. Use when setting up a base token system for a web project.\n---\n\n# CSS Design Tokens Skill\n\n## Purpose\n\nThis skill provides a comprehensive set of CSS design tokens (custom properties) to establish a consistent design foundation for web projects. Use this skill when the user requests a base token system or design tokens for their CSS.\n\n## When to Use This Skill\n\nUse this skill when the user asks for:\n\n- \"Add design tokens to my project\"\n- \"Set up CSS tokens\"\n- \"Create a tokens file\"\n- \"Add base CSS variables\"\n- Similar requests for foundational CSS custom properties\n\n## When NOT to Use This Skill\n\n- User already has an existing design token system (suggest modifications instead)\n- User specifically requests a framework-specific token system (e.g., Tailwind config, CSS-in-JS tokens)\n- User only needs a subset of tokens (offer to extract specific categories)\n\n## What This Skill Provides\n\nA complete `tokens.css` file with a comprehensive design token system:\n\n- **Typography**: Font families, weights, and a modular size scale (xs to 4xl)\n- **Spacing**: Consistent size scale from 4px to 96px, named by pixel value\n- **Colors**: Using `oklch()` color space for perceptually uniform colors with light/dark mode variants for surfaces, text, brand, interactive elements, and semantic states\n- **Borders**: Radius values derived from the size scale (sm to full)\n- **Z-index**: Named layers for stacking context (dropdown, modal, toast, etc.)\n- **Transitions**: Standard timing values (fast, base, slow)\n\nUsers can reference individual tokens using CSS custom property syntax: `var(--token-name)`\n\n## Token Content\n\nThe complete token definitions are located in `references/tokens.css` within this skill directory. This file contains all the CSS custom property declarations organized by category.\n\n## How to Use This Skill\n\n### 1. Detect CSS Directory\n\nSearch the project for common CSS directory names:\n\n- `css/`\n- `styles/`\n- `assets/css/`\n- `stylesheets/`\n- `src/css/`\n- `src/styles/`\n\nCheck directories at multiple levels (root, `src/`, `public/`, `assets/`).\n\n### 2. Confirm Location with User\n\n**If a CSS directory is found:**\n\nPresent the discovered location and ask for confirmation:\n\n```text\nI found a CSS directory at [path]. Should I add the design tokens to this directory in a file named `tokens.css`?\n\nIf you'd like a different location or filename, please specify both.\n```\n\n**If no CSS directory is found:**\n\nAsk the user directly:\n\n```text\nI couldn't find an existing CSS directory in your project. Please specify:\n1. The directory path where you'd like the tokens file (I can create it if needed)\n2. The filename (e.g., `tokens.css`, `design-tokens.css`)\n```\n\n### 3. Write the Tokens File\n\nOnce confirmed, write the complete tokens file to the specified location. Use the exact content from `references/tokens.css` in this skill directory.\n\n### 4. Inform User About Import\n\nAfter successfully writing the file, inform the user:\n\n✓ Design tokens written to [full-path]\n\nTo use these tokens in your project, import this file in your main CSS file or HTML:\n\n**In CSS:**\n\n```css\n@import url('path/to/tokens.css');\n```\n\n**In HTML:**\n\n```html\n<link rel=\"stylesheet\" href=\"path/to/tokens.css\" />\n```\n\nThe tokens are now available as CSS custom properties throughout your project (e.g., `var(--color-primary)`, `var(--size-16)`).\n\n## Customization\n\nThese tokens provide a solid foundation but are meant to be customized for your project:\n\n- Adjust color values to match your brand\n- Modify the spacing scale to fit your design system\n- Add project-specific tokens as needed\n- Extend categories with additional tokens (animations, shadows, etc.)\n\nThis is a **scaffolding skill** - it sets up the initial structure but doesn't handle ongoing modifications.\n\n## Important Notes\n\n- **Do NOT make assumptions** about directory structure or filename if the user hasn't specified\n- **Always confirm** the location before writing\n- **Create directories** if needed and confirmed by user\n- The tokens file includes both light and dark mode color schemes using `prefers-color-scheme`\n- The `oklch()` color space provides perceptually uniform colors for better accessibility and consistency\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getPoint = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  const copyShape = (target) => {\n    const tag = target.tagName.toLowerCase()\n    const NS = 'http://www.w3.org/2000/svg'\n    const offset = 20\n\n    const cloneCommonAttributes = (source, dest) => {\n      Array.from(source.attributes).forEach((attr) => {\n        if (attr.name === 'id') return\n        dest.setAttribute(attr.name, attr.value)\n      })\n    }\n\n    let clone = null\n\n    if (tag === 'line') {\n      clone = document.createElementNS(NS, 'line')\n      cloneCommonAttributes(target, clone)\n      const x1 = parseFloat(target.getAttribute('x1') || '0') + offset\n      const y1 = parseFloat(target.getAttribute('y1') || '0') + offset\n      const x2 = parseFloat(target.getAttribute('x2') || '0') + offset\n      const y2 = parseFloat(target.getAttribute('y2') || '0') + offset\n      clone.setAttribute('x1', x1)\n      clone.setAttribute('y1', y1)\n      clone.setAttribute('x2', x2)\n      clone.setAttribute('y2', y2)\n    } else if (tag === 'rect') {\n      clone = document.createElementNS(NS, 'rect')\n      cloneCommonAttributes(target, clone)\n      const x = parseFloat(target.getAttribute('x') || '0') + offset\n      const y = parseFloat(target.getAttribute('y') || '0') + offset\n      clone.setAttribute('x', x)\n      clone.setAttribute('y', y)\n    } else if (tag === 'circle') {\n      clone = document.createElementNS(NS, 'circle')\n      cloneCommonAttributes(target, clone)\n      const cx = parseFloat(target.getAttribute('cx') || '0') + offset\n      const cy = parseFloat(target.getAttribute('cy') || '0') + offset\n      clone.setAttribute('cx', cx)\n      clone.setAttribute('cy', cy)\n    } else if (tag === 'ellipse') {\n      clone = document.createElementNS(NS, 'ellipse')\n      cloneCommonAttributes(target, clone)\n      const cx = parseFloat(target.getAttribute('cx') || '0') + offset\n      const cy = parseFloat(target.getAttribute('cy') || '0') + offset\n      clone.setAttribute('cx', cx)\n      clone.setAttribute('cy', cy)\n    } else if (tag === 'polyline') {\n      clone = document.createElementNS(NS, 'polyline')\n      cloneCommonAttributes(target, clone)\n      const points = (target.getAttribute('points') || '')\n        .trim()\n        .split(/\\s+/)\n        .map((pair) => {\n          const [px, py] = pair.split(',').map(parseFloat)\n          if (isNaN(px) || isNaN(py)) return null\n          return `${px + offset},${py + offset}`\n        })\n        .filter(Boolean)\n        .join(' ')\n      clone.setAttribute('points', points)\n    } else if (tag === 'path') {\n      clone = document.createElementNS(NS, 'path')\n      cloneCommonAttributes(target, clone)\n      const transform = target.getAttribute('transform') || ''\n      const translate = `translate(${offset},${offset})`\n      const newTransform = transform ? `${transform} ${translate}` : translate\n      clone.setAttribute('transform', newTransform)\n    }\n\n    if (clone) {\n      svg.appendChild(clone)\n    }\n  }\n\n  svg.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n    const { x, y } = getPoint(evt)\n    startX = x\n    startY = y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = rectWidth / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radiusX = rectWidth / 2\n      const radiusY = rectHeight / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const endDrawing = (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      currentLine.setAttribute('x2', x)\n      currentLine.setAttribute('y2', y)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = rectWidth / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      currentRect = null\n      currentCircle = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      const rectX = Math.min(startX, x)\n      const rectY = Math.min(startY, y)\n      const rectWidth = Math.abs(x - startX)\n      const rectHeight = Math.abs(y - startY)\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radiusX = rectWidth / 2\n      const radiusY = rectHeight / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      currentRect = null\n      currentEllipse = null\n    }\n\n    isDrawing = false\n  }\n\n  svg.addEventListener('mouseup', endDrawing)\n  svg.addEventListener('mouseleave', () => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      svg.removeChild(currentLine)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      svg.removeChild(currentRect)\n      currentRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (currentCircle) {\n        svg.removeChild(currentCircle)\n        currentCircle = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    } else if (toolkit.operation === 'ellipse') {\n      if (currentEllipse) {\n        svg.removeChild(currentEllipse)\n        currentEllipse = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    }\n\n    isDrawing = false\n  })\n\n  svg.addEventListener('click', (evt) => {\n    const target = evt.target\n    if (!(target instanceof SVGElement) || target === svg) return\n\n    if (toolkit.operation === 'delete') {\n      svg.removeChild(target)\n    } else if (toolkit.operation === 'fill') {\n      if (target.tagName === 'line' || target.tagName === 'polyline' || target.tagName === 'path') {\n        target.setAttribute('stroke', toolkit.color)\n      } else {\n        target.setAttribute('fill', toolkit.color)\n      }\n    } else if (toolkit.operation === 'copy') {\n      copyShape(target)\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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

  const getPoint = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  const copyShape = (target) => {
    const tag = target.tagName.toLowerCase()
    const NS = 'http://www.w3.org/2000/svg'
    const offset = 20

    const cloneCommonAttributes = (source, dest) => {
      Array.from(source.attributes).forEach((attr) => {
        if (attr.name === 'id') return
        dest.setAttribute(attr.name, attr.value)
      })
    }

    let clone = null

    if (tag === 'line') {
      clone = document.createElementNS(NS, 'line')
      cloneCommonAttributes(target, clone)
      const x1 = parseFloat(target.getAttribute('x1') || '0') + offset
      const y1 = parseFloat(target.getAttribute('y1') || '0') + offset
      const x2 = parseFloat(target.getAttribute('x2') || '0') + offset
      const y2 = parseFloat(target.getAttribute('y2') || '0') + offset
      clone.setAttribute('x1', x1)
      clone.setAttribute('y1', y1)
      clone.setAttribute('x2', x2)
      clone.setAttribute('y2', y2)
    } else if (tag === 'rect') {
      clone = document.createElementNS(NS, 'rect')
      cloneCommonAttributes(target, clone)
      const x = parseFloat(target.getAttribute('x') || '0') + offset
      const y = parseFloat(target.getAttribute('y') || '0') + offset
      clone.setAttribute('x', x)
      clone.setAttribute('y', y)
    } else if (tag === 'circle') {
      clone = document.createElementNS(NS, 'circle')
      cloneCommonAttributes(target, clone)
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
    } else if (tag === 'ellipse') {
      clone = document.createElementNS(NS, 'ellipse')
      cloneCommonAttributes(target, clone)
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
    } else if (tag === 'polyline') {
      clone = document.createElementNS(NS, 'polyline')
      cloneCommonAttributes(target, clone)
      const points = (target.getAttribute('points') || '')
        .trim()
        .split(/\s+/)
        .map((pair) => {
          const [px, py] = pair.split(',').map(parseFloat)
          if (isNaN(px) || isNaN(py)) return null
          return `${px + offset},${py + offset}`
        })
        .filter(Boolean)
        .join(' ')
      clone.setAttribute('points', points)
    } else if (tag === 'path') {
      clone = document.createElementNS(NS, 'path')
      cloneCommonAttributes(target, clone)
      const transform = target.getAttribute('transform') || ''
      const translate = `translate(${offset},${offset})`
      const newTransform = transform ? `${transform} ${translate}` : translate
      clone.setAttribute('transform', newTransform)
    }

    if (clone) {
      svg.appendChild(clone)
    }
  }

  svg.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true
    const { x, y } = getPoint(evt)
    startX = x
    startY = y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      const dx = x - startX
      const dy = y - startY
      const length = Math.sqrt(dx * dx + dy * dy)
      if (length < toolkit.lineWidth) {
        const scale = toolkit.lineWidth / (length || 1)
        const adjustedX = startX + dx * scale
        const adjustedY = startY + dy * scale
        currentLine.setAttribute('x2', adjustedX)
        currentLine.setAttribute('y2', adjustedY)
      } else {
        currentLine.setAttribute('x2', x)
        currentLine.setAttribute('y2', y)
      }
    } else if (toolkit.operation === 'rect' && currentRect) {
      let rectX = Math.min(startX, x)
      let rectY = Math.min(startY, y)
      let rectWidth = Math.abs(x - startX)
      let rectHeight = Math.abs(y - startY)

      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth
      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth

      if (x < startX) rectX = startX - rectWidth
      else rectX = startX

      if (y < startY) rectY = startY - rectHeight
      else rectY = startY

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      let rectX = Math.min(startX, x)
      let rectY = Math.min(startY, y)
      let rectWidth = Math.abs(x - startX)
      let rectHeight = Math.abs(y - startY)

      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth
      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth

      if (x < startX) rectX = startX - rectWidth
      else rectX = startX

      if (y < startY) rectY = startY - rectHeight
      else rectY = startY

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = Math.max(rectWidth, toolkit.lineWidth) / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      let rectX = Math.min(startX, x)
      let rectY = Math.min(startY, y)
      let rectWidth = Math.abs(x - startX)
      let rectHeight = Math.abs(y - startY)

      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth
      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth

      if (x < startX) rectX = startX - rectWidth
      else rectX = startX

      if (y < startY) rectY = startY - rectHeight
      else rectY = startY

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radiusX = rectWidth / 2
      const radiusY = rectHeight / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const endDrawing = (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      const dx = x - startX
      const dy = y - startY
      const length = Math.sqrt(dx * dx + dy * dy)
      if (length < toolkit.lineWidth) {
        const scale = toolkit.lineWidth / (length || 1)
        const adjustedX = startX + dx * scale
        const adjustedY = startY + dy * scale
        currentLine.setAttribute('x2', adjustedX)
        currentLine.setAttribute('y2', adjustedY)
      } else {
        currentLine.setAttribute('x2', x)
        currentLine.setAttribute('y2', y)
      }
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect) {
      let rectX = Math.min(startX, x)
      let rectY = Math.min(startY, y)
      let rectWidth = Math.abs(x - startX)
      let rectHeight = Math.abs(y - startY)

      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth
      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth

      if (x < startX) rectX = startX - rectWidth
      else rectX = startX

      if (y < startY) rectY = startY - rectHeight
      else rectY = startY

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)
      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      let rectX = Math.min(startX, x)
      let rectY = Math.min(startY, y)
      let rectWidth = Math.abs(x - startX)
      let rectHeight = Math.abs(y - startY)

      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth
      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth

      if (x < startX) rectX = startX - rectWidth
      else rectX = startX

      if (y < startY) rectY = startY - rectHeight
      else rectY = startY

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radius = Math.max(rectWidth, toolkit.lineWidth) / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      currentRect = null
      currentCircle = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      let rectX = Math.min(startX, x)
      let rectY = Math.min(startY, y)
      let rectWidth = Math.abs(x - startX)
      let rectHeight = Math.abs(y - startY)

      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth
      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth

      if (x < startX) rectX = startX - rectWidth
      else rectX = startX

      if (y < startY) rectY = startY - rectHeight
      else rectY = startY

      currentRect.setAttribute('x', rectX)
      currentRect.setAttribute('y', rectY)
      currentRect.setAttribute('width', rectWidth)
      currentRect.setAttribute('height', rectHeight)

      const centerX = rectX + rectWidth / 2
      const centerY = rectY + rectHeight / 2
      const radiusX = rectWidth / 2
      const radiusY = rectHeight / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      currentRect = null
      currentEllipse = null
    }

    isDrawing = false
  }

  svg.addEventListener('mouseup', endDrawing)
  svg.addEventListener('mouseleave', () => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      svg.removeChild(currentLine)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      svg.removeChild(currentRect)
      currentRect = null
    } else if (toolkit.operation === 'circle') {
      if (currentCircle) {
        svg.removeChild(currentCircle)
        currentCircle = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    } else if (toolkit.operation === 'ellipse') {
      if (currentEllipse) {
        svg.removeChild(currentEllipse)
        currentEllipse = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    }

    isDrawing = false
  })

  svg.addEventListener('click', (evt) => {
    const target = evt.target
    if (!(target instanceof SVGElement) || target === svg) return

    if (toolkit.operation === 'delete') {
      svg.removeChild(target)
    } else if (toolkit.operation === 'fill') {
      if (target.tagName === 'line' || target.tagName === 'polyline' || target.tagName === 'path') {
        target.setAttribute('stroke', toolkit.color)
      } else {
        target.setAttribute('fill', toolkit.color)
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: css-tokens\ndescription: Provides foundational CSS design tokens (custom properties) for typography, spacing, colors, borders, z-index, and transitions. Use when setting up a base token system for a web project.\n---\n\n# CSS Design Tokens Skill\n\n## Purpose\n\nThis skill provides a comprehensive set of CSS design tokens (custom properties) to establish a consistent design foundation for web projects. Use this skill when the user requests a base token system or design tokens for their CSS.\n\n## When to Use This Skill\n\nUse this skill when the user asks for:\n\n- \"Add design tokens to my project\"\n- \"Set up CSS tokens\"\n- \"Create a tokens file\"\n- \"Add base CSS variables\"\n- Similar requests for foundational CSS custom properties\n\n## When NOT to Use This Skill\n\n- User already has an existing design token system (suggest modifications instead)\n- User specifically requests a framework-specific token system (e.g., Tailwind config, CSS-in-JS tokens)\n- User only needs a subset of tokens (offer to extract specific categories)\n\n## What This Skill Provides\n\nA complete `tokens.css` file with a comprehensive design token system:\n\n- **Typography**: Font families, weights, and a modular size scale (xs to 4xl)\n- **Spacing**: Consistent size scale from 4px to 96px, named by pixel value\n- **Colors**: Using `oklch()` color space for perceptually uniform colors with light/dark mode variants for surfaces, text, brand, interactive elements, and semantic states\n- **Borders**: Radius values derived from the size scale (sm to full)\n- **Z-index**: Named layers for stacking context (dropdown, modal, toast, etc.)\n- **Transitions**: Standard timing values (fast, base, slow)\n\nUsers can reference individual tokens using CSS custom property syntax: `var(--token-name)`\n\n## Token Content\n\nThe complete token definitions are located in `references/tokens.css` within this skill directory. This file contains all the CSS custom property declarations organized by category.\n\n## How to Use This Skill\n\n### 1. Detect CSS Directory\n\nSearch the project for common CSS directory names:\n\n- `css/`\n- `styles/`\n- `assets/css/`\n- `stylesheets/`\n- `src/css/`\n- `src/styles/`\n\nCheck directories at multiple levels (root, `src/`, `public/`, `assets/`).\n\n### 2. Confirm Location with User\n\n**If a CSS directory is found:**\n\nPresent the discovered location and ask for confirmation:\n\n```text\nI found a CSS directory at [path]. Should I add the design tokens to this directory in a file named `tokens.css`?\n\nIf you'd like a different location or filename, please specify both.\n```\n\n**If no CSS directory is found:**\n\nAsk the user directly:\n\n```text\nI couldn't find an existing CSS directory in your project. Please specify:\n1. The directory path where you'd like the tokens file (I can create it if needed)\n2. The filename (e.g., `tokens.css`, `design-tokens.css`)\n```\n\n### 3. Write the Tokens File\n\nOnce confirmed, write the complete tokens file to the specified location. Use the exact content from `references/tokens.css` in this skill directory.\n\n### 4. Inform User About Import\n\nAfter successfully writing the file, inform the user:\n\n✓ Design tokens written to [full-path]\n\nTo use these tokens in your project, import this file in your main CSS file or HTML:\n\n**In CSS:**\n\n```css\n@import url('path/to/tokens.css');\n```\n\n**In HTML:**\n\n```html\n<link rel=\"stylesheet\" href=\"path/to/tokens.css\" />\n```\n\nThe tokens are now available as CSS custom properties throughout your project (e.g., `var(--color-primary)`, `var(--size-16)`).\n\n## Customization\n\nThese tokens provide a solid foundation but are meant to be customized for your project:\n\n- Adjust color values to match your brand\n- Modify the spacing scale to fit your design system\n- Add project-specific tokens as needed\n- Extend categories with additional tokens (animations, shadows, etc.)\n\nThis is a **scaffolding skill** - it sets up the initial structure but doesn't handle ongoing modifications.\n\n## Important Notes\n\n- **Do NOT make assumptions** about directory structure or filename if the user hasn't specified\n- **Always confirm** the location before writing\n- **Create directories** if needed and confirmed by user\n- The tokens file includes both light and dark mode color schemes using `prefers-color-scheme`\n- The `oklch()` color space provides perceptually uniform colors for better accessibility and consistency\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n  let isDrawing = false\n  let currentLine = null\n  let currentRect = null\n  let currentCircle = null\n  let currentEllipse = null\n  let startX = 0\n  let startY = 0\n\n  const getPoint = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  const copyShape = (target) => {\n    const tag = target.tagName.toLowerCase()\n    const NS = 'http://www.w3.org/2000/svg'\n    const offset = 20\n\n    const cloneCommonAttributes = (source, dest) => {\n      Array.from(source.attributes).forEach((attr) => {\n        if (attr.name === 'id') return\n        dest.setAttribute(attr.name, attr.value)\n      })\n    }\n\n    let clone = null\n\n    if (tag === 'line') {\n      clone = document.createElementNS(NS, 'line')\n      cloneCommonAttributes(target, clone)\n      const x1 = parseFloat(target.getAttribute('x1') || '0') + offset\n      const y1 = parseFloat(target.getAttribute('y1') || '0') + offset\n      const x2 = parseFloat(target.getAttribute('x2') || '0') + offset\n      const y2 = parseFloat(target.getAttribute('y2') || '0') + offset\n      clone.setAttribute('x1', x1)\n      clone.setAttribute('y1', y1)\n      clone.setAttribute('x2', x2)\n      clone.setAttribute('y2', y2)\n    } else if (tag === 'rect') {\n      clone = document.createElementNS(NS, 'rect')\n      cloneCommonAttributes(target, clone)\n      const x = parseFloat(target.getAttribute('x') || '0') + offset\n      const y = parseFloat(target.getAttribute('y') || '0') + offset\n      clone.setAttribute('x', x)\n      clone.setAttribute('y', y)\n    } else if (tag === 'circle') {\n      clone = document.createElementNS(NS, 'circle')\n      cloneCommonAttributes(target, clone)\n      const cx = parseFloat(target.getAttribute('cx') || '0') + offset\n      const cy = parseFloat(target.getAttribute('cy') || '0') + offset\n      clone.setAttribute('cx', cx)\n      clone.setAttribute('cy', cy)\n    } else if (tag === 'ellipse') {\n      clone = document.createElementNS(NS, 'ellipse')\n      cloneCommonAttributes(target, clone)\n      const cx = parseFloat(target.getAttribute('cx') || '0') + offset\n      const cy = parseFloat(target.getAttribute('cy') || '0') + offset\n      clone.setAttribute('cx', cx)\n      clone.setAttribute('cy', cy)\n    } else if (tag === 'polyline') {\n      clone = document.createElementNS(NS, 'polyline')\n      cloneCommonAttributes(target, clone)\n      const points = (target.getAttribute('points') || '')\n        .trim()\n        .split(/\\s+/)\n        .map((pair) => {\n          const [px, py] = pair.split(',').map(parseFloat)\n          if (isNaN(px) || isNaN(py)) return null\n          return `${px + offset},${py + offset}`\n        })\n        .filter(Boolean)\n        .join(' ')\n      clone.setAttribute('points', points)\n    } else if (tag === 'path') {\n      clone = document.createElementNS(NS, 'path')\n      cloneCommonAttributes(target, clone)\n      const transform = target.getAttribute('transform') || ''\n      const translate = `translate(${offset},${offset})`\n      const newTransform = transform ? `${transform} ${translate}` : translate\n      clone.setAttribute('transform', newTransform)\n    }\n\n    if (clone) {\n      svg.appendChild(clone)\n    }\n  }\n\n  svg.addEventListener('mousedown', (evt) => {\n    if (\n      toolkit.operation !== 'line' &&\n      toolkit.operation !== 'rect' &&\n      toolkit.operation !== 'circle' &&\n      toolkit.operation !== 'ellipse'\n    )\n      return\n\n    isDrawing = true\n    const { x, y } = getPoint(evt)\n    startX = x\n    startY = y\n\n    if (toolkit.operation === 'line') {\n      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      currentLine.setAttribute('x1', startX)\n      currentLine.setAttribute('y1', startY)\n      currentLine.setAttribute('x2', startX)\n      currentLine.setAttribute('y2', startY)\n      currentLine.setAttribute('stroke', toolkit.color)\n      currentLine.setAttribute('stroke-width', toolkit.lineWidth)\n      currentLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(currentLine)\n    } else if (toolkit.operation === 'rect') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', toolkit.color)\n      currentRect.setAttribute('stroke-width', toolkit.lineWidth)\n      currentRect.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n    } else if (toolkit.operation === 'circle') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      currentCircle.setAttribute('cx', startX)\n      currentCircle.setAttribute('cy', startY)\n      currentCircle.setAttribute('r', 0)\n      currentCircle.setAttribute('stroke', toolkit.color)\n      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      currentCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      currentRect.setAttribute('x', startX)\n      currentRect.setAttribute('y', startY)\n      currentRect.setAttribute('width', 0)\n      currentRect.setAttribute('height', 0)\n      currentRect.setAttribute('stroke', 'none')\n      currentRect.setAttribute('fill', 'none')\n\n      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      currentEllipse.setAttribute('cx', startX)\n      currentEllipse.setAttribute('cy', startY)\n      currentEllipse.setAttribute('rx', 0)\n      currentEllipse.setAttribute('ry', 0)\n      currentEllipse.setAttribute('stroke', toolkit.color)\n      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      currentEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(currentRect)\n      svg.appendChild(currentEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const dx = x - startX\n      const dy = y - startY\n      const length = Math.sqrt(dx * dx + dy * dy)\n      if (length < toolkit.lineWidth) {\n        const scale = toolkit.lineWidth / (length || 1)\n        const adjustedX = startX + dx * scale\n        const adjustedY = startY + dy * scale\n        currentLine.setAttribute('x2', adjustedX)\n        currentLine.setAttribute('y2', adjustedY)\n      } else {\n        currentLine.setAttribute('x2', x)\n        currentLine.setAttribute('y2', y)\n      }\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      let rectX = Math.min(startX, x)\n      let rectY = Math.min(startY, y)\n      let rectWidth = Math.abs(x - startX)\n      let rectHeight = Math.abs(y - startY)\n\n      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth\n      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth\n\n      if (x < startX) rectX = startX - rectWidth\n      else rectX = startX\n\n      if (y < startY) rectY = startY - rectHeight\n      else rectY = startY\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      let rectX = Math.min(startX, x)\n      let rectY = Math.min(startY, y)\n      let rectWidth = Math.abs(x - startX)\n      let rectHeight = Math.abs(y - startY)\n\n      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth\n      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth\n\n      if (x < startX) rectX = startX - rectWidth\n      else rectX = startX\n\n      if (y < startY) rectY = startY - rectHeight\n      else rectY = startY\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = Math.max(rectWidth, toolkit.lineWidth) / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      let rectX = Math.min(startX, x)\n      let rectY = Math.min(startY, y)\n      let rectWidth = Math.abs(x - startX)\n      let rectHeight = Math.abs(y - startY)\n\n      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth\n      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth\n\n      if (x < startX) rectX = startX - rectWidth\n      else rectX = startX\n\n      if (y < startY) rectY = startY - rectHeight\n      else rectY = startY\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radiusX = rectWidth / 2\n      const radiusY = rectHeight / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n    }\n  })\n\n  const endDrawing = (evt) => {\n    if (!isDrawing) return\n\n    const { x, y } = getPoint(evt)\n\n    if (toolkit.operation === 'line' && currentLine) {\n      const dx = x - startX\n      const dy = y - startY\n      const length = Math.sqrt(dx * dx + dy * dy)\n      if (length < toolkit.lineWidth) {\n        const scale = toolkit.lineWidth / (length || 1)\n        const adjustedX = startX + dx * scale\n        const adjustedY = startY + dy * scale\n        currentLine.setAttribute('x2', adjustedX)\n        currentLine.setAttribute('y2', adjustedY)\n      } else {\n        currentLine.setAttribute('x2', x)\n        currentLine.setAttribute('y2', y)\n      }\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect) {\n      let rectX = Math.min(startX, x)\n      let rectY = Math.min(startY, y)\n      let rectWidth = Math.abs(x - startX)\n      let rectHeight = Math.abs(y - startY)\n\n      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth\n      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth\n\n      if (x < startX) rectX = startX - rectWidth\n      else rectX = startX\n\n      if (y < startY) rectY = startY - rectHeight\n      else rectY = startY\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n      currentRect = null\n    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {\n      let rectX = Math.min(startX, x)\n      let rectY = Math.min(startY, y)\n      let rectWidth = Math.abs(x - startX)\n      let rectHeight = Math.abs(y - startY)\n\n      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth\n      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth\n\n      if (x < startX) rectX = startX - rectWidth\n      else rectX = startX\n\n      if (y < startY) rectY = startY - rectHeight\n      else rectY = startY\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radius = Math.max(rectWidth, toolkit.lineWidth) / 2\n\n      currentCircle.setAttribute('cx', centerX)\n      currentCircle.setAttribute('cy', centerY)\n      currentCircle.setAttribute('r', radius)\n\n      currentRect = null\n      currentCircle = null\n    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {\n      let rectX = Math.min(startX, x)\n      let rectY = Math.min(startY, y)\n      let rectWidth = Math.abs(x - startX)\n      let rectHeight = Math.abs(y - startY)\n\n      if (rectWidth < toolkit.lineWidth) rectWidth = toolkit.lineWidth\n      if (rectHeight < toolkit.lineWidth) rectHeight = toolkit.lineWidth\n\n      if (x < startX) rectX = startX - rectWidth\n      else rectX = startX\n\n      if (y < startY) rectY = startY - rectHeight\n      else rectY = startY\n\n      currentRect.setAttribute('x', rectX)\n      currentRect.setAttribute('y', rectY)\n      currentRect.setAttribute('width', rectWidth)\n      currentRect.setAttribute('height', rectHeight)\n\n      const centerX = rectX + rectWidth / 2\n      const centerY = rectY + rectHeight / 2\n      const radiusX = rectWidth / 2\n      const radiusY = rectHeight / 2\n\n      currentEllipse.setAttribute('cx', centerX)\n      currentEllipse.setAttribute('cy', centerY)\n      currentEllipse.setAttribute('rx', radiusX)\n      currentEllipse.setAttribute('ry', radiusY)\n\n      currentRect = null\n      currentEllipse = null\n    }\n\n    isDrawing = false\n  }\n\n  svg.addEventListener('mouseup', endDrawing)\n  svg.addEventListener('mouseleave', () => {\n    if (!isDrawing) return\n\n    if (toolkit.operation === 'line' && currentLine) {\n      svg.removeChild(currentLine)\n      currentLine = null\n    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {\n      svg.removeChild(currentRect)\n      currentRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (currentCircle) {\n        svg.removeChild(currentCircle)\n        currentCircle = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    } else if (toolkit.operation === 'ellipse') {\n      if (currentEllipse) {\n        svg.removeChild(currentEllipse)\n        currentEllipse = null\n      }\n      if (currentRect) {\n        svg.removeChild(currentRect)\n        currentRect = null\n      }\n    }\n\n    isDrawing = false\n  })\n\n  svg.addEventListener('click', (evt) => {\n    const target = evt.target\n    if (!(target instanceof SVGElement) || target === svg) return\n\n    if (toolkit.operation === 'delete') {\n      svg.removeChild(target)\n    } else if (toolkit.operation === 'fill') {\n      if (target.tagName === 'line' || target.tagName === 'polyline' || target.tagName === 'path') {\n        target.setAttribute('stroke', toolkit.color)\n      } else {\n        target.setAttribute('fill', toolkit.color)\n      }\n    } else if (toolkit.operation === 'copy') {\n      copyShape(target)\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 42 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:22:1 › create minimal line ───────────────────────────────────\n    Error: expect(received).toBeCloseTo(expected)\n    Expected: 9\n    Received: 0\n    Expected precision:    2\n    Expected difference: < 0.005\n    Received difference:   9\n      35 |\n      36 |   const offset = await getOffsetByLocator(shape)\n    > 37 |   await expect(Math.sqrt(offset.width ** 2 + offset.height ** 2)).toBeCloseTo(9)\n         |                                                                   ^\n      38 | })\n      39 |\n      40 | test('create minimal line 2', async ({ page }) => {\n        at ./task-8.spec.js:37:67\n    Error Context: test-results/task-8-create-minimal-line-chromium/error-context.md\n  2) [chromium] › test/task-8.spec.js:132:1 › create minimal rect 4 ────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"49\"\n    Received: \"41\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"41\" y=\"41\" width=\"9\" height=\"9\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></rect>\n          - unexpected value \"41\"\n      141 |\n      142 |   await expect(shape).toBeAttached()\n    > 143 |   await expect(shape).toHaveAttribute('x', '49')\n          |                       ^\n      144 |   await expect(shape).toHaveAttribute('y', '49')\n      145 |   await expect(shape).toHaveAttribute('width', '9')\n      146 |   await expect(shape).toHaveAttribute('height', '9')\n        at ./task-8.spec.js:143:23\n    Error Context: test-results/task-8-create-minimal-rect-4-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-8.spec.js:22:1 › create minimal line ────────────────────────────────────\n    [chromium] › test/task-8.spec.js:132:1 › create minimal rect 4 ─────────────────────────────────\n  40 passed (7.5s)"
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

  const getPoint = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  const copyShape = (target) => {
    const tag = target.tagName.toLowerCase()
    const NS = 'http://www.w3.org/2000/svg'
    const offset = 20

    const cloneCommonAttributes = (source, dest) => {
      Array.from(source.attributes).forEach((attr) => {
        if (attr.name === 'id') return
        dest.setAttribute(attr.name, attr.value)
      })
    }

    let clone = null

    if (tag === 'line') {
      clone = document.createElementNS(NS, 'line')
      cloneCommonAttributes(target, clone)
      const x1 = parseFloat(target.getAttribute('x1') || '0') + offset
      const y1 = parseFloat(target.getAttribute('y1') || '0') + offset
      const x2 = parseFloat(target.getAttribute('x2') || '0') + offset
      const y2 = parseFloat(target.getAttribute('y2') || '0') + offset
      clone.setAttribute('x1', x1)
      clone.setAttribute('y1', y1)
      clone.setAttribute('x2', x2)
      clone.setAttribute('y2', y2)
    } else if (tag === 'rect') {
      clone = document.createElementNS(NS, 'rect')
      cloneCommonAttributes(target, clone)
      const x = parseFloat(target.getAttribute('x') || '0') + offset
      const y = parseFloat(target.getAttribute('y') || '0') + offset
      clone.setAttribute('x', x)
      clone.setAttribute('y', y)
    } else if (tag === 'circle') {
      clone = document.createElementNS(NS, 'circle')
      cloneCommonAttributes(target, clone)
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
    } else if (tag === 'ellipse') {
      clone = document.createElementNS(NS, 'ellipse')
      cloneCommonAttributes(target, clone)
      const cx = parseFloat(target.getAttribute('cx') || '0') + offset
      const cy = parseFloat(target.getAttribute('cy') || '0') + offset
      clone.setAttribute('cx', cx)
      clone.setAttribute('cy', cy)
    } else if (tag === 'polyline') {
      clone = document.createElementNS(NS, 'polyline')
      cloneCommonAttributes(target, clone)
      const points = (target.getAttribute('points') || '')
        .trim()
        .split(/\s+/)
        .map((pair) => {
          const [px, py] = pair.split(',').map(parseFloat)
          if (isNaN(px) || isNaN(py)) return null
          return `${px + offset},${py + offset}`
        })
        .filter(Boolean)
        .join(' ')
      clone.setAttribute('points', points)
    } else if (tag === 'path') {
      clone = document.createElementNS(NS, 'path')
      cloneCommonAttributes(target, clone)
      const transform = target.getAttribute('transform') || ''
      const translate = `translate(${offset},${offset})`
      const newTransform = transform ? `${transform} ${translate}` : translate
      clone.setAttribute('transform', newTransform)
    }

    if (clone) {
      svg.appendChild(clone)
    }
  }

  const getMinimalLinePoints = (startX, startY, endX, endY, lineWidth) => {
    const dx = endX - startX
    const dy = endY - startY
    const length = Math.sqrt(dx * dx + dy * dy)

    if (length >= lineWidth || length === 0) {
      return { x2: endX, y2: endY }
    }

    const scale = lineWidth / length
    const centerX = (startX + endX) / 2
    const centerY = (startY + endY) / 2
    const half = lineWidth / 2

    const ux = dx / length
    const uy = dy / length

    const x1 = centerX - ux * half
    const y1 = centerY - uy * half
    const x2 = centerX + ux * half
    const y2 = centerY + uy * half

    return { x1, y1, x2, y2 }
  }

  const getMinimalRect = (startX, startY, endX, endY, lineWidth) => {
    const rawWidth = Math.abs(endX - startX)
    const rawHeight = Math.abs(endY - startY)

    const width = Math.max(rawWidth, lineWidth)
    const height = Math.max(rawHeight, lineWidth)

    const centerX = (startX + endX) / 2
    const centerY = (startY + endY) / 2

    const x = centerX - width / 2
    const y = centerY - height / 2

    return { x, y, width, height }
  }

  svg.addEventListener('mousedown', (evt) => {
    if (
      toolkit.operation !== 'line' &&
      toolkit.operation !== 'rect' &&
      toolkit.operation !== 'circle' &&
      toolkit.operation !== 'ellipse'
    )
      return

    isDrawing = true
    const { x, y } = getPoint(evt)
    startX = x
    startY = y

    if (toolkit.operation === 'line') {
      currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      currentLine.setAttribute('x1', startX)
      currentLine.setAttribute('y1', startY)
      currentLine.setAttribute('x2', startX)
      currentLine.setAttribute('y2', startY)
      currentLine.setAttribute('stroke', toolkit.color)
      currentLine.setAttribute('stroke-width', toolkit.lineWidth)
      currentLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(currentLine)
    } else if (toolkit.operation === 'rect') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', toolkit.color)
      currentRect.setAttribute('stroke-width', toolkit.lineWidth)
      currentRect.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
    } else if (toolkit.operation === 'circle') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      currentCircle.setAttribute('cx', startX)
      currentCircle.setAttribute('cy', startY)
      currentCircle.setAttribute('r', 0)
      currentCircle.setAttribute('stroke', toolkit.color)
      currentCircle.setAttribute('stroke-width', toolkit.lineWidth)
      currentCircle.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentCircle)
    } else if (toolkit.operation === 'ellipse') {
      currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      currentRect.setAttribute('x', startX)
      currentRect.setAttribute('y', startY)
      currentRect.setAttribute('width', 0)
      currentRect.setAttribute('height', 0)
      currentRect.setAttribute('stroke', 'none')
      currentRect.setAttribute('fill', 'none')

      currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      currentEllipse.setAttribute('cx', startX)
      currentEllipse.setAttribute('cy', startY)
      currentEllipse.setAttribute('rx', 0)
      currentEllipse.setAttribute('ry', 0)
      currentEllipse.setAttribute('stroke', toolkit.color)
      currentEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      currentEllipse.setAttribute('fill', 'white')

      svg.appendChild(currentRect)
      svg.appendChild(currentEllipse)
    }
  })

  svg.addEventListener('mousemove', (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      const { x1, y1 } = {
        x1: parseFloat(currentLine.getAttribute('x1') || startX),
        y1: parseFloat(currentLine.getAttribute('y1') || startY),
      }
      const adjusted = getMinimalLinePoints(x1, y1, x, y, toolkit.lineWidth)

      currentLine.setAttribute('x1', adjusted.x1 ?? x1)
      currentLine.setAttribute('y1', adjusted.y1 ?? y1)
      currentLine.setAttribute('x2', adjusted.x2)
      currentLine.setAttribute('y2', adjusted.y2)
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rect = getMinimalRect(startX, startY, x, y, toolkit.lineWidth)

      currentRect.setAttribute('x', rect.x)
      currentRect.setAttribute('y', rect.y)
      currentRect.setAttribute('width', rect.width)
      currentRect.setAttribute('height', rect.height)
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rect = getMinimalRect(startX, startY, x, y, toolkit.lineWidth)

      currentRect.setAttribute('x', rect.x)
      currentRect.setAttribute('y', rect.y)
      currentRect.setAttribute('width', rect.width)
      currentRect.setAttribute('height', rect.height)

      const centerX = rect.x + rect.width / 2
      const centerY = rect.y + rect.height / 2
      const radius = Math.max(rect.width, toolkit.lineWidth) / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const rect = getMinimalRect(startX, startY, x, y, toolkit.lineWidth)

      currentRect.setAttribute('x', rect.x)
      currentRect.setAttribute('y', rect.y)
      currentRect.setAttribute('width', rect.width)
      currentRect.setAttribute('height', rect.height)

      const centerX = rect.x + rect.width / 2
      const centerY = rect.y + rect.height / 2
      const radiusX = rect.width / 2
      const radiusY = rect.height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)
    }
  })

  const endDrawing = (evt) => {
    if (!isDrawing) return

    const { x, y } = getPoint(evt)

    if (toolkit.operation === 'line' && currentLine) {
      const x1 = parseFloat(currentLine.getAttribute('x1') || startX)
      const y1 = parseFloat(currentLine.getAttribute('y1') || startY)
      const adjusted = getMinimalLinePoints(x1, y1, x, y, toolkit.lineWidth)

      currentLine.setAttribute('x1', adjusted.x1 ?? x1)
      currentLine.setAttribute('y1', adjusted.y1 ?? y1)
      currentLine.setAttribute('x2', adjusted.x2)
      currentLine.setAttribute('y2', adjusted.y2)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect) {
      const rect = getMinimalRect(startX, startY, x, y, toolkit.lineWidth)

      currentRect.setAttribute('x', rect.x)
      currentRect.setAttribute('y', rect.y)
      currentRect.setAttribute('width', rect.width)
      currentRect.setAttribute('height', rect.height)
      currentRect = null
    } else if (toolkit.operation === 'circle' && currentRect && currentCircle) {
      const rect = getMinimalRect(startX, startY, x, y, toolkit.lineWidth)

      currentRect.setAttribute('x', rect.x)
      currentRect.setAttribute('y', rect.y)
      currentRect.setAttribute('width', rect.width)
      currentRect.setAttribute('height', rect.height)

      const centerX = rect.x + rect.width / 2
      const centerY = rect.y + rect.height / 2
      const radius = Math.max(rect.width, toolkit.lineWidth) / 2

      currentCircle.setAttribute('cx', centerX)
      currentCircle.setAttribute('cy', centerY)
      currentCircle.setAttribute('r', radius)

      currentRect = null
      currentCircle = null
    } else if (toolkit.operation === 'ellipse' && currentRect && currentEllipse) {
      const rect = getMinimalRect(startX, startY, x, y, toolkit.lineWidth)

      currentRect.setAttribute('x', rect.x)
      currentRect.setAttribute('y', rect.y)
      currentRect.setAttribute('width', rect.width)
      currentRect.setAttribute('height', rect.height)

      const centerX = rect.x + rect.width / 2
      const centerY = rect.y + rect.height / 2
      const radiusX = rect.width / 2
      const radiusY = rect.height / 2

      currentEllipse.setAttribute('cx', centerX)
      currentEllipse.setAttribute('cy', centerY)
      currentEllipse.setAttribute('rx', radiusX)
      currentEllipse.setAttribute('ry', radiusY)

      currentRect = null
      currentEllipse = null
    }

    isDrawing = false
  }

  svg.addEventListener('mouseup', endDrawing)
  svg.addEventListener('mouseleave', () => {
    if (!isDrawing) return

    if (toolkit.operation === 'line' && currentLine) {
      svg.removeChild(currentLine)
      currentLine = null
    } else if (toolkit.operation === 'rect' && currentRect && !currentCircle && !currentEllipse) {
      svg.removeChild(currentRect)
      currentRect = null
    } else if (toolkit.operation === 'circle') {
      if (currentCircle) {
        svg.removeChild(currentCircle)
        currentCircle = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    } else if (toolkit.operation === 'ellipse') {
      if (currentEllipse) {
        svg.removeChild(currentEllipse)
        currentEllipse = null
      }
      if (currentRect) {
        svg.removeChild(currentRect)
        currentRect = null
      }
    }

    isDrawing = false
  })

  svg.addEventListener('click', (evt) => {
    const target = evt.target
    if (!(target instanceof SVGElement) || target === svg) return

    if (toolkit.operation === 'delete') {
      svg.removeChild(target)
    } else if (toolkit.operation === 'fill') {
      if (target.tagName === 'line' || target.tagName === 'polyline' || target.tagName === 'path') {
        target.setAttribute('stroke', toolkit.color)
      } else {
        target.setAttribute('fill', toolkit.color)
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
