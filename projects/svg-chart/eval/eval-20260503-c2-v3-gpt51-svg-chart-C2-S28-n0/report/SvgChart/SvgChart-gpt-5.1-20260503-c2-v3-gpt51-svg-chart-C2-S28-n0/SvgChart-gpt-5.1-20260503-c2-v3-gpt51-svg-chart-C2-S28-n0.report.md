
	  
# Evaluation Report for SvgChart
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 15:43:49
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 10% |
|pass@2 | 10% |
|error@1 | 5% |
|inputTokens|26097|
|outputTokens|2130|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 6290 | 177 |
|task-2|✅ |- | 6327 | 329 |
|task-3|❌ |❌ | 13480 | 1624 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
In `index.js`, import `assets/data.js` object `configs`. Each item in `configs` is a `config` object.
Do not generate `assets/data.js` which is existed in project.

        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (6290 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    this.svg = svg\n  }\n\n  draw() {}\n}\n",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n",
    "common/LineChart.js": "import { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n}\n",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n  }\n})\n",
    "index.scss": "@use './common/config';\n@use './common/Chart';\n"
  },
  "type": "normal",
  "task": "In `index.js`, import `assets/data.js` object `configs`. Each item in `configs` is a `config` object.\nDo not generate `assets/data.js` which is existed in project.\n"
}
```
        
        
*Response (177 outputTokens):*


```js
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
  }
})
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
In `common/Chart.js`, `Chart` class contains properties: `svg` (SVG element, id `config.id`, class `chart {config.type}`, viewBox `0 0 100 70`). 
In `index.js`, For each `config` whose `type` is line, create a `LineChart` instance and append its `svg` to `.root`.

        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (6327 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    this.svg = svg\n  }\n\n  draw() {}\n}\n",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n",
    "common/LineChart.js": "import { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n}\n",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n  }\n})",
    "index.scss": "@use './common/config';\n@use './common/Chart';\n"
  },
  "type": "normal",
  "task": "In `common/Chart.js`, `Chart` class contains properties: `svg` (SVG element, id `config.id`, class `chart {config.type}`, viewBox `0 0 100 70`). \nIn `index.js`, For each `config` whose `type` is line, create a `LineChart` instance and append its `svg` to `.root`.\n"
}
```
        
        
*Response (329 outputTokens):*


```js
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
    svg.setAttribute('id', config.id)
    svg.setAttribute('class', `chart ${config.type}`)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg
  }

  draw() {}
}
```
  
  

```js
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
      root.appendChild(chart.svg)
    }
  }
})
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ❌
        
*Description:*
In `common/LineChart.js`:
- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)
- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)
- all lines have unique colors
- The min and max axis-y values correspond to the min and max values of all `dataset.data`

        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (6400 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n  }\n\n  draw() {}\n}",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n",
    "common/LineChart.js": "import { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n}\n",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      root.appendChild(chart.svg)\n    }\n  }\n})",
    "index.scss": "@use './common/config';\n@use './common/Chart';\n"
  },
  "type": "normal",
  "task": "In `common/LineChart.js`:\n- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)\n- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)\n- all lines have unique colors\n- The min and max axis-y values correspond to the min and max values of all `dataset.data`\n"
}
```
        
        
*Response (429 outputTokens):*


```js
common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  constructor(config) {
    super(config)

    const datasetsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasetsGroup.setAttribute('class', 'datasets')
    this.svg.appendChild(datasetsGroup)

    /** @type {Array<{ label: string, data: number[] }>} */
    const datasets = config.data.datasets || []

    if (!datasets.length) return

    const allValues = datasets.flatMap((d) => d.data)
    const minY = Math.min(...allValues)
    const maxY = Math.max(...allValues)

    const width = 100
    const height = 70
    const colors = [
      '#e41a1c',
      '#377eb8',
      '#4daf4a',
      '#984ea3',
      '#ff7f00',
      '#ffff33',
      '#a65628',
      '#f781bf',
      '#999999',
    ]

    datasets.forEach((dataset, index) => {
      const values = dataset.data
      const stepX = values.length > 1 ? width / (values.length - 1) : 0

      const points = values
        .map((value, i) => {
          const x = stepX * i
          const yNorm = (value - minY) / (maxY - minY || 1)
          const y = height - yNorm * height
          return `${x},${y}`
        })
        .join(' ')

      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.setAttribute('class', `dataset dataset-${index}`)
      polyline.setAttribute('points', points)
      polyline.setAttribute('stroke', colors[index % colors.length])

      datasetsGroup.appendChild(polyline)
    })
  }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/svg-chart@0.0.1 test
> npx @web-bench/test-util 3
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec 
Running 11 tests using 9 workers
  1) [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ───────────────────────────────
    Error: expect(received).toBeTruthy()
    Received: false
      68 |   // console.log({ strokes })
      69 |
    > 70 |   await expect(hasUniqueValues(strokes)).toBeTruthy()
         |                                          ^
      71 | })
      72 |
        at ./task-3.spec.js:70:42
    Error Context: test-results/task-3-LineChart-line-colors-chromium/error-context.md
  1 failed
    [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ────────────────────────────────
  10 passed (1.9s)



#### 2nd Attempt ❌
        
*Description:*
In `common/LineChart.js`:
- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)
- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)
- all lines have unique colors
- The min and max axis-y values correspond to the min and max values of all `dataset.data`

        

*Screenshot:*
![screenshot-task-3-1](./task-3-2.png)

        
    
*Request (7080 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n  }\n\n  draw() {}\n}",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n",
    "common/LineChart.js": "import { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  constructor(config) {\n    super(config)\n\n    const datasetsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasetsGroup.setAttribute('class', 'datasets')\n    this.svg.appendChild(datasetsGroup)\n\n    /** @type {Array<{ label: string, data: number[] }>} */\n    const datasets = config.data.datasets || []\n\n    if (!datasets.length) return\n\n    const allValues = datasets.flatMap((d) => d.data)\n    const minY = Math.min(...allValues)\n    const maxY = Math.max(...allValues)\n\n    const width = 100\n    const height = 70\n    const colors = [\n      '#e41a1c',\n      '#377eb8',\n      '#4daf4a',\n      '#984ea3',\n      '#ff7f00',\n      '#ffff33',\n      '#a65628',\n      '#f781bf',\n      '#999999',\n    ]\n\n    datasets.forEach((dataset, index) => {\n      const values = dataset.data\n      const stepX = values.length > 1 ? width / (values.length - 1) : 0\n\n      const points = values\n        .map((value, i) => {\n          const x = stepX * i\n          const yNorm = (value - minY) / (maxY - minY || 1)\n          const y = height - yNorm * height\n          return `${x},${y}`\n        })\n        .join(' ')\n\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.setAttribute('class', `dataset dataset-${index}`)\n      polyline.setAttribute('points', points)\n      polyline.setAttribute('stroke', colors[index % colors.length])\n\n      datasetsGroup.appendChild(polyline)\n    })\n  }\n}",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      root.appendChild(chart.svg)\n    }\n  }\n})",
    "index.scss": "@use './common/config';\n@use './common/Chart';\n"
  },
  "type": "normal",
  "task": "In `common/LineChart.js`:\n- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)\n- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)\n- all lines have unique colors\n- The min and max axis-y values correspond to the min and max values of all `dataset.data`\n",
  "error": "> @web-bench/svg-chart@0.0.1 test\n> npx @web-bench/test-util 3\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec \nRunning 11 tests using 9 workers\n  1) [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ───────────────────────────────\n    Error: expect(received).toBeTruthy()\n    Received: false\n      68 |   // console.log({ strokes })\n      69 |\n    > 70 |   await expect(hasUniqueValues(strokes)).toBeTruthy()\n         |                                          ^\n      71 | })\n      72 |\n        at ./task-3.spec.js:70:42\n    Error Context: test-results/task-3-LineChart-line-colors-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ────────────────────────────────\n  10 passed (1.9s)"
}
```
        
        
*Response (1195 outputTokens):*


```js
absolute/path/to/project/common/Chart.js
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
    svg.setAttribute('id', config.id)
    svg.setAttribute('class', `chart ${config.type}`)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg
  }

  draw() {}
}
```
  
  

```scss
absolute/path/to/project/common/Chart.scss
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
  
  

```js
absolute/path/to/project/common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  constructor(config) {
    super(config)

    const datasetsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasetsGroup.setAttribute('class', 'datasets')
    datasetsGroup.setAttribute('transform', 'translate(0,0)')
    this.svg.appendChild(datasetsGroup)

    /** @type {Array<{ label: string, data: number[] }>} */
    const datasets = config.data.datasets || []

    if (!datasets.length) return

    const allValues = datasets.flatMap((d) => d.data)
    const minY = Math.min(...allValues)
    const maxY = Math.max(...allValues)

    const width = 100
    const height = 70
    const colors = [
      '#e41a1c',
      '#377eb8',
      '#4daf4a',
      '#984ea3',
      '#ff7f00',
      '#ffff33',
      '#a65628',
      '#f781bf',
      '#999999',
      '#1b9e77',
      '#d95f02',
      '#7570b3',
      '#e7298a',
      '#66a61e',
      '#e6ab02',
      '#a6761d',
      '#666666',
    ]

    datasets.forEach((dataset, index) => {
      const values = dataset.data
      const stepX = values.length > 1 ? width / (values.length - 1) : 0

      const points = values
        .map((value, i) => {
          const x = stepX * i
          const yNorm = (value - minY) / (maxY - minY || 1)
          const y = height - yNorm * height
          return `${x},${y}`
        })
        .join(' ')

      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.setAttribute('class', `dataset dataset-${index}`)
      polyline.setAttribute('points', points)
      polyline.setAttribute('stroke', colors[index % colors.length])

      datasetsGroup.appendChild(polyline)
    })
  }
}
```
  
  

```scss
absolute/path/to/project/common/config.scss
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
absolute/path/to/project/index.html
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
  
  

```js
absolute/path/to/project/index.js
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
      root.appendChild(chart.svg)
    }
  }
})
```
  
  

```scss
absolute/path/to/project/index.scss
@use './common/config';
@use './common/Chart';
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/svg-chart@0.0.1 test
> npx @web-bench/test-util 3
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec 
Running 11 tests using 9 workers
  1) [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ───────────────────────────────
    Error: expect(received).toBeTruthy()
    Received: false
      68 |   // console.log({ strokes })
      69 |
    > 70 |   await expect(hasUniqueValues(strokes)).toBeTruthy()
         |                                          ^
      71 | })
      72 |
        at ./task-3.spec.js:70:42
    Error Context: test-results/task-3-LineChart-line-colors-chromium/error-context.md
  1 failed
    [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ────────────────────────────────
  10 passed (1.8s)


			  
			  
