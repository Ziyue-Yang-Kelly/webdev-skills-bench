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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    this.svg = svg\n  }\n\n  draw() {}\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n  }\n})\n\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `index.js`, import `assets/data.js` object `configs`. Each item in `configs` is a `config` object.\nDo not generate `assets/data.js` which is existed in project.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
}
```

## Response
```common/Chart.js
export class Chart {
  /** @type {SVGElement} */
  svg
  /** @type {any} */
  config

  /**
   * @param {any} config
   */
  constructor(config) {
    this.config = config

    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')
    svg.classList.add('chart')
    svg.setAttribute('viewBox', '0 0 100 100')
    this.svg = svg
  }

  draw() {}

  mount(container) {
    container.appendChild(this.svg)
  }
}
```

```common/LineChart.js
import { Chart } from './Chart.js'

export class LineChart extends Chart {
  draw() {
    const { data, width = 100, height = 100 } = this.config
    
    if (!data || data.length === 0) return

    this.svg.setAttribute('viewBox', `0 0 ${width} ${height}`)

    // Create polyline for the line chart
    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
    
    const points = data.map((point, index) => {
      const x = (index / (data.length - 1)) * width
      const y = height - (point / Math.max(...data)) * height
      return `${x},${y}`
    }).join(' ')

    polyline.setAttribute('points', points)
    this.svg.appendChild(polyline)
  }
}
```

```index.js
import { configs } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  const root = document.querySelector('.root')
  if (!root) return

  const keys = []
  for (const key in configs) {
    if (Object.prototype.hasOwnProperty.call(configs, key)) {
      keys.push(key)
    }
  }

  for await (const key of keys) {
    const config = configs[key]
    config.id = key
    // console.log({ key, config })

    let chart
    switch (config.type) {
      case 'line':
        chart = new LineChart(config)
        chart.draw()
        chart.mount(root)
        break

      default:
        break
    }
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.classList.add('chart')\n    svg.setAttribute('viewBox', '0 0 100 100')\n    this.svg = svg\n  }\n\n  draw() {}\n\n  mount(container) {\n    container.appendChild(this.svg)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart.js'\n\nexport class LineChart extends Chart {\n  draw() {\n    const { data, width = 100, height = 100 } = this.config\n    \n    if (!data || data.length === 0) return\n\n    this.svg.setAttribute('viewBox', `0 0 ${width} ${height}`)\n\n    // Create polyline for the line chart\n    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n    \n    const points = data.map((point, index) => {\n      const x = (index / (data.length - 1)) * width\n      const y = height - (point / Math.max(...data)) * height\n      return `${x},${y}`\n    }).join(' ')\n\n    polyline.setAttribute('points', points)\n    this.svg.appendChild(polyline)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        chart.draw()\n        chart.mount(root)\n        break\n\n      default:\n        break\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/Chart.js`, `Chart` class contains properties: `svg` (SVG element, id `config.id`, class `chart {config.type}`, viewBox `0 0 100 70`). \nIn `index.js`, For each `config` whose `type` is line, create a `LineChart` instance and append its `svg` to `.root`.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
}
```

## Response
```common/Chart.js
export class Chart {
  /** @type {SVGElement} */
  svg
  /** @type {any} */
  config

  /**
   * @param {any} config
   */
  constructor(config) {
    this.config = config

    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')
    svg.classList.add('chart')
    svg.classList.add(config.type)
    svg.setAttribute('id', config.id)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg
  }

  draw() {}

  mount(container) {
    container.appendChild(this.svg)
  }
}
```

```index.js
import { configs } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  const root = document.querySelector('.root')
  if (!root) return

  const keys = []
  for (const key in configs) {
    if (Object.prototype.hasOwnProperty.call(configs, key)) {
      keys.push(key)
    }
  }

  for await (const key of keys) {
    const config = configs[key]
    config.id = key
    // console.log({ key, config })

    let chart
    switch (config.type) {
      case 'line':
        chart = new LineChart(config)
        chart.draw()
        root.appendChild(chart.svg)
        break

      default:
        break
    }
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.classList.add('chart')\n    svg.classList.add(config.type)\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n  }\n\n  draw() {}\n\n  mount(container) {\n    container.appendChild(this.svg)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart.js'\n\nexport class LineChart extends Chart {\n  draw() {\n    const { data, width = 100, height = 100 } = this.config\n    \n    if (!data || data.length === 0) return\n\n    this.svg.setAttribute('viewBox', `0 0 ${width} ${height}`)\n\n    // Create polyline for the line chart\n    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n    \n    const points = data.map((point, index) => {\n      const x = (index / (data.length - 1)) * width\n      const y = height - (point / Math.max(...data)) * height\n      return `${x},${y}`\n    }).join(' ')\n\n    polyline.setAttribute('points', points)\n    this.svg.appendChild(polyline)\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        chart.draw()\n        root.appendChild(chart.svg)\n        break\n\n      default:\n        break\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/Chart.js`, `Chart` class contains properties: `svg` (SVG element, id `config.id`, class `chart {config.type}`, viewBox `0 0 100 70`). \nIn `index.js`, For each `config` whose `type` is line, create a `LineChart` instance and append its `svg` to `.root`.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Chart.js,common/Chart.scss,common/LineChart.js,common/config.scss,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg-chart@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 7 tests using 6 workers\n  1) [chromium] › test/task-2.spec.js:23:1 › Chart.svg ─────────────────────────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('svg#line')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('svg#line')\n      22 |\n      23 | test('Chart.svg', async ({ page }) => {\n    > 24 |   await expect(page.locator(`svg#line`)).toBeAttached()\n         |                                          ^\n      25 |\n      26 |   // await expect(page.locator(`svg.chart.line`)).to(10)\n      27 |   await expect(await page.locator(`svg.chart.line`).count()).toBeGreaterThanOrEqual(1)\n        at ./task-2.spec.js:24:42\n  2) [chromium] › test/task-2.spec.js:32:1 › LineChart ─────────────────────────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('.root svg#line')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('.root svg#line')\n      31 |\n      32 | test('LineChart', async ({ page }) => {\n    > 33 |   await expect(page.locator(`.root svg#line`)).toBeAttached()\n         |                                                ^\n      34 | })\n      35 |\n        at ./task-2.spec.js:33:48\n  2 failed\n    [chromium] › test/task-2.spec.js:23:1 › Chart.svg ──────────────────────────────────────────────\n    [chromium] › test/task-2.spec.js:32:1 › LineChart ──────────────────────────────────────────────\n  5 passed (6.7s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: web-design-guidelines\ndescription: Review UI code for Web Interface Guidelines compliance. Use when asked to \"review my UI\", \"check accessibility\", \"audit design\", \"review UX\", or \"check my site against best practices\".\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n  argument-hint: <file-or-pattern>\n---\n\n# Web Interface Guidelines\n\nReview files for compliance with Web Interface Guidelines.\n\n## How It Works\n\n1. Fetch the latest guidelines from the source URL below\n2. Read the specified files (or prompt user for files/pattern)\n3. Check against all rules in the fetched guidelines\n4. Output findings in the terse `file:line` format\n\n## Guidelines Source\n\nFetch fresh guidelines before each review:\n\n```\nhttps://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md\n```\n\nUse WebFetch to retrieve the latest rules. The fetched content contains all the rules and output format instructions.\n\n## Usage\n\nWhen a user provides a file or pattern argument:\n1. Fetch guidelines from the source URL above\n2. Read the specified files\n3. Apply all rules from the fetched guidelines\n4. Output findings using the format specified in the guidelines\n\nIf no files specified, ask the user which files to review.\n\n"
}
```

## Response
```javascript
common/Chart.js
export class Chart {
  /** @type {SVGElement} */
  svg
  /** @type {any} */
  config

  /**
   * @param {any} config
   */
  constructor(config) {
    this.config = config

    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')
    svg.classList.add('chart')
    svg.classList.add(config.type)
    svg.setAttribute('id', config.id)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg
  }

  draw() {}

  mount(container) {
    container.appendChild(this.svg)
  }
}
```

```scss
common/Chart.scss
@use './config';

.chart {
  display: block;
  width: 50vw;
  height: 35vw;

  &:nth-child(4n + 2),
  &:nth-child(4n + 3) {
    background-color: #f6f6f6;
  }

  .hidden {
    display: none;
  }

  polyline,
  line  {
    stroke: black;
    stroke-width: 0.2;
    fill: none;
    stroke-linecap: round;
    stroke-linejoin: round;
  }

  text {
    font-size: 2px;
  }
}
```

```javascript
common/LineChart.js
import { Chart } from './Chart.js'

export class LineChart extends Chart {
  draw() {
    const { data, width = 100, height = 100 } = this.config
    
    if (!data || data.length === 0) return

    this.svg.setAttribute('viewBox', `0 0 ${width} ${height}`)

    // Create polyline for the line chart
    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
    
    const points = data.map((point, index) => {
      const x = (index / (data.length - 1)) * width
      const y = height - (point / Math.max(...data)) * height
      return `${x},${y}`
    }).join(' ')

    polyline.setAttribute('points', points)
    this.svg.appendChild(polyline)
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
  display: grid;
  grid-template-columns: 1fr 1fr;
}
```

```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Chart</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root"></div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```

```javascript
index.js
import { configs } from './assets/data.js'
import { LineChart } from './common/LineChart.js'

document.addEventListener('DOMContentLoaded', async () => {
  const root = document.querySelector('.root')
  if (!root) return

  const keys = []
  for (const key in configs) {
    if (Object.prototype.hasOwnProperty.call(configs, key)) {
      keys.push(key)
    }
  }

  for await (const key of keys) {
    const config = configs[key]
    config.id = key
    // console.log({ key, config })

    let chart
    switch (config.type) {
      case 'line':
        chart = new LineChart(config)
        chart.draw()
        chart.mount(root)
        break

      default:
        break
    }
  }
})
```

```scss
index.scss
@use './common/config';
@use './common/Chart';
```
