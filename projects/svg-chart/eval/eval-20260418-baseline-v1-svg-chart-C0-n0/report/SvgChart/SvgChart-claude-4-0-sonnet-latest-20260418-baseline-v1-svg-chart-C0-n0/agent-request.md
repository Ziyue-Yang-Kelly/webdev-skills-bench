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
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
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
        break

      default:
        break
    }

    if (chart) {
      chart.svg.classList.add('chart')
      chart.draw()
      root.appendChild(chart.svg)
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
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.svg.classList.add('chart')\n      chart.draw()\n      root.appendChild(chart.svg)\n    }\n  }\n})\n```"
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
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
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
    svg.id = config.id
    svg.classList.add('chart', config.type)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg
  }

  draw() {}
}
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.id = config.id\n    svg.classList.add('chart', config.type)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n  }\n\n  draw() {}\n}\n```"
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
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.svg.classList.add('chart')\n      chart.draw()\n      root.appendChild(chart.svg)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/LineChart.js`:\n- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)\n- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)\n- all lines have unique colors\n- The min and max axis-y values correspond to the min and max values of all `dataset.data`\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  draw() {
    // Create datasets group
    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasets.classList.add('datasets')
    this.svg.appendChild(datasets)

    // Get all values to calculate min/max
    const allValues = []
    this.config.data.datasets.forEach(dataset => {
      allValues.push(...dataset.data)
    })
    const minValue = Math.min(...allValues)
    const maxValue = Math.max(...allValues)

    // Colors for each line
    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']

    // Draw each dataset
    this.config.data.datasets.forEach((dataset, index) => {
      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.classList.add('dataset', `dataset-${index}`)
      
      // Calculate points
      const points = dataset.data.map((value, pointIndex) => {
        const x = (pointIndex / (dataset.data.length - 1)) * 100
        const y = 70 - ((value - minValue) / (maxValue - minValue)) * 70
        return `${x},${y}`
      }).join(' ')

      polyline.setAttribute('points', points)
      polyline.style.stroke = colors[index % colors.length]
      
      datasets.appendChild(polyline)
    })
  }
}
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.id = config.id\n    svg.classList.add('chart', config.type)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n  }\n\n  draw() {}\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  draw() {\n    // Create datasets group\n    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasets.classList.add('datasets')\n    this.svg.appendChild(datasets)\n\n    // Get all values to calculate min/max\n    const allValues = []\n    this.config.data.datasets.forEach(dataset => {\n      allValues.push(...dataset.data)\n    })\n    const minValue = Math.min(...allValues)\n    const maxValue = Math.max(...allValues)\n\n    // Colors for each line\n    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n\n    // Draw each dataset\n    this.config.data.datasets.forEach((dataset, index) => {\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.classList.add('dataset', `dataset-${index}`)\n      \n      // Calculate points\n      const points = dataset.data.map((value, pointIndex) => {\n        const x = (pointIndex / (dataset.data.length - 1)) * 100\n        const y = 70 - ((value - minValue) / (maxValue - minValue)) * 70\n        return `${x},${y}`\n      }).join(' ')\n\n      polyline.setAttribute('points', points)\n      polyline.style.stroke = colors[index % colors.length]\n      \n      datasets.appendChild(polyline)\n    })\n  }\n}\n```"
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
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.svg.classList.add('chart')\n      chart.draw()\n      root.appendChild(chart.svg)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/Chart.js`, when `options.axes` is true or not defined:\n- append g element (class `axes axes-x`) inside `svg` and align it to the bottom\n- append g element (class `axes axes-y`) inside `svg` and align it to the left\n- append axis-x line (class `axis axis-x`, color gray) inside `.axes-x` and align it to the top\n- append axis-y line (class `axis axis-y`, color gray) inside `.axes-y` and align it to the right\n\nIn `common/LineChart.js`, when `options.axes` is true or not defined:\n- place `.datasets` to the right side of `.axis-y` and above `.axis-x`\n- reduce `.datasets` lines width and height, and make `.datasets`, `.axes-x` and `.axes-y` fill the entire `svg` space\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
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
    svg.id = config.id
    svg.classList.add('chart', config.type)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg

    // Add axes if enabled
    if (config.options?.axes !== false) {
      // Create axes-x group
      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      axesX.classList.add('axes', 'axes-x')
      axesX.setAttribute('transform', 'translate(0, 60)')
      this.svg.appendChild(axesX)

      // Create axis-x line
      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      axisX.classList.add('axis', 'axis-x')
      axisX.setAttribute('x1', '10')
      axisX.setAttribute('y1', '0')
      axisX.setAttribute('x2', '100')
      axisX.setAttribute('y2', '0')
      axisX.setAttribute('stroke', 'gray')
      axesX.appendChild(axisX)

      // Create axes-y group
      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      axesY.classList.add('axes', 'axes-y')
      axesY.setAttribute('transform', 'translate(10, 0)')
      this.svg.appendChild(axesY)

      // Create axis-y line
      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      axisY.classList.add('axis', 'axis-y')
      axisY.setAttribute('x1', '0')
      axisY.setAttribute('y1', '0')
      axisY.setAttribute('x2', '0')
      axisY.setAttribute('y2', '60')
      axisY.setAttribute('stroke', 'gray')
      axesY.appendChild(axisY)
    }
  }

  draw() {}
}
```

```common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  draw() {
    // Create datasets group
    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasets.classList.add('datasets')
    
    // Position datasets based on axes
    if (this.config.options?.axes !== false) {
      datasets.setAttribute('transform', 'translate(10, 0)')
    }
    
    this.svg.appendChild(datasets)

    // Get all values to calculate min/max
    const allValues = []
    this.config.data.datasets.forEach(dataset => {
      allValues.push(...dataset.data)
    })
    const minValue = Math.min(...allValues)
    const maxValue = Math.max(...allValues)

    // Colors for each line
    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']

    // Calculate dimensions based on axes
    const chartWidth = this.config.options?.axes !== false ? 90 : 100
    const chartHeight = this.config.options?.axes !== false ? 60 : 70

    // Draw each dataset
    this.config.data.datasets.forEach((dataset, index) => {
      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.classList.add('dataset', `dataset-${index}`)
      
      // Calculate points
      const points = dataset.data.map((value, pointIndex) => {
        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
        return `${x},${y}`
      }).join(' ')

      polyline.setAttribute('points', points)
      polyline.style.stroke = colors[index % colors.length]
      
      datasets.appendChild(polyline)
    })
  }
}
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.id = config.id\n    svg.classList.add('chart', config.type)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n\n    // Add axes if enabled\n    if (config.options?.axes !== false) {\n      // Create axes-x group\n      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesX.classList.add('axes', 'axes-x')\n      axesX.setAttribute('transform', 'translate(0, 60)')\n      this.svg.appendChild(axesX)\n\n      // Create axis-x line\n      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisX.classList.add('axis', 'axis-x')\n      axisX.setAttribute('x1', '10')\n      axisX.setAttribute('y1', '0')\n      axisX.setAttribute('x2', '100')\n      axisX.setAttribute('y2', '0')\n      axisX.setAttribute('stroke', 'gray')\n      axesX.appendChild(axisX)\n\n      // Create axes-y group\n      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesY.classList.add('axes', 'axes-y')\n      axesY.setAttribute('transform', 'translate(10, 0)')\n      this.svg.appendChild(axesY)\n\n      // Create axis-y line\n      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisY.classList.add('axis', 'axis-y')\n      axisY.setAttribute('x1', '0')\n      axisY.setAttribute('y1', '0')\n      axisY.setAttribute('x2', '0')\n      axisY.setAttribute('y2', '60')\n      axisY.setAttribute('stroke', 'gray')\n      axesY.appendChild(axisY)\n    }\n  }\n\n  draw() {}\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  draw() {\n    // Create datasets group\n    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasets.classList.add('datasets')\n    \n    // Position datasets based on axes\n    if (this.config.options?.axes !== false) {\n      datasets.setAttribute('transform', 'translate(10, 0)')\n    }\n    \n    this.svg.appendChild(datasets)\n\n    // Get all values to calculate min/max\n    const allValues = []\n    this.config.data.datasets.forEach(dataset => {\n      allValues.push(...dataset.data)\n    })\n    const minValue = Math.min(...allValues)\n    const maxValue = Math.max(...allValues)\n\n    // Colors for each line\n    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n\n    // Calculate dimensions based on axes\n    const chartWidth = this.config.options?.axes !== false ? 90 : 100\n    const chartHeight = this.config.options?.axes !== false ? 60 : 70\n\n    // Draw each dataset\n    this.config.data.datasets.forEach((dataset, index) => {\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.classList.add('dataset', `dataset-${index}`)\n      \n      // Calculate points\n      const points = dataset.data.map((value, pointIndex) => {\n        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n        return `${x},${y}`\n      }).join(' ')\n\n      polyline.setAttribute('points', points)\n      polyline.style.stroke = colors[index % colors.length]\n      \n      datasets.appendChild(polyline)\n    })\n  }\n}\n```"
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
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.svg.classList.add('chart')\n      chart.draw()\n      root.appendChild(chart.svg)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/Chart.js`, when `options.axes` is true or not defined:\n- append axis-x labels (class `label label-{index}`, color black) inside `.axes-x` and align them to the bottom\n  - axis-x labels, coming from `data.labels`, are evenly distributed from left to right, `.label-0` is aligned to the left of `.axes-x`\n- append axis-y labels (class `label label-{index}`, color black) inside `.axes-y` and align them to the left\n  - The min and max axis-y values correspond to the min and max values of `dataset.data`\n  - 6 axis-y labels, ranging from the min to the max, are evenly distributed across 5 sections from bottom to top, `.label-0` is aligned to the bottom of `.axes-y`\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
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
    svg.id = config.id
    svg.classList.add('chart', config.type)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg

    // Add axes if enabled
    if (config.options?.axes !== false) {
      // Create axes-x group
      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      axesX.classList.add('axes', 'axes-x')
      axesX.setAttribute('transform', 'translate(0, 60)')
      this.svg.appendChild(axesX)

      // Create axis-x line
      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      axisX.classList.add('axis', 'axis-x')
      axisX.setAttribute('x1', '10')
      axisX.setAttribute('y1', '0')
      axisX.setAttribute('x2', '100')
      axisX.setAttribute('y2', '0')
      axisX.setAttribute('stroke', 'gray')
      axesX.appendChild(axisX)

      // Add axis-x labels
      if (config.data?.labels) {
        const chartWidth = 90
        config.data.labels.forEach((label, index) => {
          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          text.classList.add('label', `label-${index}`)
          const x = 10 + (index / (config.data.labels.length - 1)) * chartWidth
          text.setAttribute('x', x.toString())
          text.setAttribute('y', '5')
          text.setAttribute('text-anchor', 'middle')
          text.setAttribute('fill', 'black')
          text.textContent = label
          axesX.appendChild(text)
        })
      }

      // Create axes-y group
      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      axesY.classList.add('axes', 'axes-y')
      axesY.setAttribute('transform', 'translate(10, 0)')
      this.svg.appendChild(axesY)

      // Create axis-y line
      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      axisY.classList.add('axis', 'axis-y')
      axisY.setAttribute('x1', '0')
      axisY.setAttribute('y1', '0')
      axisY.setAttribute('x2', '0')
      axisY.setAttribute('y2', '60')
      axisY.setAttribute('stroke', 'gray')
      axesY.appendChild(axisY)

      // Add axis-y labels
      if (config.data?.datasets) {
        // Get all values to calculate min/max
        const allValues = []
        config.data.datasets.forEach(dataset => {
          allValues.push(...dataset.data)
        })
        const minValue = Math.min(...allValues)
        const maxValue = Math.max(...allValues)
        const chartHeight = 60

        // Create 6 labels from min to max
        for (let i = 0; i < 6; i++) {
          const value = minValue + (maxValue - minValue) * (i / 5)
          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          text.classList.add('label', `label-${i}`)
          text.setAttribute('x', '-3')
          const y = chartHeight - (i / 5) * chartHeight
          text.setAttribute('y', y.toString())
          text.setAttribute('text-anchor', 'end')
          text.setAttribute('dominant-baseline', 'middle')
          text.setAttribute('fill', 'black')
          text.textContent = value.toFixed(1)
          axesY.appendChild(text)
        }
      }
    }
  }

  draw() {}
}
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.id = config.id\n    svg.classList.add('chart', config.type)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n\n    // Add axes if enabled\n    if (config.options?.axes !== false) {\n      // Create axes-x group\n      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesX.classList.add('axes', 'axes-x')\n      axesX.setAttribute('transform', 'translate(0, 60)')\n      this.svg.appendChild(axesX)\n\n      // Create axis-x line\n      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisX.classList.add('axis', 'axis-x')\n      axisX.setAttribute('x1', '10')\n      axisX.setAttribute('y1', '0')\n      axisX.setAttribute('x2', '100')\n      axisX.setAttribute('y2', '0')\n      axisX.setAttribute('stroke', 'gray')\n      axesX.appendChild(axisX)\n\n      // Add axis-x labels\n      if (config.data?.labels) {\n        const chartWidth = 90\n        config.data.labels.forEach((label, index) => {\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${index}`)\n          const x = 10 + (index / (config.data.labels.length - 1)) * chartWidth\n          text.setAttribute('x', x.toString())\n          text.setAttribute('y', '5')\n          text.setAttribute('text-anchor', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = label\n          axesX.appendChild(text)\n        })\n      }\n\n      // Create axes-y group\n      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesY.classList.add('axes', 'axes-y')\n      axesY.setAttribute('transform', 'translate(10, 0)')\n      this.svg.appendChild(axesY)\n\n      // Create axis-y line\n      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisY.classList.add('axis', 'axis-y')\n      axisY.setAttribute('x1', '0')\n      axisY.setAttribute('y1', '0')\n      axisY.setAttribute('x2', '0')\n      axisY.setAttribute('y2', '60')\n      axisY.setAttribute('stroke', 'gray')\n      axesY.appendChild(axisY)\n\n      // Add axis-y labels\n      if (config.data?.datasets) {\n        // Get all values to calculate min/max\n        const allValues = []\n        config.data.datasets.forEach(dataset => {\n          allValues.push(...dataset.data)\n        })\n        const minValue = Math.min(...allValues)\n        const maxValue = Math.max(...allValues)\n        const chartHeight = 60\n\n        // Create 6 labels from min to max\n        for (let i = 0; i < 6; i++) {\n          const value = minValue + (maxValue - minValue) * (i / 5)\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${i}`)\n          text.setAttribute('x', '-3')\n          const y = chartHeight - (i / 5) * chartHeight\n          text.setAttribute('y', y.toString())\n          text.setAttribute('text-anchor', 'end')\n          text.setAttribute('dominant-baseline', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = value.toFixed(1)\n          axesY.appendChild(text)\n        }\n      }\n    }\n  }\n\n  draw() {}\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  draw() {\n    // Create datasets group\n    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasets.classList.add('datasets')\n    \n    // Position datasets based on axes\n    if (this.config.options?.axes !== false) {\n      datasets.setAttribute('transform', 'translate(10, 0)')\n    }\n    \n    this.svg.appendChild(datasets)\n\n    // Get all values to calculate min/max\n    const allValues = []\n    this.config.data.datasets.forEach(dataset => {\n      allValues.push(...dataset.data)\n    })\n    const minValue = Math.min(...allValues)\n    const maxValue = Math.max(...allValues)\n\n    // Colors for each line\n    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n\n    // Calculate dimensions based on axes\n    const chartWidth = this.config.options?.axes !== false ? 90 : 100\n    const chartHeight = this.config.options?.axes !== false ? 60 : 70\n\n    // Draw each dataset\n    this.config.data.datasets.forEach((dataset, index) => {\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.classList.add('dataset', `dataset-${index}`)\n      \n      // Calculate points\n      const points = dataset.data.map((value, pointIndex) => {\n        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n        return `${x},${y}`\n      }).join(' ')\n\n      polyline.setAttribute('points', points)\n      polyline.style.stroke = colors[index % colors.length]\n      \n      datasets.appendChild(polyline)\n    })\n  }\n}\n```"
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
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.svg.classList.add('chart')\n      chart.draw()\n      root.appendChild(chart.svg)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/Chart.js`, when `options.grids` is true or not defined:\n- append g element (class `grids`) in `svg`\n- append grid-x lines (each class `grid grid-x grid-x-{index}`, color gray) and grid-y lines (each class `grid grid-y grid-y-{index}`, color gray) in `.grids`\n- Ensure that `.grids` is placed under `.datasets`, and that its size matches `.datasets`\n- Each grid-x line is horizontally aligned with axis-x labels\n- Each grid-y line is vertically aligned with axis-y labels\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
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
    svg.id = config.id
    svg.classList.add('chart', config.type)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg

    // Add grids if enabled (default true)
    if (config.options?.grids !== false) {
      const grids = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      grids.classList.add('grids')
      
      // Position grids based on axes
      if (config.options?.axes !== false) {
        grids.setAttribute('transform', 'translate(10, 0)')
      }
      
      this.svg.appendChild(grids)

      // Add grid lines based on axes configuration
      if (config.options?.axes !== false) {
        // Add grid-x lines (vertical lines aligned with x-axis labels)
        if (config.data?.labels) {
          const chartWidth = 90
          const chartHeight = 60
          config.data.labels.forEach((label, index) => {
            const gridX = document.createElementNS('http://www.w3.org/2000/svg', 'line')
            gridX.classList.add('grid', 'grid-x', `grid-x-${index}`)
            const x = (index / (config.data.labels.length - 1)) * chartWidth
            gridX.setAttribute('x1', x.toString())
            gridX.setAttribute('y1', '0')
            gridX.setAttribute('x2', x.toString())
            gridX.setAttribute('y2', chartHeight.toString())
            gridX.setAttribute('stroke', 'gray')
            gridX.setAttribute('stroke-width', '0.1')
            grids.appendChild(gridX)
          })
        }

        // Add grid-y lines (horizontal lines aligned with y-axis labels)
        if (config.data?.datasets) {
          const chartWidth = 90
          const chartHeight = 60
          // Create 6 grid lines corresponding to y-axis labels
          for (let i = 0; i < 6; i++) {
            const gridY = document.createElementNS('http://www.w3.org/2000/svg', 'line')
            gridY.classList.add('grid', 'grid-y', `grid-y-${i}`)
            const y = chartHeight - (i / 5) * chartHeight
            gridY.setAttribute('x1', '0')
            gridY.setAttribute('y1', y.toString())
            gridY.setAttribute('x2', chartWidth.toString())
            gridY.setAttribute('y2', y.toString())
            gridY.setAttribute('stroke', 'gray')
            gridY.setAttribute('stroke-width', '0.1')
            grids.appendChild(gridY)
          }
        }
      }
    }

    // Add axes if enabled
    if (config.options?.axes !== false) {
      // Create axes-x group
      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      axesX.classList.add('axes', 'axes-x')
      axesX.setAttribute('transform', 'translate(0, 60)')
      this.svg.appendChild(axesX)

      // Create axis-x line
      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      axisX.classList.add('axis', 'axis-x')
      axisX.setAttribute('x1', '10')
      axisX.setAttribute('y1', '0')
      axisX.setAttribute('x2', '100')
      axisX.setAttribute('y2', '0')
      axisX.setAttribute('stroke', 'gray')
      axesX.appendChild(axisX)

      // Add axis-x labels
      if (config.data?.labels) {
        const chartWidth = 90
        config.data.labels.forEach((label, index) => {
          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          text.classList.add('label', `label-${index}`)
          const x = 10 + (index / (config.data.labels.length - 1)) * chartWidth
          text.setAttribute('x', x.toString())
          text.setAttribute('y', '5')
          text.setAttribute('text-anchor', 'middle')
          text.setAttribute('fill', 'black')
          text.textContent = label
          axesX.appendChild(text)
        })
      }

      // Create axes-y group
      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      axesY.classList.add('axes', 'axes-y')
      axesY.setAttribute('transform', 'translate(10, 0)')
      this.svg.appendChild(axesY)

      // Create axis-y line
      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      axisY.classList.add('axis', 'axis-y')
      axisY.setAttribute('x1', '0')
      axisY.setAttribute('y1', '0')
      axisY.setAttribute('x2', '0')
      axisY.setAttribute('y2', '60')
      axisY.setAttribute('stroke', 'gray')
      axesY.appendChild(axisY)

      // Add axis-y labels
      if (config.data?.datasets) {
        // Get all values to calculate min/max
        const allValues = []
        config.data.datasets.forEach(dataset => {
          allValues.push(...dataset.data)
        })
        const minValue = Math.min(...allValues)
        const maxValue = Math.max(...allValues)
        const chartHeight = 60

        // Create 6 labels from min to max
        for (let i = 0; i < 6; i++) {
          const value = minValue + (maxValue - minValue) * (i / 5)
          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          text.classList.add('label', `label-${i}`)
          text.setAttribute('x', '-3')
          const y = chartHeight - (i / 5) * chartHeight
          text.setAttribute('y', y.toString())
          text.setAttribute('text-anchor', 'end')
          text.setAttribute('dominant-baseline', 'middle')
          text.setAttribute('fill', 'black')
          text.textContent = value.toFixed(1)
          axesY.appendChild(text)
        }
      }
    }
  }

  draw() {}
}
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.id = config.id\n    svg.classList.add('chart', config.type)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n\n    // Add grids if enabled (default true)\n    if (config.options?.grids !== false) {\n      const grids = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      grids.classList.add('grids')\n      \n      // Position grids based on axes\n      if (config.options?.axes !== false) {\n        grids.setAttribute('transform', 'translate(10, 0)')\n      }\n      \n      this.svg.appendChild(grids)\n\n      // Add grid lines based on axes configuration\n      if (config.options?.axes !== false) {\n        // Add grid-x lines (vertical lines aligned with x-axis labels)\n        if (config.data?.labels) {\n          const chartWidth = 90\n          const chartHeight = 60\n          config.data.labels.forEach((label, index) => {\n            const gridX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n            gridX.classList.add('grid', 'grid-x', `grid-x-${index}`)\n            const x = (index / (config.data.labels.length - 1)) * chartWidth\n            gridX.setAttribute('x1', x.toString())\n            gridX.setAttribute('y1', '0')\n            gridX.setAttribute('x2', x.toString())\n            gridX.setAttribute('y2', chartHeight.toString())\n            gridX.setAttribute('stroke', 'gray')\n            gridX.setAttribute('stroke-width', '0.1')\n            grids.appendChild(gridX)\n          })\n        }\n\n        // Add grid-y lines (horizontal lines aligned with y-axis labels)\n        if (config.data?.datasets) {\n          const chartWidth = 90\n          const chartHeight = 60\n          // Create 6 grid lines corresponding to y-axis labels\n          for (let i = 0; i < 6; i++) {\n            const gridY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n            gridY.classList.add('grid', 'grid-y', `grid-y-${i}`)\n            const y = chartHeight - (i / 5) * chartHeight\n            gridY.setAttribute('x1', '0')\n            gridY.setAttribute('y1', y.toString())\n            gridY.setAttribute('x2', chartWidth.toString())\n            gridY.setAttribute('y2', y.toString())\n            gridY.setAttribute('stroke', 'gray')\n            gridY.setAttribute('stroke-width', '0.1')\n            grids.appendChild(gridY)\n          }\n        }\n      }\n    }\n\n    // Add axes if enabled\n    if (config.options?.axes !== false) {\n      // Create axes-x group\n      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesX.classList.add('axes', 'axes-x')\n      axesX.setAttribute('transform', 'translate(0, 60)')\n      this.svg.appendChild(axesX)\n\n      // Create axis-x line\n      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisX.classList.add('axis', 'axis-x')\n      axisX.setAttribute('x1', '10')\n      axisX.setAttribute('y1', '0')\n      axisX.setAttribute('x2', '100')\n      axisX.setAttribute('y2', '0')\n      axisX.setAttribute('stroke', 'gray')\n      axesX.appendChild(axisX)\n\n      // Add axis-x labels\n      if (config.data?.labels) {\n        const chartWidth = 90\n        config.data.labels.forEach((label, index) => {\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${index}`)\n          const x = 10 + (index / (config.data.labels.length - 1)) * chartWidth\n          text.setAttribute('x', x.toString())\n          text.setAttribute('y', '5')\n          text.setAttribute('text-anchor', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = label\n          axesX.appendChild(text)\n        })\n      }\n\n      // Create axes-y group\n      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesY.classList.add('axes', 'axes-y')\n      axesY.setAttribute('transform', 'translate(10, 0)')\n      this.svg.appendChild(axesY)\n\n      // Create axis-y line\n      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisY.classList.add('axis', 'axis-y')\n      axisY.setAttribute('x1', '0')\n      axisY.setAttribute('y1', '0')\n      axisY.setAttribute('x2', '0')\n      axisY.setAttribute('y2', '60')\n      axisY.setAttribute('stroke', 'gray')\n      axesY.appendChild(axisY)\n\n      // Add axis-y labels\n      if (config.data?.datasets) {\n        // Get all values to calculate min/max\n        const allValues = []\n        config.data.datasets.forEach(dataset => {\n          allValues.push(...dataset.data)\n        })\n        const minValue = Math.min(...allValues)\n        const maxValue = Math.max(...allValues)\n        const chartHeight = 60\n\n        // Create 6 labels from min to max\n        for (let i = 0; i < 6; i++) {\n          const value = minValue + (maxValue - minValue) * (i / 5)\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${i}`)\n          text.setAttribute('x', '-3')\n          const y = chartHeight - (i / 5) * chartHeight\n          text.setAttribute('y', y.toString())\n          text.setAttribute('text-anchor', 'end')\n          text.setAttribute('dominant-baseline', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = value.toFixed(1)\n          axesY.appendChild(text)\n        }\n      }\n    }\n  }\n\n  draw() {}\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  draw() {\n    // Create datasets group\n    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasets.classList.add('datasets')\n    \n    // Position datasets based on axes\n    if (this.config.options?.axes !== false) {\n      datasets.setAttribute('transform', 'translate(10, 0)')\n    }\n    \n    this.svg.appendChild(datasets)\n\n    // Get all values to calculate min/max\n    const allValues = []\n    this.config.data.datasets.forEach(dataset => {\n      allValues.push(...dataset.data)\n    })\n    const minValue = Math.min(...allValues)\n    const maxValue = Math.max(...allValues)\n\n    // Colors for each line\n    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n\n    // Calculate dimensions based on axes\n    const chartWidth = this.config.options?.axes !== false ? 90 : 100\n    const chartHeight = this.config.options?.axes !== false ? 60 : 70\n\n    // Draw each dataset\n    this.config.data.datasets.forEach((dataset, index) => {\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.classList.add('dataset', `dataset-${index}`)\n      \n      // Calculate points\n      const points = dataset.data.map((value, pointIndex) => {\n        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n        return `${x},${y}`\n      }).join(' ')\n\n      polyline.setAttribute('points', points)\n      polyline.style.stroke = colors[index % colors.length]\n      \n      datasets.appendChild(polyline)\n    })\n  }\n}\n```"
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
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.svg.classList.add('chart')\n      chart.draw()\n      root.appendChild(chart.svg)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/Chart.js`, when `options.legends` is true or not defined:\n- append g element (class `legends`) on the top of `svg`\n- append g element (class `legend legend-{index}`) in `.legends`\n- append circle (color is the same as `.dataset` line color) and text (content `dataset.label`) in each `.legend`\n\nIn `common/Chart.js` and `common/LineChart.js`, when `options.legends` is true or not defined:\n- reduce `.datasets` lines height\n- reduce `.axes-y` axis-y height, update axis-y labels position\n- and make `.legends`, `.datasets`, `.axes-x` and `.axes-y` fill the entire `svg` space\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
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
    svg.id = config.id
    svg.classList.add('chart', config.type)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg

    // Calculate dimensions based on legends
    const legendsEnabled = config.options?.legends !== false
    const axesEnabled = config.options?.axes !== false
    
    const legendsHeight = legendsEnabled ? 10 : 0
    const chartStartY = legendsHeight
    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight
    const axesYOffset = chartStartY + chartHeight

    // Add legends if enabled (default true)
    if (legendsEnabled) {
      const legends = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      legends.classList.add('legends')
      legends.setAttribute('transform', 'translate(10, 0)')
      this.svg.appendChild(legends)

      // Add legend items for each dataset
      if (config.data?.datasets) {
        const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']
        
        config.data.datasets.forEach((dataset, index) => {
          const legend = document.createElementNS('http://www.w3.org/2000/svg', 'g')
          legend.classList.add('legend', `legend-${index}`)
          
          const xOffset = index * 20
          legend.setAttribute('transform', `translate(${xOffset}, 5)`)
          
          // Add circle
          const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
          circle.setAttribute('cx', '0')
          circle.setAttribute('cy', '0')
          circle.setAttribute('r', '1')
          circle.setAttribute('fill', colors[index % colors.length])
          legend.appendChild(circle)
          
          // Add text
          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          text.setAttribute('x', '2')
          text.setAttribute('y', '0.5')
          text.setAttribute('font-size', '2')
          text.setAttribute('fill', 'black')
          text.textContent = dataset.label || `Dataset ${index + 1}`
          legend.appendChild(text)
          
          legends.appendChild(legend)
        })
      }
    }

    // Add grids if enabled (default true)
    if (config.options?.grids !== false) {
      const grids = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      grids.classList.add('grids')
      
      // Position grids based on axes
      if (config.options?.axes !== false) {
        grids.setAttribute('transform', `translate(10, ${chartStartY})`)
      }
      
      this.svg.appendChild(grids)

      // Add grid lines based on axes configuration
      if (config.options?.axes !== false) {
        // Add grid-x lines (vertical lines aligned with x-axis labels)
        if (config.data?.labels) {
          const chartWidth = 90
          config.data.labels.forEach((label, index) => {
            const gridX = document.createElementNS('http://www.w3.org/2000/svg', 'line')
            gridX.classList.add('grid', 'grid-x', `grid-x-${index}`)
            const x = (index / (config.data.labels.length - 1)) * chartWidth
            gridX.setAttribute('x1', x.toString())
            gridX.setAttribute('y1', '0')
            gridX.setAttribute('x2', x.toString())
            gridX.setAttribute('y2', chartHeight.toString())
            gridX.setAttribute('stroke', 'gray')
            gridX.setAttribute('stroke-width', '0.1')
            grids.appendChild(gridX)
          })
        }

        // Add grid-y lines (horizontal lines aligned with y-axis labels)
        if (config.data?.datasets) {
          const chartWidth = 90
          // Create 6 grid lines corresponding to y-axis labels
          for (let i = 0; i < 6; i++) {
            const gridY = document.createElementNS('http://www.w3.org/2000/svg', 'line')
            gridY.classList.add('grid', 'grid-y', `grid-y-${i}`)
            const y = chartHeight - (i / 5) * chartHeight
            gridY.setAttribute('x1', '0')
            gridY.setAttribute('y1', y.toString())
            gridY.setAttribute('x2', chartWidth.toString())
            gridY.setAttribute('y2', y.toString())
            gridY.setAttribute('stroke', 'gray')
            gridY.setAttribute('stroke-width', '0.1')
            grids.appendChild(gridY)
          }
        }
      }
    }

    // Add axes if enabled
    if (config.options?.axes !== false) {
      // Create axes-x group
      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      axesX.classList.add('axes', 'axes-x')
      axesX.setAttribute('transform', `translate(0, ${axesYOffset})`)
      this.svg.appendChild(axesX)

      // Create axis-x line
      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      axisX.classList.add('axis', 'axis-x')
      axisX.setAttribute('x1', '10')
      axisX.setAttribute('y1', '0')
      axisX.setAttribute('x2', '100')
      axisX.setAttribute('y2', '0')
      axisX.setAttribute('stroke', 'gray')
      axesX.appendChild(axisX)

      // Add axis-x labels
      if (config.data?.labels) {
        const chartWidth = 90
        config.data.labels.forEach((label, index) => {
          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          text.classList.add('label', `label-${index}`)
          const x = 10 + (index / (config.data.labels.length - 1)) * chartWidth
          text.setAttribute('x', x.toString())
          text.setAttribute('y', '5')
          text.setAttribute('text-anchor', 'middle')
          text.setAttribute('fill', 'black')
          text.textContent = label
          axesX.appendChild(text)
        })
      }

      // Create axes-y group
      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      axesY.classList.add('axes', 'axes-y')
      axesY.setAttribute('transform', `translate(10, ${chartStartY})`)
      this.svg.appendChild(axesY)

      // Create axis-y line
      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      axisY.classList.add('axis', 'axis-y')
      axisY.setAttribute('x1', '0')
      axisY.setAttribute('y1', '0')
      axisY.setAttribute('x2', '0')
      axisY.setAttribute('y2', chartHeight.toString())
      axisY.setAttribute('stroke', 'gray')
      axesY.appendChild(axisY)

      // Add axis-y labels
      if (config.data?.datasets) {
        // Get all values to calculate min/max
        const allValues = []
        config.data.datasets.forEach(dataset => {
          allValues.push(...dataset.data)
        })
        const minValue = Math.min(...allValues)
        const maxValue = Math.max(...allValues)

        // Create 6 labels from min to max
        for (let i = 0; i < 6; i++) {
          const value = minValue + (maxValue - minValue) * (i / 5)
          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          text.classList.add('label', `label-${i}`)
          text.setAttribute('x', '-3')
          const y = chartHeight - (i / 5) * chartHeight
          text.setAttribute('y', y.toString())
          text.setAttribute('text-anchor', 'end')
          text.setAttribute('dominant-baseline', 'middle')
          text.setAttribute('fill', 'black')
          text.textContent = value.toFixed(1)
          axesY.appendChild(text)
        }
      }
    }
  }

  draw() {}
}
```

```common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  draw() {
    // Create datasets group
    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasets.classList.add('datasets')
    
    // Calculate dimensions based on legends and axes
    const legendsEnabled = this.config.options?.legends !== false
    const axesEnabled = this.config.options?.axes !== false
    
    const legendsHeight = legendsEnabled ? 10 : 0
    const chartStartY = legendsHeight
    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight
    
    // Position datasets based on axes
    if (axesEnabled) {
      datasets.setAttribute('transform', `translate(10, ${chartStartY})`)
    } else {
      datasets.setAttribute('transform', `translate(0, ${chartStartY})`)
    }
    
    this.svg.appendChild(datasets)

    // Get all values to calculate min/max
    const allValues = []
    this.config.data.datasets.forEach(dataset => {
      allValues.push(...dataset.data)
    })
    const minValue = Math.min(...allValues)
    const maxValue = Math.max(...allValues)

    // Colors for each line
    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']

    // Calculate dimensions based on axes
    const chartWidth = axesEnabled ? 90 : 100

    // Draw each dataset
    this.config.data.datasets.forEach((dataset, index) => {
      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.classList.add('dataset', `dataset-${index}`)
      
      // Calculate points
      const points = dataset.data.map((value, pointIndex) => {
        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
        return `${x},${y}`
      }).join(' ')

      polyline.setAttribute('points', points)
      polyline.style.stroke = colors[index % colors.length]
      
      datasets.appendChild(polyline)
    })
  }
}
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.id = config.id\n    svg.classList.add('chart', config.type)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n\n    // Calculate dimensions based on legends\n    const legendsEnabled = config.options?.legends !== false\n    const axesEnabled = config.options?.axes !== false\n    \n    const legendsHeight = legendsEnabled ? 10 : 0\n    const chartStartY = legendsHeight\n    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight\n    const axesYOffset = chartStartY + chartHeight\n\n    // Add legends if enabled (default true)\n    if (legendsEnabled) {\n      const legends = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      legends.classList.add('legends')\n      legends.setAttribute('transform', 'translate(10, 0)')\n      this.svg.appendChild(legends)\n\n      // Add legend items for each dataset\n      if (config.data?.datasets) {\n        const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n        \n        config.data.datasets.forEach((dataset, index) => {\n          const legend = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n          legend.classList.add('legend', `legend-${index}`)\n          \n          const xOffset = index * 20\n          legend.setAttribute('transform', `translate(${xOffset}, 5)`)\n          \n          // Add circle\n          const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n          circle.setAttribute('cx', '0')\n          circle.setAttribute('cy', '0')\n          circle.setAttribute('r', '1')\n          circle.setAttribute('fill', colors[index % colors.length])\n          legend.appendChild(circle)\n          \n          // Add text\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.setAttribute('x', '2')\n          text.setAttribute('y', '0.5')\n          text.setAttribute('font-size', '2')\n          text.setAttribute('fill', 'black')\n          text.textContent = dataset.label || `Dataset ${index + 1}`\n          legend.appendChild(text)\n          \n          legends.appendChild(legend)\n        })\n      }\n    }\n\n    // Add grids if enabled (default true)\n    if (config.options?.grids !== false) {\n      const grids = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      grids.classList.add('grids')\n      \n      // Position grids based on axes\n      if (config.options?.axes !== false) {\n        grids.setAttribute('transform', `translate(10, ${chartStartY})`)\n      }\n      \n      this.svg.appendChild(grids)\n\n      // Add grid lines based on axes configuration\n      if (config.options?.axes !== false) {\n        // Add grid-x lines (vertical lines aligned with x-axis labels)\n        if (config.data?.labels) {\n          const chartWidth = 90\n          config.data.labels.forEach((label, index) => {\n            const gridX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n            gridX.classList.add('grid', 'grid-x', `grid-x-${index}`)\n            const x = (index / (config.data.labels.length - 1)) * chartWidth\n            gridX.setAttribute('x1', x.toString())\n            gridX.setAttribute('y1', '0')\n            gridX.setAttribute('x2', x.toString())\n            gridX.setAttribute('y2', chartHeight.toString())\n            gridX.setAttribute('stroke', 'gray')\n            gridX.setAttribute('stroke-width', '0.1')\n            grids.appendChild(gridX)\n          })\n        }\n\n        // Add grid-y lines (horizontal lines aligned with y-axis labels)\n        if (config.data?.datasets) {\n          const chartWidth = 90\n          // Create 6 grid lines corresponding to y-axis labels\n          for (let i = 0; i < 6; i++) {\n            const gridY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n            gridY.classList.add('grid', 'grid-y', `grid-y-${i}`)\n            const y = chartHeight - (i / 5) * chartHeight\n            gridY.setAttribute('x1', '0')\n            gridY.setAttribute('y1', y.toString())\n            gridY.setAttribute('x2', chartWidth.toString())\n            gridY.setAttribute('y2', y.toString())\n            gridY.setAttribute('stroke', 'gray')\n            gridY.setAttribute('stroke-width', '0.1')\n            grids.appendChild(gridY)\n          }\n        }\n      }\n    }\n\n    // Add axes if enabled\n    if (config.options?.axes !== false) {\n      // Create axes-x group\n      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesX.classList.add('axes', 'axes-x')\n      axesX.setAttribute('transform', `translate(0, ${axesYOffset})`)\n      this.svg.appendChild(axesX)\n\n      // Create axis-x line\n      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisX.classList.add('axis', 'axis-x')\n      axisX.setAttribute('x1', '10')\n      axisX.setAttribute('y1', '0')\n      axisX.setAttribute('x2', '100')\n      axisX.setAttribute('y2', '0')\n      axisX.setAttribute('stroke', 'gray')\n      axesX.appendChild(axisX)\n\n      // Add axis-x labels\n      if (config.data?.labels) {\n        const chartWidth = 90\n        config.data.labels.forEach((label, index) => {\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${index}`)\n          const x = 10 + (index / (config.data.labels.length - 1)) * chartWidth\n          text.setAttribute('x', x.toString())\n          text.setAttribute('y', '5')\n          text.setAttribute('text-anchor', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = label\n          axesX.appendChild(text)\n        })\n      }\n\n      // Create axes-y group\n      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesY.classList.add('axes', 'axes-y')\n      axesY.setAttribute('transform', `translate(10, ${chartStartY})`)\n      this.svg.appendChild(axesY)\n\n      // Create axis-y line\n      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisY.classList.add('axis', 'axis-y')\n      axisY.setAttribute('x1', '0')\n      axisY.setAttribute('y1', '0')\n      axisY.setAttribute('x2', '0')\n      axisY.setAttribute('y2', chartHeight.toString())\n      axisY.setAttribute('stroke', 'gray')\n      axesY.appendChild(axisY)\n\n      // Add axis-y labels\n      if (config.data?.datasets) {\n        // Get all values to calculate min/max\n        const allValues = []\n        config.data.datasets.forEach(dataset => {\n          allValues.push(...dataset.data)\n        })\n        const minValue = Math.min(...allValues)\n        const maxValue = Math.max(...allValues)\n\n        // Create 6 labels from min to max\n        for (let i = 0; i < 6; i++) {\n          const value = minValue + (maxValue - minValue) * (i / 5)\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${i}`)\n          text.setAttribute('x', '-3')\n          const y = chartHeight - (i / 5) * chartHeight\n          text.setAttribute('y', y.toString())\n          text.setAttribute('text-anchor', 'end')\n          text.setAttribute('dominant-baseline', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = value.toFixed(1)\n          axesY.appendChild(text)\n        }\n      }\n    }\n  }\n\n  draw() {}\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  draw() {\n    // Create datasets group\n    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasets.classList.add('datasets')\n    \n    // Calculate dimensions based on legends and axes\n    const legendsEnabled = this.config.options?.legends !== false\n    const axesEnabled = this.config.options?.axes !== false\n    \n    const legendsHeight = legendsEnabled ? 10 : 0\n    const chartStartY = legendsHeight\n    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight\n    \n    // Position datasets based on axes\n    if (axesEnabled) {\n      datasets.setAttribute('transform', `translate(10, ${chartStartY})`)\n    } else {\n      datasets.setAttribute('transform', `translate(0, ${chartStartY})`)\n    }\n    \n    this.svg.appendChild(datasets)\n\n    // Get all values to calculate min/max\n    const allValues = []\n    this.config.data.datasets.forEach(dataset => {\n      allValues.push(...dataset.data)\n    })\n    const minValue = Math.min(...allValues)\n    const maxValue = Math.max(...allValues)\n\n    // Colors for each line\n    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n\n    // Calculate dimensions based on axes\n    const chartWidth = axesEnabled ? 90 : 100\n\n    // Draw each dataset\n    this.config.data.datasets.forEach((dataset, index) => {\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.classList.add('dataset', `dataset-${index}`)\n      \n      // Calculate points\n      const points = dataset.data.map((value, pointIndex) => {\n        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n        return `${x},${y}`\n      }).join(' ')\n\n      polyline.setAttribute('points', points)\n      polyline.style.stroke = colors[index % colors.length]\n      \n      datasets.appendChild(polyline)\n    })\n  }\n}\n```"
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
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.svg.classList.add('chart')\n      chart.draw()\n      root.appendChild(chart.svg)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/LineChart.js`, when `options.pointStyle` is `circle` or `rect`:\n- append g element (class `points points-{index}`) inside `svg` for each `dataset`\n- append points (each class `point point-{index}`, shape is `options.pointStyle`) inside `.points` for each item of `dataset.data`\n- each point covers the `.dataset` line, distributes from left to right\n- each point color is the same as `.dataset` line color\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  draw() {
    // Create datasets group
    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasets.classList.add('datasets')
    
    // Calculate dimensions based on legends and axes
    const legendsEnabled = this.config.options?.legends !== false
    const axesEnabled = this.config.options?.axes !== false
    
    const legendsHeight = legendsEnabled ? 10 : 0
    const chartStartY = legendsHeight
    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight
    
    // Position datasets based on axes
    if (axesEnabled) {
      datasets.setAttribute('transform', `translate(10, ${chartStartY})`)
    } else {
      datasets.setAttribute('transform', `translate(0, ${chartStartY})`)
    }
    
    this.svg.appendChild(datasets)

    // Get all values to calculate min/max
    const allValues = []
    this.config.data.datasets.forEach(dataset => {
      allValues.push(...dataset.data)
    })
    const minValue = Math.min(...allValues)
    const maxValue = Math.max(...allValues)

    // Colors for each line
    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']

    // Calculate dimensions based on axes
    const chartWidth = axesEnabled ? 90 : 100

    // Draw each dataset
    this.config.data.datasets.forEach((dataset, index) => {
      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.classList.add('dataset', `dataset-${index}`)
      
      // Calculate points
      const points = dataset.data.map((value, pointIndex) => {
        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
        return `${x},${y}`
      }).join(' ')

      polyline.setAttribute('points', points)
      polyline.style.stroke = colors[index % colors.length]
      
      datasets.appendChild(polyline)

      // Add points if pointStyle is specified
      if (this.config.options?.pointStyle === 'circle' || this.config.options?.pointStyle === 'rect') {
        const pointsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
        pointsGroup.classList.add('points', `points-${index}`)
        
        // Position points group based on axes
        if (axesEnabled) {
          pointsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)
        } else {
          pointsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)
        }
        
        this.svg.appendChild(pointsGroup)

        // Add individual points
        dataset.data.forEach((value, pointIndex) => {
          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
          
          let point
          if (this.config.options.pointStyle === 'circle') {
            point = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
            point.setAttribute('cx', x.toString())
            point.setAttribute('cy', y.toString())
            point.setAttribute('r', '0.5')
          } else if (this.config.options.pointStyle === 'rect') {
            point = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
            point.setAttribute('x', (x - 0.5).toString())
            point.setAttribute('y', (y - 0.5).toString())
            point.setAttribute('width', '1')
            point.setAttribute('height', '1')
          }
          
          point.classList.add('point', `point-${pointIndex}`)
          point.setAttribute('fill', colors[index % colors.length])
          
          pointsGroup.appendChild(point)
        })
      }
    })
  }
}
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.id = config.id\n    svg.classList.add('chart', config.type)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n\n    // Calculate dimensions based on legends\n    const legendsEnabled = config.options?.legends !== false\n    const axesEnabled = config.options?.axes !== false\n    \n    const legendsHeight = legendsEnabled ? 10 : 0\n    const chartStartY = legendsHeight\n    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight\n    const axesYOffset = chartStartY + chartHeight\n\n    // Add legends if enabled (default true)\n    if (legendsEnabled) {\n      const legends = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      legends.classList.add('legends')\n      legends.setAttribute('transform', 'translate(10, 0)')\n      this.svg.appendChild(legends)\n\n      // Add legend items for each dataset\n      if (config.data?.datasets) {\n        const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n        \n        config.data.datasets.forEach((dataset, index) => {\n          const legend = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n          legend.classList.add('legend', `legend-${index}`)\n          \n          const xOffset = index * 20\n          legend.setAttribute('transform', `translate(${xOffset}, 5)`)\n          \n          // Add circle\n          const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n          circle.setAttribute('cx', '0')\n          circle.setAttribute('cy', '0')\n          circle.setAttribute('r', '1')\n          circle.setAttribute('fill', colors[index % colors.length])\n          legend.appendChild(circle)\n          \n          // Add text\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.setAttribute('x', '2')\n          text.setAttribute('y', '0.5')\n          text.setAttribute('font-size', '2')\n          text.setAttribute('fill', 'black')\n          text.textContent = dataset.label || `Dataset ${index + 1}`\n          legend.appendChild(text)\n          \n          legends.appendChild(legend)\n        })\n      }\n    }\n\n    // Add grids if enabled (default true)\n    if (config.options?.grids !== false) {\n      const grids = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      grids.classList.add('grids')\n      \n      // Position grids based on axes\n      if (config.options?.axes !== false) {\n        grids.setAttribute('transform', `translate(10, ${chartStartY})`)\n      }\n      \n      this.svg.appendChild(grids)\n\n      // Add grid lines based on axes configuration\n      if (config.options?.axes !== false) {\n        // Add grid-x lines (vertical lines aligned with x-axis labels)\n        if (config.data?.labels) {\n          const chartWidth = 90\n          config.data.labels.forEach((label, index) => {\n            const gridX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n            gridX.classList.add('grid', 'grid-x', `grid-x-${index}`)\n            const x = (index / (config.data.labels.length - 1)) * chartWidth\n            gridX.setAttribute('x1', x.toString())\n            gridX.setAttribute('y1', '0')\n            gridX.setAttribute('x2', x.toString())\n            gridX.setAttribute('y2', chartHeight.toString())\n            gridX.setAttribute('stroke', 'gray')\n            gridX.setAttribute('stroke-width', '0.1')\n            grids.appendChild(gridX)\n          })\n        }\n\n        // Add grid-y lines (horizontal lines aligned with y-axis labels)\n        if (config.data?.datasets) {\n          const chartWidth = 90\n          // Create 6 grid lines corresponding to y-axis labels\n          for (let i = 0; i < 6; i++) {\n            const gridY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n            gridY.classList.add('grid', 'grid-y', `grid-y-${i}`)\n            const y = chartHeight - (i / 5) * chartHeight\n            gridY.setAttribute('x1', '0')\n            gridY.setAttribute('y1', y.toString())\n            gridY.setAttribute('x2', chartWidth.toString())\n            gridY.setAttribute('y2', y.toString())\n            gridY.setAttribute('stroke', 'gray')\n            gridY.setAttribute('stroke-width', '0.1')\n            grids.appendChild(gridY)\n          }\n        }\n      }\n    }\n\n    // Add axes if enabled\n    if (config.options?.axes !== false) {\n      // Create axes-x group\n      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesX.classList.add('axes', 'axes-x')\n      axesX.setAttribute('transform', `translate(0, ${axesYOffset})`)\n      this.svg.appendChild(axesX)\n\n      // Create axis-x line\n      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisX.classList.add('axis', 'axis-x')\n      axisX.setAttribute('x1', '10')\n      axisX.setAttribute('y1', '0')\n      axisX.setAttribute('x2', '100')\n      axisX.setAttribute('y2', '0')\n      axisX.setAttribute('stroke', 'gray')\n      axesX.appendChild(axisX)\n\n      // Add axis-x labels\n      if (config.data?.labels) {\n        const chartWidth = 90\n        config.data.labels.forEach((label, index) => {\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${index}`)\n          const x = 10 + (index / (config.data.labels.length - 1)) * chartWidth\n          text.setAttribute('x', x.toString())\n          text.setAttribute('y', '5')\n          text.setAttribute('text-anchor', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = label\n          axesX.appendChild(text)\n        })\n      }\n\n      // Create axes-y group\n      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesY.classList.add('axes', 'axes-y')\n      axesY.setAttribute('transform', `translate(10, ${chartStartY})`)\n      this.svg.appendChild(axesY)\n\n      // Create axis-y line\n      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisY.classList.add('axis', 'axis-y')\n      axisY.setAttribute('x1', '0')\n      axisY.setAttribute('y1', '0')\n      axisY.setAttribute('x2', '0')\n      axisY.setAttribute('y2', chartHeight.toString())\n      axisY.setAttribute('stroke', 'gray')\n      axesY.appendChild(axisY)\n\n      // Add axis-y labels\n      if (config.data?.datasets) {\n        // Get all values to calculate min/max\n        const allValues = []\n        config.data.datasets.forEach(dataset => {\n          allValues.push(...dataset.data)\n        })\n        const minValue = Math.min(...allValues)\n        const maxValue = Math.max(...allValues)\n\n        // Create 6 labels from min to max\n        for (let i = 0; i < 6; i++) {\n          const value = minValue + (maxValue - minValue) * (i / 5)\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${i}`)\n          text.setAttribute('x', '-3')\n          const y = chartHeight - (i / 5) * chartHeight\n          text.setAttribute('y', y.toString())\n          text.setAttribute('text-anchor', 'end')\n          text.setAttribute('dominant-baseline', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = value.toFixed(1)\n          axesY.appendChild(text)\n        }\n      }\n    }\n  }\n\n  draw() {}\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  draw() {\n    // Create datasets group\n    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasets.classList.add('datasets')\n    \n    // Calculate dimensions based on legends and axes\n    const legendsEnabled = this.config.options?.legends !== false\n    const axesEnabled = this.config.options?.axes !== false\n    \n    const legendsHeight = legendsEnabled ? 10 : 0\n    const chartStartY = legendsHeight\n    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight\n    \n    // Position datasets based on axes\n    if (axesEnabled) {\n      datasets.setAttribute('transform', `translate(10, ${chartStartY})`)\n    } else {\n      datasets.setAttribute('transform', `translate(0, ${chartStartY})`)\n    }\n    \n    this.svg.appendChild(datasets)\n\n    // Get all values to calculate min/max\n    const allValues = []\n    this.config.data.datasets.forEach(dataset => {\n      allValues.push(...dataset.data)\n    })\n    const minValue = Math.min(...allValues)\n    const maxValue = Math.max(...allValues)\n\n    // Colors for each line\n    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n\n    // Calculate dimensions based on axes\n    const chartWidth = axesEnabled ? 90 : 100\n\n    // Draw each dataset\n    this.config.data.datasets.forEach((dataset, index) => {\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.classList.add('dataset', `dataset-${index}`)\n      \n      // Calculate points\n      const points = dataset.data.map((value, pointIndex) => {\n        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n        return `${x},${y}`\n      }).join(' ')\n\n      polyline.setAttribute('points', points)\n      polyline.style.stroke = colors[index % colors.length]\n      \n      datasets.appendChild(polyline)\n\n      // Add points if pointStyle is specified\n      if (this.config.options?.pointStyle === 'circle' || this.config.options?.pointStyle === 'rect') {\n        const pointsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n        pointsGroup.classList.add('points', `points-${index}`)\n        \n        // Position points group based on axes\n        if (axesEnabled) {\n          pointsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)\n        } else {\n          pointsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)\n        }\n        \n        this.svg.appendChild(pointsGroup)\n\n        // Add individual points\n        dataset.data.forEach((value, pointIndex) => {\n          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n          \n          let point\n          if (this.config.options.pointStyle === 'circle') {\n            point = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n            point.setAttribute('cx', x.toString())\n            point.setAttribute('cy', y.toString())\n            point.setAttribute('r', '0.5')\n          } else if (this.config.options.pointStyle === 'rect') {\n            point = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n            point.setAttribute('x', (x - 0.5).toString())\n            point.setAttribute('y', (y - 0.5).toString())\n            point.setAttribute('width', '1')\n            point.setAttribute('height', '1')\n          }\n          \n          point.classList.add('point', `point-${pointIndex}`)\n          point.setAttribute('fill', colors[index % colors.length])\n          \n          pointsGroup.appendChild(point)\n        })\n      }\n    })\n  }\n}\n```"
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
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.svg.classList.add('chart')\n      chart.draw()\n      root.appendChild(chart.svg)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/LineChart.js`, when `options.dataLabels` is true:\n- append g element (class `dataLabels dataLabels-{index}`) inside `svg` for each `dataset`\n- append data labels (each class `dataLabel dataLabel-{index}`) inside `.dataLabels` for each item of `dataset.data`\n- each dataLabel is above the `.dataset` line, distributes from left to right\n- each dataLabel color is the same as `.dataset` line color\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  draw() {
    // Create datasets group
    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasets.classList.add('datasets')
    
    // Calculate dimensions based on legends and axes
    const legendsEnabled = this.config.options?.legends !== false
    const axesEnabled = this.config.options?.axes !== false
    
    const legendsHeight = legendsEnabled ? 10 : 0
    const chartStartY = legendsHeight
    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight
    
    // Position datasets based on axes
    if (axesEnabled) {
      datasets.setAttribute('transform', `translate(10, ${chartStartY})`)
    } else {
      datasets.setAttribute('transform', `translate(0, ${chartStartY})`)
    }
    
    this.svg.appendChild(datasets)

    // Get all values to calculate min/max
    const allValues = []
    this.config.data.datasets.forEach(dataset => {
      allValues.push(...dataset.data)
    })
    const minValue = Math.min(...allValues)
    const maxValue = Math.max(...allValues)

    // Colors for each line
    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']

    // Calculate dimensions based on axes
    const chartWidth = axesEnabled ? 90 : 100

    // Draw each dataset
    this.config.data.datasets.forEach((dataset, index) => {
      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.classList.add('dataset', `dataset-${index}`)
      
      // Calculate points
      const points = dataset.data.map((value, pointIndex) => {
        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
        return `${x},${y}`
      }).join(' ')

      polyline.setAttribute('points', points)
      polyline.style.stroke = colors[index % colors.length]
      
      datasets.appendChild(polyline)

      // Add points if pointStyle is specified
      if (this.config.options?.pointStyle === 'circle' || this.config.options?.pointStyle === 'rect') {
        const pointsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
        pointsGroup.classList.add('points', `points-${index}`)
        
        // Position points group based on axes
        if (axesEnabled) {
          pointsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)
        } else {
          pointsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)
        }
        
        this.svg.appendChild(pointsGroup)

        // Add individual points
        dataset.data.forEach((value, pointIndex) => {
          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
          
          let point
          if (this.config.options.pointStyle === 'circle') {
            point = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
            point.setAttribute('cx', x.toString())
            point.setAttribute('cy', y.toString())
            point.setAttribute('r', '0.5')
          } else if (this.config.options.pointStyle === 'rect') {
            point = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
            point.setAttribute('x', (x - 0.5).toString())
            point.setAttribute('y', (y - 0.5).toString())
            point.setAttribute('width', '1')
            point.setAttribute('height', '1')
          }
          
          point.classList.add('point', `point-${pointIndex}`)
          point.setAttribute('fill', colors[index % colors.length])
          
          pointsGroup.appendChild(point)
        })
      }

      // Add data labels if enabled
      if (this.config.options?.dataLabels === true) {
        const dataLabelsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
        dataLabelsGroup.classList.add('dataLabels', `dataLabels-${index}`)
        
        // Position data labels group based on axes
        if (axesEnabled) {
          dataLabelsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)
        } else {
          dataLabelsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)
        }
        
        this.svg.appendChild(dataLabelsGroup)

        // Add individual data labels
        dataset.data.forEach((value, pointIndex) => {
          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
          
          const dataLabel = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          dataLabel.classList.add('dataLabel', `dataLabel-${pointIndex}`)
          dataLabel.setAttribute('x', x.toString())
          dataLabel.setAttribute('y', (y - 2).toString())
          dataLabel.setAttribute('text-anchor', 'middle')
          dataLabel.setAttribute('fill', colors[index % colors.length])
          dataLabel.setAttribute('font-size', '2')
          dataLabel.textContent = value.toString()
          
          dataLabelsGroup.appendChild(dataLabel)
        })
      }
    })
  }
}
```
# task-10 1st Attempt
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.id = config.id\n    svg.classList.add('chart', config.type)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n\n    // Calculate dimensions based on legends\n    const legendsEnabled = config.options?.legends !== false\n    const axesEnabled = config.options?.axes !== false\n    \n    const legendsHeight = legendsEnabled ? 10 : 0\n    const chartStartY = legendsHeight\n    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight\n    const axesYOffset = chartStartY + chartHeight\n\n    // Add legends if enabled (default true)\n    if (legendsEnabled) {\n      const legends = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      legends.classList.add('legends')\n      legends.setAttribute('transform', 'translate(10, 0)')\n      this.svg.appendChild(legends)\n\n      // Add legend items for each dataset\n      if (config.data?.datasets) {\n        const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n        \n        config.data.datasets.forEach((dataset, index) => {\n          const legend = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n          legend.classList.add('legend', `legend-${index}`)\n          \n          const xOffset = index * 20\n          legend.setAttribute('transform', `translate(${xOffset}, 5)`)\n          \n          // Add circle\n          const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n          circle.setAttribute('cx', '0')\n          circle.setAttribute('cy', '0')\n          circle.setAttribute('r', '1')\n          circle.setAttribute('fill', colors[index % colors.length])\n          legend.appendChild(circle)\n          \n          // Add text\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.setAttribute('x', '2')\n          text.setAttribute('y', '0.5')\n          text.setAttribute('font-size', '2')\n          text.setAttribute('fill', 'black')\n          text.textContent = dataset.label || `Dataset ${index + 1}`\n          legend.appendChild(text)\n          \n          legends.appendChild(legend)\n        })\n      }\n    }\n\n    // Add grids if enabled (default true)\n    if (config.options?.grids !== false) {\n      const grids = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      grids.classList.add('grids')\n      \n      // Position grids based on axes\n      if (config.options?.axes !== false) {\n        grids.setAttribute('transform', `translate(10, ${chartStartY})`)\n      }\n      \n      this.svg.appendChild(grids)\n\n      // Add grid lines based on axes configuration\n      if (config.options?.axes !== false) {\n        // Add grid-x lines (vertical lines aligned with x-axis labels)\n        if (config.data?.labels) {\n          const chartWidth = 90\n          config.data.labels.forEach((label, index) => {\n            const gridX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n            gridX.classList.add('grid', 'grid-x', `grid-x-${index}`)\n            const x = (index / (config.data.labels.length - 1)) * chartWidth\n            gridX.setAttribute('x1', x.toString())\n            gridX.setAttribute('y1', '0')\n            gridX.setAttribute('x2', x.toString())\n            gridX.setAttribute('y2', chartHeight.toString())\n            gridX.setAttribute('stroke', 'gray')\n            gridX.setAttribute('stroke-width', '0.1')\n            grids.appendChild(gridX)\n          })\n        }\n\n        // Add grid-y lines (horizontal lines aligned with y-axis labels)\n        if (config.data?.datasets) {\n          const chartWidth = 90\n          // Create 6 grid lines corresponding to y-axis labels\n          for (let i = 0; i < 6; i++) {\n            const gridY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n            gridY.classList.add('grid', 'grid-y', `grid-y-${i}`)\n            const y = chartHeight - (i / 5) * chartHeight\n            gridY.setAttribute('x1', '0')\n            gridY.setAttribute('y1', y.toString())\n            gridY.setAttribute('x2', chartWidth.toString())\n            gridY.setAttribute('y2', y.toString())\n            gridY.setAttribute('stroke', 'gray')\n            gridY.setAttribute('stroke-width', '0.1')\n            grids.appendChild(gridY)\n          }\n        }\n      }\n    }\n\n    // Add axes if enabled\n    if (config.options?.axes !== false) {\n      // Create axes-x group\n      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesX.classList.add('axes', 'axes-x')\n      axesX.setAttribute('transform', `translate(0, ${axesYOffset})`)\n      this.svg.appendChild(axesX)\n\n      // Create axis-x line\n      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisX.classList.add('axis', 'axis-x')\n      axisX.setAttribute('x1', '10')\n      axisX.setAttribute('y1', '0')\n      axisX.setAttribute('x2', '100')\n      axisX.setAttribute('y2', '0')\n      axisX.setAttribute('stroke', 'gray')\n      axesX.appendChild(axisX)\n\n      // Add axis-x labels\n      if (config.data?.labels) {\n        const chartWidth = 90\n        config.data.labels.forEach((label, index) => {\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${index}`)\n          const x = 10 + (index / (config.data.labels.length - 1)) * chartWidth\n          text.setAttribute('x', x.toString())\n          text.setAttribute('y', '5')\n          text.setAttribute('text-anchor', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = label\n          axesX.appendChild(text)\n        })\n      }\n\n      // Create axes-y group\n      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesY.classList.add('axes', 'axes-y')\n      axesY.setAttribute('transform', `translate(10, ${chartStartY})`)\n      this.svg.appendChild(axesY)\n\n      // Create axis-y line\n      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisY.classList.add('axis', 'axis-y')\n      axisY.setAttribute('x1', '0')\n      axisY.setAttribute('y1', '0')\n      axisY.setAttribute('x2', '0')\n      axisY.setAttribute('y2', chartHeight.toString())\n      axisY.setAttribute('stroke', 'gray')\n      axesY.appendChild(axisY)\n\n      // Add axis-y labels\n      if (config.data?.datasets) {\n        // Get all values to calculate min/max\n        const allValues = []\n        config.data.datasets.forEach(dataset => {\n          allValues.push(...dataset.data)\n        })\n        const minValue = Math.min(...allValues)\n        const maxValue = Math.max(...allValues)\n\n        // Create 6 labels from min to max\n        for (let i = 0; i < 6; i++) {\n          const value = minValue + (maxValue - minValue) * (i / 5)\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${i}`)\n          text.setAttribute('x', '-3')\n          const y = chartHeight - (i / 5) * chartHeight\n          text.setAttribute('y', y.toString())\n          text.setAttribute('text-anchor', 'end')\n          text.setAttribute('dominant-baseline', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = value.toFixed(1)\n          axesY.appendChild(text)\n        }\n      }\n    }\n  }\n\n  draw() {}\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  draw() {\n    // Create datasets group\n    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasets.classList.add('datasets')\n    \n    // Calculate dimensions based on legends and axes\n    const legendsEnabled = this.config.options?.legends !== false\n    const axesEnabled = this.config.options?.axes !== false\n    \n    const legendsHeight = legendsEnabled ? 10 : 0\n    const chartStartY = legendsHeight\n    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight\n    \n    // Position datasets based on axes\n    if (axesEnabled) {\n      datasets.setAttribute('transform', `translate(10, ${chartStartY})`)\n    } else {\n      datasets.setAttribute('transform', `translate(0, ${chartStartY})`)\n    }\n    \n    this.svg.appendChild(datasets)\n\n    // Get all values to calculate min/max\n    const allValues = []\n    this.config.data.datasets.forEach(dataset => {\n      allValues.push(...dataset.data)\n    })\n    const minValue = Math.min(...allValues)\n    const maxValue = Math.max(...allValues)\n\n    // Colors for each line\n    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n\n    // Calculate dimensions based on axes\n    const chartWidth = axesEnabled ? 90 : 100\n\n    // Draw each dataset\n    this.config.data.datasets.forEach((dataset, index) => {\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.classList.add('dataset', `dataset-${index}`)\n      \n      // Calculate points\n      const points = dataset.data.map((value, pointIndex) => {\n        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n        return `${x},${y}`\n      }).join(' ')\n\n      polyline.setAttribute('points', points)\n      polyline.style.stroke = colors[index % colors.length]\n      \n      datasets.appendChild(polyline)\n\n      // Add points if pointStyle is specified\n      if (this.config.options?.pointStyle === 'circle' || this.config.options?.pointStyle === 'rect') {\n        const pointsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n        pointsGroup.classList.add('points', `points-${index}`)\n        \n        // Position points group based on axes\n        if (axesEnabled) {\n          pointsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)\n        } else {\n          pointsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)\n        }\n        \n        this.svg.appendChild(pointsGroup)\n\n        // Add individual points\n        dataset.data.forEach((value, pointIndex) => {\n          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n          \n          let point\n          if (this.config.options.pointStyle === 'circle') {\n            point = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n            point.setAttribute('cx', x.toString())\n            point.setAttribute('cy', y.toString())\n            point.setAttribute('r', '0.5')\n          } else if (this.config.options.pointStyle === 'rect') {\n            point = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n            point.setAttribute('x', (x - 0.5).toString())\n            point.setAttribute('y', (y - 0.5).toString())\n            point.setAttribute('width', '1')\n            point.setAttribute('height', '1')\n          }\n          \n          point.classList.add('point', `point-${pointIndex}`)\n          point.setAttribute('fill', colors[index % colors.length])\n          \n          pointsGroup.appendChild(point)\n        })\n      }\n\n      // Add data labels if enabled\n      if (this.config.options?.dataLabels === true) {\n        const dataLabelsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n        dataLabelsGroup.classList.add('dataLabels', `dataLabels-${index}`)\n        \n        // Position data labels group based on axes\n        if (axesEnabled) {\n          dataLabelsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)\n        } else {\n          dataLabelsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)\n        }\n        \n        this.svg.appendChild(dataLabelsGroup)\n\n        // Add individual data labels\n        dataset.data.forEach((value, pointIndex) => {\n          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n          \n          const dataLabel = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          dataLabel.classList.add('dataLabel', `dataLabel-${pointIndex}`)\n          dataLabel.setAttribute('x', x.toString())\n          dataLabel.setAttribute('y', (y - 2).toString())\n          dataLabel.setAttribute('text-anchor', 'middle')\n          dataLabel.setAttribute('fill', colors[index % colors.length])\n          dataLabel.setAttribute('font-size', '2')\n          dataLabel.textContent = value.toString()\n          \n          dataLabelsGroup.appendChild(dataLabel)\n        })\n      }\n    })\n  }\n}\n```"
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
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.svg.classList.add('chart')\n      chart.draw()\n      root.appendChild(chart.svg)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/LineChart.js`:\n- append an initially hidden g element (class `tooltips hidden`) inside `svg`\n- when mouse hovers over `.datasets` area, display `.tooltips` near the mouse position\n  - select the `.grid-x` (class `selected`) that is horizontally closest to the mouse \n  - in `.tooltips`, show all data from the `.dataset` that corresponds to the selected `.grid-x`\n- when mouse not hovers over `.datasets` area, hide `.tooltips` (add class `hidden`)\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  draw() {
    // Create datasets group
    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasets.classList.add('datasets')
    
    // Calculate dimensions based on legends and axes
    const legendsEnabled = this.config.options?.legends !== false
    const axesEnabled = this.config.options?.axes !== false
    
    const legendsHeight = legendsEnabled ? 10 : 0
    const chartStartY = legendsHeight
    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight
    
    // Position datasets based on axes
    if (axesEnabled) {
      datasets.setAttribute('transform', `translate(10, ${chartStartY})`)
    } else {
      datasets.setAttribute('transform', `translate(0, ${chartStartY})`)
    }
    
    this.svg.appendChild(datasets)

    // Get all values to calculate min/max
    const allValues = []
    this.config.data.datasets.forEach(dataset => {
      allValues.push(...dataset.data)
    })
    const minValue = Math.min(...allValues)
    const maxValue = Math.max(...allValues)

    // Colors for each line
    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']

    // Calculate dimensions based on axes
    const chartWidth = axesEnabled ? 90 : 100

    // Draw each dataset
    this.config.data.datasets.forEach((dataset, index) => {
      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.classList.add('dataset', `dataset-${index}`)
      
      // Calculate points
      const points = dataset.data.map((value, pointIndex) => {
        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
        return `${x},${y}`
      }).join(' ')

      polyline.setAttribute('points', points)
      polyline.style.stroke = colors[index % colors.length]
      
      datasets.appendChild(polyline)

      // Add points if pointStyle is specified
      if (this.config.options?.pointStyle === 'circle' || this.config.options?.pointStyle === 'rect') {
        const pointsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
        pointsGroup.classList.add('points', `points-${index}`)
        
        // Position points group based on axes
        if (axesEnabled) {
          pointsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)
        } else {
          pointsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)
        }
        
        this.svg.appendChild(pointsGroup)

        // Add individual points
        dataset.data.forEach((value, pointIndex) => {
          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
          
          let point
          if (this.config.options.pointStyle === 'circle') {
            point = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
            point.setAttribute('cx', x.toString())
            point.setAttribute('cy', y.toString())
            point.setAttribute('r', '0.5')
          } else if (this.config.options.pointStyle === 'rect') {
            point = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
            point.setAttribute('x', (x - 0.5).toString())
            point.setAttribute('y', (y - 0.5).toString())
            point.setAttribute('width', '1')
            point.setAttribute('height', '1')
          }
          
          point.classList.add('point', `point-${pointIndex}`)
          point.setAttribute('fill', colors[index % colors.length])
          
          pointsGroup.appendChild(point)
        })
      }

      // Add data labels if enabled
      if (this.config.options?.dataLabels === true) {
        const dataLabelsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
        dataLabelsGroup.classList.add('dataLabels', `dataLabels-${index}`)
        
        // Position data labels group based on axes
        if (axesEnabled) {
          dataLabelsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)
        } else {
          dataLabelsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)
        }
        
        this.svg.appendChild(dataLabelsGroup)

        // Add individual data labels
        dataset.data.forEach((value, pointIndex) => {
          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
          
          const dataLabel = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          dataLabel.classList.add('dataLabel', `dataLabel-${pointIndex}`)
          dataLabel.setAttribute('x', x.toString())
          dataLabel.setAttribute('y', (y - 2).toString())
          dataLabel.setAttribute('text-anchor', 'middle')
          dataLabel.setAttribute('fill', colors[index % colors.length])
          dataLabel.setAttribute('font-size', '2')
          dataLabel.textContent = value.toString()
          
          dataLabelsGroup.appendChild(dataLabel)
        })
      }
    })

    // Create tooltips group
    const tooltips = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    tooltips.classList.add('tooltips', 'hidden')
    this.svg.appendChild(tooltips)

    // Add mousemove event listener to datasets
    datasets.addEventListener('mousemove', (event) => {
      const rect = this.svg.getBoundingClientRect()
      const svgPoint = this.svg.createSVGPoint()
      svgPoint.x = event.clientX - rect.left
      svgPoint.y = event.clientY - rect.top
      const point = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())
      
      // Adjust point coordinates based on transform
      const adjustedX = point.x - 10
      
      // Find closest grid-x
      const grids = this.svg.querySelector('.grids')
      if (grids) {
        const gridXElements = grids.querySelectorAll('.grid-x')
        let closestGridIndex = 0
        let closestDistance = Infinity
        
        gridXElements.forEach((gridX, index) => {
          const gridXValue = parseFloat(gridX.getAttribute('x1'))
          const distance = Math.abs(adjustedX - gridXValue)
          if (distance < closestDistance) {
            closestDistance = distance
            closestGridIndex = index
          }
        })
        
        // Remove previous selected class
        gridXElements.forEach(gridX => gridX.classList.remove('selected'))
        
        // Add selected class to closest grid
        if (gridXElements[closestGridIndex]) {
          gridXElements[closestGridIndex].classList.add('selected')
        }
        
        // Clear previous tooltip content
        tooltips.innerHTML = ''
        
        // Show tooltip data
        if (this.config.data?.datasets && this.config.data?.labels) {
          const labelIndex = closestGridIndex
          const label = this.config.data.labels[labelIndex]
          
          // Create tooltip background
          const tooltipBg = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
          tooltipBg.setAttribute('x', (point.x + 2).toString())
          tooltipBg.setAttribute('y', (point.y - 2).toString())
          tooltipBg.setAttribute('width', '20')
          tooltipBg.setAttribute('height', (this.config.data.datasets.length * 2 + 3).toString())
          tooltipBg.setAttribute('fill', 'white')
          tooltipBg.setAttribute('stroke', 'gray')
          tooltipBg.setAttribute('stroke-width', '0.1')
          tooltips.appendChild(tooltipBg)
          
          // Add label
          const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          labelText.setAttribute('x', (point.x + 3).toString())
          labelText.setAttribute('y', (point.y).toString())
          labelText.setAttribute('font-size', '1.5')
          labelText.setAttribute('fill', 'black')
          labelText.textContent = label
          tooltips.appendChild(labelText)
          
          // Add dataset values
          this.config.data.datasets.forEach((dataset, index) => {
            const value = dataset.data[labelIndex]
            const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
            dataText.setAttribute('x', (point.x + 3).toString())
            dataText.setAttribute('y', (point.y + 2 + index * 2).toString())
            dataText.setAttribute('font-size', '1.2')
            dataText.setAttribute('fill', colors[index % colors.length])
            dataText.textContent = `${dataset.label || `Dataset ${index + 1}`}: ${value}`
            tooltips.appendChild(dataText)
          })
        }
      }
      
      // Show tooltips
      tooltips.classList.remove('hidden')
    })

    // Add mouseleave event listener to datasets
    datasets.addEventListener('mouseleave', () => {
      // Hide tooltips
      tooltips.classList.add('hidden')
      
      // Remove selected class from all grids
      const grids = this.svg.querySelector('.grids')
      if (grids) {
        const gridXElements = grids.querySelectorAll('.grid-x')
        gridXElements.forEach(gridX => gridX.classList.remove('selected'))
      }
    })
  }
}
```
# task-10 1st Attempt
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
          "text": "```common/Chart.js\nexport class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.id = config.id\n    svg.classList.add('chart', config.type)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n\n    // Calculate dimensions based on legends\n    const legendsEnabled = config.options?.legends !== false\n    const axesEnabled = config.options?.axes !== false\n    \n    const legendsHeight = legendsEnabled ? 10 : 0\n    const chartStartY = legendsHeight\n    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight\n    const axesYOffset = chartStartY + chartHeight\n\n    // Add legends if enabled (default true)\n    if (legendsEnabled) {\n      const legends = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      legends.classList.add('legends')\n      legends.setAttribute('transform', 'translate(10, 0)')\n      this.svg.appendChild(legends)\n\n      // Add legend items for each dataset\n      if (config.data?.datasets) {\n        const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n        \n        config.data.datasets.forEach((dataset, index) => {\n          const legend = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n          legend.classList.add('legend', `legend-${index}`)\n          \n          const xOffset = index * 20\n          legend.setAttribute('transform', `translate(${xOffset}, 5)`)\n          \n          // Add circle\n          const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n          circle.setAttribute('cx', '0')\n          circle.setAttribute('cy', '0')\n          circle.setAttribute('r', '1')\n          circle.setAttribute('fill', colors[index % colors.length])\n          legend.appendChild(circle)\n          \n          // Add text\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.setAttribute('x', '2')\n          text.setAttribute('y', '0.5')\n          text.setAttribute('font-size', '2')\n          text.setAttribute('fill', 'black')\n          text.textContent = dataset.label || `Dataset ${index + 1}`\n          legend.appendChild(text)\n          \n          legends.appendChild(legend)\n        })\n      }\n    }\n\n    // Add grids if enabled (default true)\n    if (config.options?.grids !== false) {\n      const grids = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      grids.classList.add('grids')\n      \n      // Position grids based on axes\n      if (config.options?.axes !== false) {\n        grids.setAttribute('transform', `translate(10, ${chartStartY})`)\n      }\n      \n      this.svg.appendChild(grids)\n\n      // Add grid lines based on axes configuration\n      if (config.options?.axes !== false) {\n        // Add grid-x lines (vertical lines aligned with x-axis labels)\n        if (config.data?.labels) {\n          const chartWidth = 90\n          config.data.labels.forEach((label, index) => {\n            const gridX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n            gridX.classList.add('grid', 'grid-x', `grid-x-${index}`)\n            const x = (index / (config.data.labels.length - 1)) * chartWidth\n            gridX.setAttribute('x1', x.toString())\n            gridX.setAttribute('y1', '0')\n            gridX.setAttribute('x2', x.toString())\n            gridX.setAttribute('y2', chartHeight.toString())\n            gridX.setAttribute('stroke', 'gray')\n            gridX.setAttribute('stroke-width', '0.1')\n            grids.appendChild(gridX)\n          })\n        }\n\n        // Add grid-y lines (horizontal lines aligned with y-axis labels)\n        if (config.data?.datasets) {\n          const chartWidth = 90\n          // Create 6 grid lines corresponding to y-axis labels\n          for (let i = 0; i < 6; i++) {\n            const gridY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n            gridY.classList.add('grid', 'grid-y', `grid-y-${i}`)\n            const y = chartHeight - (i / 5) * chartHeight\n            gridY.setAttribute('x1', '0')\n            gridY.setAttribute('y1', y.toString())\n            gridY.setAttribute('x2', chartWidth.toString())\n            gridY.setAttribute('y2', y.toString())\n            gridY.setAttribute('stroke', 'gray')\n            gridY.setAttribute('stroke-width', '0.1')\n            grids.appendChild(gridY)\n          }\n        }\n      }\n    }\n\n    // Add axes if enabled\n    if (config.options?.axes !== false) {\n      // Create axes-x group\n      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesX.classList.add('axes', 'axes-x')\n      axesX.setAttribute('transform', `translate(0, ${axesYOffset})`)\n      this.svg.appendChild(axesX)\n\n      // Create axis-x line\n      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisX.classList.add('axis', 'axis-x')\n      axisX.setAttribute('x1', '10')\n      axisX.setAttribute('y1', '0')\n      axisX.setAttribute('x2', '100')\n      axisX.setAttribute('y2', '0')\n      axisX.setAttribute('stroke', 'gray')\n      axesX.appendChild(axisX)\n\n      // Add axis-x labels\n      if (config.data?.labels) {\n        const chartWidth = 90\n        config.data.labels.forEach((label, index) => {\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${index}`)\n          const x = 10 + (index / (config.data.labels.length - 1)) * chartWidth\n          text.setAttribute('x', x.toString())\n          text.setAttribute('y', '5')\n          text.setAttribute('text-anchor', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = label\n          axesX.appendChild(text)\n        })\n      }\n\n      // Create axes-y group\n      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n      axesY.classList.add('axes', 'axes-y')\n      axesY.setAttribute('transform', `translate(10, ${chartStartY})`)\n      this.svg.appendChild(axesY)\n\n      // Create axis-y line\n      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      axisY.classList.add('axis', 'axis-y')\n      axisY.setAttribute('x1', '0')\n      axisY.setAttribute('y1', '0')\n      axisY.setAttribute('x2', '0')\n      axisY.setAttribute('y2', chartHeight.toString())\n      axisY.setAttribute('stroke', 'gray')\n      axesY.appendChild(axisY)\n\n      // Add axis-y labels\n      if (config.data?.datasets) {\n        // Get all values to calculate min/max\n        const allValues = []\n        config.data.datasets.forEach(dataset => {\n          allValues.push(...dataset.data)\n        })\n        const minValue = Math.min(...allValues)\n        const maxValue = Math.max(...allValues)\n\n        // Create 6 labels from min to max\n        for (let i = 0; i < 6; i++) {\n          const value = minValue + (maxValue - minValue) * (i / 5)\n          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          text.classList.add('label', `label-${i}`)\n          text.setAttribute('x', '-3')\n          const y = chartHeight - (i / 5) * chartHeight\n          text.setAttribute('y', y.toString())\n          text.setAttribute('text-anchor', 'end')\n          text.setAttribute('dominant-baseline', 'middle')\n          text.setAttribute('fill', 'black')\n          text.textContent = value.toFixed(1)\n          axesY.appendChild(text)\n        }\n      }\n    }\n  }\n\n  draw() {}\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Chart.scss\n@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```common/LineChart.js\nimport { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  draw() {\n    // Create datasets group\n    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasets.classList.add('datasets')\n    \n    // Calculate dimensions based on legends and axes\n    const legendsEnabled = this.config.options?.legends !== false\n    const axesEnabled = this.config.options?.axes !== false\n    \n    const legendsHeight = legendsEnabled ? 10 : 0\n    const chartStartY = legendsHeight\n    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight\n    \n    // Position datasets based on axes\n    if (axesEnabled) {\n      datasets.setAttribute('transform', `translate(10, ${chartStartY})`)\n    } else {\n      datasets.setAttribute('transform', `translate(0, ${chartStartY})`)\n    }\n    \n    this.svg.appendChild(datasets)\n\n    // Get all values to calculate min/max\n    const allValues = []\n    this.config.data.datasets.forEach(dataset => {\n      allValues.push(...dataset.data)\n    })\n    const minValue = Math.min(...allValues)\n    const maxValue = Math.max(...allValues)\n\n    // Colors for each line\n    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']\n\n    // Calculate dimensions based on axes\n    const chartWidth = axesEnabled ? 90 : 100\n\n    // Draw each dataset\n    this.config.data.datasets.forEach((dataset, index) => {\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.classList.add('dataset', `dataset-${index}`)\n      \n      // Calculate points\n      const points = dataset.data.map((value, pointIndex) => {\n        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n        return `${x},${y}`\n      }).join(' ')\n\n      polyline.setAttribute('points', points)\n      polyline.style.stroke = colors[index % colors.length]\n      \n      datasets.appendChild(polyline)\n\n      // Add points if pointStyle is specified\n      if (this.config.options?.pointStyle === 'circle' || this.config.options?.pointStyle === 'rect') {\n        const pointsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n        pointsGroup.classList.add('points', `points-${index}`)\n        \n        // Position points group based on axes\n        if (axesEnabled) {\n          pointsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)\n        } else {\n          pointsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)\n        }\n        \n        this.svg.appendChild(pointsGroup)\n\n        // Add individual points\n        dataset.data.forEach((value, pointIndex) => {\n          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n          \n          let point\n          if (this.config.options.pointStyle === 'circle') {\n            point = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n            point.setAttribute('cx', x.toString())\n            point.setAttribute('cy', y.toString())\n            point.setAttribute('r', '0.5')\n          } else if (this.config.options.pointStyle === 'rect') {\n            point = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n            point.setAttribute('x', (x - 0.5).toString())\n            point.setAttribute('y', (y - 0.5).toString())\n            point.setAttribute('width', '1')\n            point.setAttribute('height', '1')\n          }\n          \n          point.classList.add('point', `point-${pointIndex}`)\n          point.setAttribute('fill', colors[index % colors.length])\n          \n          pointsGroup.appendChild(point)\n        })\n      }\n\n      // Add data labels if enabled\n      if (this.config.options?.dataLabels === true) {\n        const dataLabelsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n        dataLabelsGroup.classList.add('dataLabels', `dataLabels-${index}`)\n        \n        // Position data labels group based on axes\n        if (axesEnabled) {\n          dataLabelsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)\n        } else {\n          dataLabelsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)\n        }\n        \n        this.svg.appendChild(dataLabelsGroup)\n\n        // Add individual data labels\n        dataset.data.forEach((value, pointIndex) => {\n          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth\n          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight\n          \n          const dataLabel = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          dataLabel.classList.add('dataLabel', `dataLabel-${pointIndex}`)\n          dataLabel.setAttribute('x', x.toString())\n          dataLabel.setAttribute('y', (y - 2).toString())\n          dataLabel.setAttribute('text-anchor', 'middle')\n          dataLabel.setAttribute('fill', colors[index % colors.length])\n          dataLabel.setAttribute('font-size', '2')\n          dataLabel.textContent = value.toString()\n          \n          dataLabelsGroup.appendChild(dataLabel)\n        })\n      }\n    })\n\n    // Create tooltips group\n    const tooltips = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    tooltips.classList.add('tooltips', 'hidden')\n    this.svg.appendChild(tooltips)\n\n    // Add mousemove event listener to datasets\n    datasets.addEventListener('mousemove', (event) => {\n      const rect = this.svg.getBoundingClientRect()\n      const svgPoint = this.svg.createSVGPoint()\n      svgPoint.x = event.clientX - rect.left\n      svgPoint.y = event.clientY - rect.top\n      const point = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())\n      \n      // Adjust point coordinates based on transform\n      const adjustedX = point.x - 10\n      \n      // Find closest grid-x\n      const grids = this.svg.querySelector('.grids')\n      if (grids) {\n        const gridXElements = grids.querySelectorAll('.grid-x')\n        let closestGridIndex = 0\n        let closestDistance = Infinity\n        \n        gridXElements.forEach((gridX, index) => {\n          const gridXValue = parseFloat(gridX.getAttribute('x1'))\n          const distance = Math.abs(adjustedX - gridXValue)\n          if (distance < closestDistance) {\n            closestDistance = distance\n            closestGridIndex = index\n          }\n        })\n        \n        // Remove previous selected class\n        gridXElements.forEach(gridX => gridX.classList.remove('selected'))\n        \n        // Add selected class to closest grid\n        if (gridXElements[closestGridIndex]) {\n          gridXElements[closestGridIndex].classList.add('selected')\n        }\n        \n        // Clear previous tooltip content\n        tooltips.innerHTML = ''\n        \n        // Show tooltip data\n        if (this.config.data?.datasets && this.config.data?.labels) {\n          const labelIndex = closestGridIndex\n          const label = this.config.data.labels[labelIndex]\n          \n          // Create tooltip background\n          const tooltipBg = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n          tooltipBg.setAttribute('x', (point.x + 2).toString())\n          tooltipBg.setAttribute('y', (point.y - 2).toString())\n          tooltipBg.setAttribute('width', '20')\n          tooltipBg.setAttribute('height', (this.config.data.datasets.length * 2 + 3).toString())\n          tooltipBg.setAttribute('fill', 'white')\n          tooltipBg.setAttribute('stroke', 'gray')\n          tooltipBg.setAttribute('stroke-width', '0.1')\n          tooltips.appendChild(tooltipBg)\n          \n          // Add label\n          const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n          labelText.setAttribute('x', (point.x + 3).toString())\n          labelText.setAttribute('y', (point.y).toString())\n          labelText.setAttribute('font-size', '1.5')\n          labelText.setAttribute('fill', 'black')\n          labelText.textContent = label\n          tooltips.appendChild(labelText)\n          \n          // Add dataset values\n          this.config.data.datasets.forEach((dataset, index) => {\n            const value = dataset.data[labelIndex]\n            const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n            dataText.setAttribute('x', (point.x + 3).toString())\n            dataText.setAttribute('y', (point.y + 2 + index * 2).toString())\n            dataText.setAttribute('font-size', '1.2')\n            dataText.setAttribute('fill', colors[index % colors.length])\n            dataText.textContent = `${dataset.label || `Dataset ${index + 1}`}: ${value}`\n            tooltips.appendChild(dataText)\n          })\n        }\n      }\n      \n      // Show tooltips\n      tooltips.classList.remove('hidden')\n    })\n\n    // Add mouseleave event listener to datasets\n    datasets.addEventListener('mouseleave', () => {\n      // Hide tooltips\n      tooltips.classList.add('hidden')\n      \n      // Remove selected class from all grids\n      const grids = this.svg.querySelector('.grids')\n      if (grids) {\n        const gridXElements = grids.querySelectorAll('.grid-x')\n        gridXElements.forEach(gridX => gridX.classList.remove('selected'))\n      }\n    })\n  }\n}\n```"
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
          "text": "```index.js\nimport { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.svg.classList.add('chart')\n      chart.draw()\n      root.appendChild(chart.svg)\n    }\n  }\n})\n```"
        },
        {
          "type": "text",
          "text": "```index.scss\n@use './common/config';\n@use './common/Chart';\n\n```"
        },
        {
          "type": "text",
          "text": "In `common/LineChart.js`:\n- append an initially hidden g element (class `tooltips hidden`) inside `svg`\n- when mouse hovers over `.datasets` area, display `.tooltips` near the mouse position\n  - select the `.grid-x` (class `selected`) that is horizontally closest to the mouse \n  - in `.tooltips`, show all data from the `.dataset` that corresponds to the selected `.grid-x`\n- when mouse not hovers over `.datasets` area, hide `.tooltips` (add class `hidden`)\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Chart.js,common/Chart.scss,common/LineChart.js,common/config.scss,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg-chart@0.0.1 test\n> npx @web-bench/test-util 10\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec \nRunning 38 tests using 6 workers\n  1) [chromium] › test/task-10.spec.js:63:1 › LineChart | tooltips | position ──────────────────────\n    Error: expect(received).toBeLessThanOrEqual(expected)\n    Expected: <= 0\n    Received:    784.6527894553107\n      70 |     const length1 = length(0, 0, offset1.width, offset1.height)\n      71 |     const distance = length(offset.centerX, offset.centerY, offset1.centerX, offset1.centerY)\n    > 72 |     await expect(distance).toBeLessThanOrEqual(length1)\n         |                            ^\n      73 |   }\n      74 | })\n      75 |\n        at ./task-10.spec.js:72:28\n    Error Context: test-results/task-10-LineChart-tooltips-position-chromium/error-context.md\n  2) [chromium] › test/task-10.spec.js:32:1 › LineChart | tooltips | show ──────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator: locator('#lineDataLabels .grid-x').first()\n    Expected pattern: /selected/i\n    Received string:  \"grid grid-x grid-x-0\"\n    Timeout: 5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('#lineDataLabels .grid-x').first()\n        9 × locator resolved to <line x1=\"0\" y1=\"0\" x2=\"0\" y2=\"50\" stroke=\"gray\" stroke-width=\"0.1\" class=\"grid grid-x grid-x-0\"></line>\n          - unexpected value \"grid grid-x grid-x-0\"\n      35 |     const offset = await getOffsetByLocator(gridX)\n      36 |     await page.mouse.move(offset.centerX, offset.centerY)\n    > 37 |     await expect(gridX).toHaveClass(/selected/i)\n         |                         ^\n      38 |     await expect(tooltips).toBeVisible()\n      39 |\n      40 |     for await (const [, dataset] of Object.entries(data.datasets)) {\n        at ./task-10.spec.js:37:25\n    Error Context: test-results/task-10-LineChart-tooltips-show-chromium/error-context.md\n  3) [chromium] › test/task-10.spec.js:47:1 › LineChart | tooltips | hide ──────────────────────────\n    Error: expect(locator).not.toHaveClass(expected) failed\n    Locator: locator('#lineDataLabels .tooltips')\n    Expected pattern: not /hidden/i\n    Received string: \"tooltips hidden\"\n    Timeout: 5000ms\n    Call log:\n      - Expect \"not toHaveClass\" with timeout 5000ms\n      - waiting for locator('#lineDataLabels .tooltips')\n        9 × locator resolved to <g class=\"tooltips hidden\"></g>\n          - unexpected value \"tooltips hidden\"\n      51 |     const offset = await getOffsetByLocator(gridX)\n      52 |     await page.mouse.move(offset.centerX, offset.centerY)\n    > 53 |     await expect(tooltips).not.toHaveClass(/hidden/i)\n         |                                ^\n      54 |     await expect(tooltips).toBeVisible()\n      55 |\n      56 |     await page.mouse.move(offsetLegends.centerX, offsetLegends.centerY)\n        at ./task-10.spec.js:53:32\n    Error Context: test-results/task-10-LineChart-tooltips-hide-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-10.spec.js:32:1 › LineChart | tooltips | show ───────────────────────────\n    [chromium] › test/task-10.spec.js:47:1 › LineChart | tooltips | hide ───────────────────────────\n    [chromium] › test/task-10.spec.js:63:1 › LineChart | tooltips | position ───────────────────────\n  35 passed (6.9s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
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
    svg.id = config.id
    svg.classList.add('chart', config.type)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg

    // Calculate dimensions based on legends
    const legendsEnabled = config.options?.legends !== false
    const axesEnabled = config.options?.axes !== false
    
    const legendsHeight = legendsEnabled ? 10 : 0
    const chartStartY = legendsHeight
    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight
    const axesYOffset = chartStartY + chartHeight

    // Add legends if enabled (default true)
    if (legendsEnabled) {
      const legends = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      legends.classList.add('legends')
      legends.setAttribute('transform', 'translate(10, 0)')
      this.svg.appendChild(legends)

      // Add legend items for each dataset
      if (config.data?.datasets) {
        const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']
        
        config.data.datasets.forEach((dataset, index) => {
          const legend = document.createElementNS('http://www.w3.org/2000/svg', 'g')
          legend.classList.add('legend', `legend-${index}`)
          
          const xOffset = index * 20
          legend.setAttribute('transform', `translate(${xOffset}, 5)`)
          
          // Add circle
          const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
          circle.setAttribute('cx', '0')
          circle.setAttribute('cy', '0')
          circle.setAttribute('r', '1')
          circle.setAttribute('fill', colors[index % colors.length])
          legend.appendChild(circle)
          
          // Add text
          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          text.setAttribute('x', '2')
          text.setAttribute('y', '0.5')
          text.setAttribute('font-size', '2')
          text.setAttribute('fill', 'black')
          text.textContent = dataset.label || `Dataset ${index + 1}`
          legend.appendChild(text)
          
          legends.appendChild(legend)
        })
      }
    }

    // Add grids if enabled (default true)
    if (config.options?.grids !== false) {
      const grids = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      grids.classList.add('grids')
      
      // Position grids based on axes
      if (config.options?.axes !== false) {
        grids.setAttribute('transform', `translate(10, ${chartStartY})`)
      }
      
      this.svg.appendChild(grids)

      // Add grid lines based on axes configuration
      if (config.options?.axes !== false) {
        // Add grid-x lines (vertical lines aligned with x-axis labels)
        if (config.data?.labels) {
          const chartWidth = 90
          config.data.labels.forEach((label, index) => {
            const gridX = document.createElementNS('http://www.w3.org/2000/svg', 'line')
            gridX.classList.add('grid', 'grid-x', `grid-x-${index}`)
            const x = (index / (config.data.labels.length - 1)) * chartWidth
            gridX.setAttribute('x1', x.toString())
            gridX.setAttribute('y1', '0')
            gridX.setAttribute('x2', x.toString())
            gridX.setAttribute('y2', chartHeight.toString())
            gridX.setAttribute('stroke', 'gray')
            gridX.setAttribute('stroke-width', '0.1')
            grids.appendChild(gridX)
          })
        }

        // Add grid-y lines (horizontal lines aligned with y-axis labels)
        if (config.data?.datasets) {
          const chartWidth = 90
          // Create 6 grid lines corresponding to y-axis labels
          for (let i = 0; i < 6; i++) {
            const gridY = document.createElementNS('http://www.w3.org/2000/svg', 'line')
            gridY.classList.add('grid', 'grid-y', `grid-y-${i}`)
            const y = chartHeight - (i / 5) * chartHeight
            gridY.setAttribute('x1', '0')
            gridY.setAttribute('y1', y.toString())
            gridY.setAttribute('x2', chartWidth.toString())
            gridY.setAttribute('y2', y.toString())
            gridY.setAttribute('stroke', 'gray')
            gridY.setAttribute('stroke-width', '0.1')
            grids.appendChild(gridY)
          }
        }
      }
    }

    // Add axes if enabled
    if (config.options?.axes !== false) {
      // Create axes-x group
      const axesX = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      axesX.classList.add('axes', 'axes-x')
      axesX.setAttribute('transform', `translate(0, ${axesYOffset})`)
      this.svg.appendChild(axesX)

      // Create axis-x line
      const axisX = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      axisX.classList.add('axis', 'axis-x')
      axisX.setAttribute('x1', '10')
      axisX.setAttribute('y1', '0')
      axisX.setAttribute('x2', '100')
      axisX.setAttribute('y2', '0')
      axisX.setAttribute('stroke', 'gray')
      axesX.appendChild(axisX)

      // Add axis-x labels
      if (config.data?.labels) {
        const chartWidth = 90
        config.data.labels.forEach((label, index) => {
          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          text.classList.add('label', `label-${index}`)
          const x = 10 + (index / (config.data.labels.length - 1)) * chartWidth
          text.setAttribute('x', x.toString())
          text.setAttribute('y', '5')
          text.setAttribute('text-anchor', 'middle')
          text.setAttribute('fill', 'black')
          text.textContent = label
          axesX.appendChild(text)
        })
      }

      // Create axes-y group
      const axesY = document.createElementNS('http://www.w3.org/2000/svg', 'g')
      axesY.classList.add('axes', 'axes-y')
      axesY.setAttribute('transform', `translate(10, ${chartStartY})`)
      this.svg.appendChild(axesY)

      // Create axis-y line
      const axisY = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      axisY.classList.add('axis', 'axis-y')
      axisY.setAttribute('x1', '0')
      axisY.setAttribute('y1', '0')
      axisY.setAttribute('x2', '0')
      axisY.setAttribute('y2', chartHeight.toString())
      axisY.setAttribute('stroke', 'gray')
      axesY.appendChild(axisY)

      // Add axis-y labels
      if (config.data?.datasets) {
        // Get all values to calculate min/max
        const allValues = []
        config.data.datasets.forEach(dataset => {
          allValues.push(...dataset.data)
        })
        const minValue = Math.min(...allValues)
        const maxValue = Math.max(...allValues)

        // Create 6 labels from min to max
        for (let i = 0; i < 6; i++) {
          const value = minValue + (maxValue - minValue) * (i / 5)
          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          text.classList.add('label', `label-${i}`)
          text.setAttribute('x', '-3')
          const y = chartHeight - (i / 5) * chartHeight
          text.setAttribute('y', y.toString())
          text.setAttribute('text-anchor', 'end')
          text.setAttribute('dominant-baseline', 'middle')
          text.setAttribute('fill', 'black')
          text.textContent = value.toFixed(1)
          axesY.appendChild(text)
        }
      }
    }
  }

  draw() {}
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

  .grid-x.selected {
    stroke: red;
    stroke-width: 0.3;
  }

  .tooltips {
    pointer-events: none;
    
    rect {
      opacity: 0.9;
    }
    
    text {
      font-size: 1.5px;
    }
  }
}
```

```javascript
common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  draw() {
    // Create datasets group
    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasets.classList.add('datasets')
    
    // Calculate dimensions based on legends and axes
    const legendsEnabled = this.config.options?.legends !== false
    const axesEnabled = this.config.options?.axes !== false
    
    const legendsHeight = legendsEnabled ? 10 : 0
    const chartStartY = legendsHeight
    const chartHeight = axesEnabled ? 60 - legendsHeight : 70 - legendsHeight
    
    // Position datasets based on axes
    if (axesEnabled) {
      datasets.setAttribute('transform', `translate(10, ${chartStartY})`)
    } else {
      datasets.setAttribute('transform', `translate(0, ${chartStartY})`)
    }
    
    this.svg.appendChild(datasets)

    // Get all values to calculate min/max
    const allValues = []
    this.config.data.datasets.forEach(dataset => {
      allValues.push(...dataset.data)
    })
    const minValue = Math.min(...allValues)
    const maxValue = Math.max(...allValues)

    // Colors for each line
    const colors = ['#FF6B6B', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7', '#DDA0DD', '#98D8C8', '#F7DC6F']

    // Calculate dimensions based on axes
    const chartWidth = axesEnabled ? 90 : 100

    // Draw each dataset
    this.config.data.datasets.forEach((dataset, index) => {
      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.classList.add('dataset', `dataset-${index}`)
      
      // Calculate points
      const points = dataset.data.map((value, pointIndex) => {
        const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
        const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
        return `${x},${y}`
      }).join(' ')

      polyline.setAttribute('points', points)
      polyline.style.stroke = colors[index % colors.length]
      
      datasets.appendChild(polyline)

      // Add points if pointStyle is specified
      if (this.config.options?.pointStyle === 'circle' || this.config.options?.pointStyle === 'rect') {
        const pointsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
        pointsGroup.classList.add('points', `points-${index}`)
        
        // Position points group based on axes
        if (axesEnabled) {
          pointsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)
        } else {
          pointsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)
        }
        
        this.svg.appendChild(pointsGroup)

        // Add individual points
        dataset.data.forEach((value, pointIndex) => {
          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
          
          let point
          if (this.config.options.pointStyle === 'circle') {
            point = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
            point.setAttribute('cx', x.toString())
            point.setAttribute('cy', y.toString())
            point.setAttribute('r', '0.5')
          } else if (this.config.options.pointStyle === 'rect') {
            point = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
            point.setAttribute('x', (x - 0.5).toString())
            point.setAttribute('y', (y - 0.5).toString())
            point.setAttribute('width', '1')
            point.setAttribute('height', '1')
          }
          
          point.classList.add('point', `point-${pointIndex}`)
          point.setAttribute('fill', colors[index % colors.length])
          
          pointsGroup.appendChild(point)
        })
      }

      // Add data labels if enabled
      if (this.config.options?.dataLabels === true) {
        const dataLabelsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
        dataLabelsGroup.classList.add('dataLabels', `dataLabels-${index}`)
        
        // Position data labels group based on axes
        if (axesEnabled) {
          dataLabelsGroup.setAttribute('transform', `translate(10, ${chartStartY})`)
        } else {
          dataLabelsGroup.setAttribute('transform', `translate(0, ${chartStartY})`)
        }
        
        this.svg.appendChild(dataLabelsGroup)

        // Add individual data labels
        dataset.data.forEach((value, pointIndex) => {
          const x = (pointIndex / (dataset.data.length - 1)) * chartWidth
          const y = chartHeight - ((value - minValue) / (maxValue - minValue)) * chartHeight
          
          const dataLabel = document.createElementNS('http://www.w3.org/2000/svg', 'text')
          dataLabel.classList.add('dataLabel', `dataLabel-${pointIndex}`)
          dataLabel.setAttribute('x', x.toString())
          dataLabel.setAttribute('y', (y - 2).toString())
          dataLabel.setAttribute('text-anchor', 'middle')
          dataLabel.setAttribute('fill', colors[index % colors.length])
          dataLabel.setAttribute('font-size', '2')
          dataLabel.textContent = value.toString()
          
          dataLabelsGroup.appendChild(dataLabel)
        })
      }
    })

    // Create tooltips group
    const tooltips = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    tooltips.classList.add('tooltips', 'hidden')
    this.svg.appendChild(tooltips)

    // Add mousemove event listener to svg for better coverage
    this.svg.addEventListener('mousemove', (event) => {
      const rect = this.svg.getBoundingClientRect()
      const svgPoint = this.svg.createSVGPoint()
      svgPoint.x = event.clientX - rect.left
      svgPoint.y = event.clientY - rect.top
      const point = svgPoint.matrixTransform(this.svg.getScreenCTM().inverse())
      
      // Check if mouse is over datasets area
      const datasetsRect = datasets.getBBox()
      const datasetsTransform = datasets.transform.baseVal[0]
      const datasetsX = datasetsTransform ? datasetsTransform.matrix.e : 0
      const datasetsY = datasetsTransform ? datasetsTransform.matrix.f : 0
      
      if (point.x >= datasetsX && point.x <= datasetsX + datasetsRect.width &&
          point.y >= datasetsY && point.y <= datasetsY + datasetsRect.height) {
        
        // Adjust point coordinates based on transform
        const adjustedX = point.x - datasetsX
        
        // Find closest grid-x
        const grids = this.svg.querySelector('.grids')
        if (grids) {
          const gridXElements = grids.querySelectorAll('.grid-x')
          let closestGridIndex = 0
          let closestDistance = Infinity
          
          gridXElements.forEach((gridX, index) => {
            const gridXValue = parseFloat(gridX.getAttribute('x1'))
            const distance = Math.abs(adjustedX - gridXValue)
            if (distance < closestDistance) {
              closestDistance = distance
              closestGridIndex = index
            }
          })
          
          // Remove previous selected class
          gridXElements.forEach(gridX => gridX.classList.remove('selected'))
          
          // Add selected class to closest grid
          if (gridXElements[closestGridIndex]) {
            gridXElements[closestGridIndex].classList.add('selected')
          }
          
          // Clear previous tooltip content
          tooltips.innerHTML = ''
          
          // Show tooltip data
          if (this.config.data?.datasets && this.config.data?.labels) {
            const labelIndex = closestGridIndex
            const label = this.config.data.labels[labelIndex]
            
            // Calculate tooltip position
            const tooltipX = Math.min(point.x + 2, 80)
            const tooltipY = Math.max(point.y - 2, 5)
            
            // Create tooltip background
            const tooltipBg = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
            tooltipBg.setAttribute('x', tooltipX.toString())
            tooltipBg.setAttribute('y', (tooltipY - 2).toString())
            tooltipBg.setAttribute('width', '18')
            tooltipBg.setAttribute('height', (this.config.data.datasets.length * 2 + 4).toString())
            tooltipBg.setAttribute('fill', 'white')
            tooltipBg.setAttribute('stroke', 'gray')
            tooltipBg.setAttribute('stroke-width', '0.1')
            tooltips.appendChild(tooltipBg)
            
            // Add label
            const labelText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
            labelText.setAttribute('x', (tooltipX + 1).toString())
            labelText.setAttribute('y', tooltipY.toString())
            labelText.setAttribute('font-size', '1.5')
            labelText.setAttribute('fill', 'black')
            labelText.textContent = label
            tooltips.appendChild(labelText)
            
            // Add dataset values
            this.config.data.datasets.forEach((dataset, index) => {
              const value = dataset.data[labelIndex]
              const dataText = document.createElementNS('http://www.w3.org/2000/svg', 'text')
              dataText.setAttribute('x', (tooltipX + 1).toString())
              dataText.setAttribute('y', (tooltipY + 2 + index * 2).toString())
              dataText.setAttribute('font-size', '1.2')
              dataText.setAttribute('fill', colors[index % colors.length])
              dataText.textContent = `${dataset.label || `Dataset ${index + 1}`}: ${value}`
              tooltips.appendChild(dataText)
            })
          }
        }
        
        // Show tooltips
        tooltips.classList.remove('hidden')
      } else {
        // Hide tooltips when not over datasets
        tooltips.classList.add('hidden')
        
        // Remove selected class from all grids
        const grids = this.svg.querySelector('.grids')
        if (grids) {
          const gridXElements = grids.querySelectorAll('.grid-x')
          gridXElements.forEach(gridX => gridX.classList.remove('selected'))
        }
      }
    })

    // Add mouseleave event listener to svg
    this.svg.addEventListener('mouseleave', () => {
      // Hide tooltips
      tooltips.classList.add('hidden')
      
      // Remove selected class from all grids
      const grids = this.svg.querySelector('.grids')
      if (grids) {
        const gridXElements = grids.querySelectorAll('.grid-x')
        gridXElements.forEach(gridX => gridX.classList.remove('selected'))
      }
    })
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
        break

      default:
        break
    }

    if (chart) {
      chart.svg.classList.add('chart')
      chart.draw()
      root.appendChild(chart.svg)
    }
  }
})
```

```scss
index.scss
@use './common/config';
@use './common/Chart';
```
