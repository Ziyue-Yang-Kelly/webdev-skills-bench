
	  
# Evaluation Report for SvgChart
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 10:49:55
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 10% |
|pass@2 | 10% |
|error@1 | 5% |
|inputTokens|6411|
|outputTokens|2201|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 1242 | 177 |
|task-2|✅ |- | 1279 | 332 |
|task-3|❌ |❌ | 3890 | 1692 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
In `index.js`, import `assets/data.js` object `configs`. Each item in `configs` is a `config` object.
Do not generate `assets/data.js` which is existed in project.

        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (1242 inputTokens):*
        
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

        
    
*Request (1279 inputTokens):*
        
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
        
        
*Response (332 outputTokens):*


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

    if (chart && chart.svg) {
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

        
    
*Request (1355 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n  }\n\n  draw() {}\n}",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n",
    "common/LineChart.js": "import { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n}\n",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart && chart.svg) {\n      root.appendChild(chart.svg)\n    }\n  }\n})",
    "index.scss": "@use './common/config';\n@use './common/Chart';\n"
  },
  "type": "normal",
  "task": "In `common/LineChart.js`:\n- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)\n- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)\n- all lines have unique colors\n- The min and max axis-y values correspond to the min and max values of all `dataset.data`\n"
}
```
        
        
*Response (507 outputTokens):*


```js
common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  /**
   * @param {any} config
   */
  constructor(config) {
    super(config)

    const { data } = config
    const { datasets, labels } = data

    const allValues = datasets.flatMap((dataset) => dataset.data)
    const minY = Math.min(...allValues)
    const maxY = Math.max(...allValues)

    const paddingLeft = 5
    const paddingRight = 5
    const paddingTop = 5
    const paddingBottom = 5

    const width = 100
    const height = 70

    const plotWidth = width - paddingLeft - paddingRight
    const plotHeight = height - paddingTop - paddingBottom

    const minX = 0
    const maxX = labels.length > 1 ? labels.length - 1 : 1

    const colors = ['red', 'blue', 'green', 'orange', 'purple', 'brown', 'teal', 'magenta', 'gold', 'cyan']

    const datasetsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasetsGroup.setAttribute('class', 'datasets')
    datasetsGroup.setAttribute('transform', `translate(0, 0)`)
    this.svg.appendChild(datasetsGroup)

    datasets.forEach((dataset, index) => {
      const points = dataset.data.map((value, i) => {
        const xNorm = (i - minX) / (maxX - minX || 1)
        const yNorm = (value - minY) / (maxY - minY || 1)

        const x = paddingLeft + xNorm * plotWidth
        const y = paddingTop + (1 - yNorm) * plotHeight

        return `${x},${y}`
      })

      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.setAttribute('class', `dataset dataset-${index}`)
      polyline.setAttribute('points', points.join(' '))
      polyline.setAttribute('stroke', colors[index % colors.length])
      polyline.setAttribute('fill', 'none')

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
  1) [chromium] › test/task-3.spec.js:36:1 › LineChart | datasets layout ───────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 201.6
    Received:    192
       at ../../../libraries/test-util/.index.js:39
      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
    > 39 | }
         |  ^
      40 |
      41 | /**
      42 |  * @param {number} actual
        at expectBetween (./.index.js:39:18)
        at expectTolerance (./.index.js:51:3)
        at ./task-3.spec.js:49:9
  2) [chromium] › test/task-3.spec.js:52:1 › LineChart | datasets layout 2 ─────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 201.6
    Received:    192
       at ../../../libraries/test-util/.index.js:39
      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
    > 39 | }
         |  ^
      40 |
      41 | /**
      42 |  * @param {number} actual
        at expectBetween (./.index.js:39:18)
        at expectTolerance (./.index.js:51:3)
        at ./task-3.spec.js:58:9
  3) [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ───────────────────────────────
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
  3 failed
    [chromium] › test/task-3.spec.js:36:1 › LineChart | datasets layout ────────────────────────────
    [chromium] › test/task-3.spec.js:52:1 › LineChart | datasets layout 2 ──────────────────────────
    [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ────────────────────────────────
  8 passed (1.8s)



#### 2nd Attempt ❌
        
*Description:*
In `common/LineChart.js`:
- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)
- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)
- all lines have unique colors
- The min and max axis-y values correspond to the min and max values of all `dataset.data`

        

*Screenshot:*
![screenshot-task-3-1](./task-3-2.png)

        
    
*Request (2535 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('class', `chart ${config.type}`)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n  }\n\n  draw() {}\n}",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n",
    "common/LineChart.js": "import { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    super(config)\n\n    const { data } = config\n    const { datasets, labels } = data\n\n    const allValues = datasets.flatMap((dataset) => dataset.data)\n    const minY = Math.min(...allValues)\n    const maxY = Math.max(...allValues)\n\n    const paddingLeft = 5\n    const paddingRight = 5\n    const paddingTop = 5\n    const paddingBottom = 5\n\n    const width = 100\n    const height = 70\n\n    const plotWidth = width - paddingLeft - paddingRight\n    const plotHeight = height - paddingTop - paddingBottom\n\n    const minX = 0\n    const maxX = labels.length > 1 ? labels.length - 1 : 1\n\n    const colors = ['red', 'blue', 'green', 'orange', 'purple', 'brown', 'teal', 'magenta', 'gold', 'cyan']\n\n    const datasetsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasetsGroup.setAttribute('class', 'datasets')\n    datasetsGroup.setAttribute('transform', `translate(0, 0)`)\n    this.svg.appendChild(datasetsGroup)\n\n    datasets.forEach((dataset, index) => {\n      const points = dataset.data.map((value, i) => {\n        const xNorm = (i - minX) / (maxX - minX || 1)\n        const yNorm = (value - minY) / (maxY - minY || 1)\n\n        const x = paddingLeft + xNorm * plotWidth\n        const y = paddingTop + (1 - yNorm) * plotHeight\n\n        return `${x},${y}`\n      })\n\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.setAttribute('class', `dataset dataset-${index}`)\n      polyline.setAttribute('points', points.join(' '))\n      polyline.setAttribute('stroke', colors[index % colors.length])\n      polyline.setAttribute('fill', 'none')\n\n      datasetsGroup.appendChild(polyline)\n    })\n  }\n}",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart && chart.svg) {\n      root.appendChild(chart.svg)\n    }\n  }\n})",
    "index.scss": "@use './common/config';\n@use './common/Chart';\n"
  },
  "type": "normal",
  "task": "In `common/LineChart.js`:\n- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)\n- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)\n- all lines have unique colors\n- The min and max axis-y values correspond to the min and max values of all `dataset.data`\n",
  "error": "> @web-bench/svg-chart@0.0.1 test\n> npx @web-bench/test-util 3\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec \nRunning 11 tests using 9 workers\n  1) [chromium] › test/task-3.spec.js:36:1 › LineChart | datasets layout ───────────────────────────\n    Error: expect(received).toBeGreaterThanOrEqual(expected)\n    Expected: >= 201.6\n    Received:    192\n       at ../../../libraries/test-util/.index.js:39\n      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n    > 39 | }\n         |  ^\n      40 |\n      41 | /**\n      42 |  * @param {number} actual\n        at expectBetween (./.index.js:39:18)\n        at expectTolerance (./.index.js:51:3)\n        at ./task-3.spec.js:49:9\n  2) [chromium] › test/task-3.spec.js:52:1 › LineChart | datasets layout 2 ─────────────────────────\n    Error: expect(received).toBeGreaterThanOrEqual(expected)\n    Expected: >= 201.6\n    Received:    192\n       at ../../../libraries/test-util/.index.js:39\n      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n    > 39 | }\n         |  ^\n      40 |\n      41 | /**\n      42 |  * @param {number} actual\n        at expectBetween (./.index.js:39:18)\n        at expectTolerance (./.index.js:51:3)\n        at ./task-3.spec.js:58:9\n  3) [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ───────────────────────────────\n    Error: expect(received).toBeTruthy()\n    Received: false\n      68 |   // console.log({ strokes })\n      69 |\n    > 70 |   await expect(hasUniqueValues(strokes)).toBeTruthy()\n         |                                          ^\n      71 | })\n      72 |\n        at ./task-3.spec.js:70:42\n    Error Context: test-results/task-3-LineChart-line-colors-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-3.spec.js:36:1 › LineChart | datasets layout ────────────────────────────\n    [chromium] › test/task-3.spec.js:52:1 › LineChart | datasets layout 2 ──────────────────────────\n    [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ────────────────────────────────\n  8 passed (1.8s)"
}
```
        
        
*Response (1185 outputTokens):*


```js
home/project/common/Chart.js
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
home/project/common/Chart.scss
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
home/project/common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  /**
   * @param {any} config
   */
  constructor(config) {
    super(config)

    const { data } = config
    const { datasets, labels } = data

    const allValues = datasets.flatMap((dataset) => dataset.data)
    const minY = Math.min(...allValues)
    const maxY = Math.max(...allValues)

    const paddingLeft = 0
    const paddingRight = 0
    const paddingTop = 0
    const paddingBottom = 0

    const width = 100
    const height = 70

    const plotWidth = width - paddingLeft - paddingRight
    const plotHeight = height - paddingTop - paddingBottom

    const minX = 0
    const maxX = labels.length > 1 ? labels.length - 1 : 1

    const colors = ['red', 'blue', 'green', 'orange', 'purple', 'brown', 'teal', 'magenta', 'gold', 'cyan']

    const datasetsGroup = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasetsGroup.setAttribute('class', 'datasets')
    datasetsGroup.setAttribute('transform', `translate(0, 0)`)
    this.svg.appendChild(datasetsGroup)

    datasets.forEach((dataset, index) => {
      const points = dataset.data.map((value, i) => {
        const xNorm = (i - minX) / (maxX - minX || 1)
        const yNorm = (value - minY) / (maxY - minY || 1)

        const x = paddingLeft + xNorm * plotWidth
        const y = paddingTop + (1 - yNorm) * plotHeight

        return `${x},${y}`
      })

      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.setAttribute('class', `dataset dataset-${index}`)
      polyline.setAttribute('points', points.join(' '))
      polyline.setAttribute('stroke', colors[index % colors.length])
      polyline.setAttribute('fill', 'none')

      datasetsGroup.appendChild(polyline)
    })
  }
}
```
  
  

```scss
home/project/common/config.scss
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
home/project/index.html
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
home/project/index.js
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

    if (chart && chart.svg) {
      root.appendChild(chart.svg)
    }
  }
})
```
  
  

```scss
home/project/index.scss
@use './common/config';
@use './common/Chart';
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/svg-chart@0.0.1 test
> npx @web-bench/test-util 3
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec 
Running 11 tests using 9 workers
  1) [chromium] › test/task-3.spec.js:36:1 › LineChart | datasets layout ───────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 201.6
    Received:    192
       at ../../../libraries/test-util/.index.js:39
      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
    > 39 | }
         |  ^
      40 |
      41 | /**
      42 |  * @param {number} actual
        at expectBetween (./.index.js:39:18)
        at expectTolerance (./.index.js:51:3)
        at ./task-3.spec.js:49:9
  2) [chromium] › test/task-3.spec.js:52:1 › LineChart | datasets layout 2 ─────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 201.6
    Received:    192
       at ../../../libraries/test-util/.index.js:39
      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
    > 39 | }
         |  ^
      40 |
      41 | /**
      42 |  * @param {number} actual
        at expectBetween (./.index.js:39:18)
        at expectTolerance (./.index.js:51:3)
        at ./task-3.spec.js:58:9
  3) [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ───────────────────────────────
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
  3 failed
    [chromium] › test/task-3.spec.js:36:1 › LineChart | datasets layout ────────────────────────────
    [chromium] › test/task-3.spec.js:52:1 › LineChart | datasets layout 2 ──────────────────────────
    [chromium] › test/task-3.spec.js:61:1 › LineChart | line colors ────────────────────────────────
  8 passed (1.9s)


			  
			  
