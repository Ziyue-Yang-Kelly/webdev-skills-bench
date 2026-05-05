
	  
# Evaluation Report for SvgChart
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 10:49:15
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|6762|
|outputTokens|2252|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 1831 | 997 |
|task-2|❌ |❌ | 4931 | 1255 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
In `index.js`, import `assets/data.js` object `configs`. Each item in `configs` is a `config` object.
Do not generate `assets/data.js` which is existed in project.

        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (1831 inputTokens):*
        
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
        
        
*Response (997 outputTokens):*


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
    svg.classList.add('chart')
    this.svg = svg
  }

  draw() {}

  /**
   * Append chart svg to a container element
   * @param {HTMLElement} container
   */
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
  
  

```js
common/LineChart.js
import { Chart } from './Chart'

export class LineChart extends Chart {
  /**
   * @param {any} config
   */
  constructor(config) {
    super(config)
    this.draw()
  }

  draw() {
    const { width = 100, height = 50, data = [] } = this.config

    this.svg.setAttribute('viewBox', `0 0 ${width} ${height}`)

    if (!Array.isArray(data) || data.length === 0) return

    const xs = data.map(d => d.x)
    const ys = data.map(d => d.y)

    const minX = Math.min(...xs)
    const maxX = Math.max(...xs)
    const minY = Math.min(...ys)
    const maxY = Math.max(...ys)

    const norm = v => (v - minX) / (maxX - minX || 1)
    const normY = v => (v - minY) / (maxY - minY || 1)

    const points = data
      .map(d => {
        const x = norm(d.x) * width
        const y = height - normY(d.y) * height
        return `${x},${y}`
      })
      .join(' ')

    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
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
      chart.mount(root)
    }
  }
})
```
  
  

```scss
index.scss
@use './common/config';
@use './common/Chart';
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ❌
        
*Description:*
In `common/Chart.js`, `Chart` class contains properties: `svg` (SVG element, id `config.id`, class `chart {config.type}`, viewBox `0 0 100 70`). 
In `index.js`, For each `config` whose `type` is line, create a `LineChart` instance and append its `svg` to `.root`.

        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (2223 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.classList.add('chart')\n    this.svg = svg\n  }\n\n  draw() {}\n\n  /**\n   * Append chart svg to a container element\n   * @param {HTMLElement} container\n   */\n  mount(container) {\n    container.appendChild(this.svg)\n  }\n}",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}",
    "common/LineChart.js": "import { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    super(config)\n    this.draw()\n  }\n\n  draw() {\n    const { width = 100, height = 50, data = [] } = this.config\n\n    this.svg.setAttribute('viewBox', `0 0 ${width} ${height}`)\n\n    if (!Array.isArray(data) || data.length === 0) return\n\n    const xs = data.map(d => d.x)\n    const ys = data.map(d => d.y)\n\n    const minX = Math.min(...xs)\n    const maxX = Math.max(...xs)\n    const minY = Math.min(...ys)\n    const maxY = Math.max(...ys)\n\n    const norm = v => (v - minX) / (maxX - minX || 1)\n    const normY = v => (v - minY) / (maxY - minY || 1)\n\n    const points = data\n      .map(d => {\n        const x = norm(d.x) * width\n        const y = height - normY(d.y) * height\n        return `${x},${y}`\n      })\n      .join(' ')\n\n    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n    polyline.setAttribute('points', points)\n    this.svg.appendChild(polyline)\n  }\n}",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.mount(root)\n    }\n  }\n})",
    "index.scss": "@use './common/config';\n@use './common/Chart';"
  },
  "type": "normal",
  "task": "In `common/Chart.js`, `Chart` class contains properties: `svg` (SVG element, id `config.id`, class `chart {config.type}`, viewBox `0 0 100 70`). \nIn `index.js`, For each `config` whose `type` is line, create a `LineChart` instance and append its `svg` to `.root`.\n"
}
```
        
        
*Response (206 outputTokens):*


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
    svg.classList.add('chart')
    if (config?.type) {
      svg.classList.add(config.type)
    }
    if (config?.id) {
      svg.setAttribute('id', config.id)
    }
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg
  }

  draw() {}

  /**
   * Append chart svg to a container element
   * @param {HTMLElement} container
   */
  mount(container) {
    container.appendChild(this.svg)
  }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/svg-chart@0.0.1 test
> npx @web-bench/test-util 2
test/init.spec test/task-1.spec test/task-2.spec 
Running 7 tests using 7 workers
  1) [chromium] › test/task-2.spec.js:23:1 › Chart.svg ─────────────────────────────────────────────
    Error: expect(locator).toHaveAttribute(expected) failed
    Locator:  locator('svg#line')
    Expected: "0 0 100 70"
    Received: "0 0 100 50"
    Timeout:  5000ms
    Call log:
      - Expect "toHaveAttribute" with timeout 5000ms
      - waiting for locator('svg#line')
        9 × locator resolved to <svg id="line" class="chart line" viewBox="0 0 100 50"></svg>
          - unexpected value "0 0 100 50"
      27 |   await expect(await page.locator(`svg.chart.line`).count()).toBeGreaterThanOrEqual(1)
      28 |
    > 29 |   await expect(page.locator(`svg#line`)).toHaveAttribute('viewBox', '0 0 100 70')
         |                                          ^
      30 | })
      31 |
      32 | test('LineChart', async ({ page }) => {
        at ./task-2.spec.js:29:42
    Error Context: test-results/task-2-Chart-svg-chromium/error-context.md
  1 failed
    [chromium] › test/task-2.spec.js:23:1 › Chart.svg ──────────────────────────────────────────────
  6 passed (6.7s)



#### 2nd Attempt ❌
        
*Description:*
In `common/Chart.js`, `Chart` class contains properties: `svg` (SVG element, id `config.id`, class `chart {config.type}`, viewBox `0 0 100 70`). 
In `index.js`, For each `config` whose `type` is line, create a `LineChart` instance and append its `svg` to `.root`.

        

*Screenshot:*
![screenshot-task-2-1](./task-2-2.png)

        
    
*Request (2708 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.classList.add('chart')\n    if (config?.type) {\n      svg.classList.add(config.type)\n    }\n    if (config?.id) {\n      svg.setAttribute('id', config.id)\n    }\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n  }\n\n  draw() {}\n\n  /**\n   * Append chart svg to a container element\n   * @param {HTMLElement} container\n   */\n  mount(container) {\n    container.appendChild(this.svg)\n  }\n}",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}",
    "common/LineChart.js": "import { Chart } from './Chart'\n\nexport class LineChart extends Chart {\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    super(config)\n    this.draw()\n  }\n\n  draw() {\n    const { width = 100, height = 50, data = [] } = this.config\n\n    this.svg.setAttribute('viewBox', `0 0 ${width} ${height}`)\n\n    if (!Array.isArray(data) || data.length === 0) return\n\n    const xs = data.map(d => d.x)\n    const ys = data.map(d => d.y)\n\n    const minX = Math.min(...xs)\n    const maxX = Math.max(...xs)\n    const minY = Math.min(...ys)\n    const maxY = Math.max(...ys)\n\n    const norm = v => (v - minX) / (maxX - minX || 1)\n    const normY = v => (v - minY) / (maxY - minY || 1)\n\n    const points = data\n      .map(d => {\n        const x = norm(d.x) * width\n        const y = height - normY(d.y) * height\n        return `${x},${y}`\n      })\n      .join(' ')\n\n    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n    polyline.setAttribute('points', points)\n    this.svg.appendChild(polyline)\n  }\n}",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        break\n\n      default:\n        break\n    }\n\n    if (chart) {\n      chart.mount(root)\n    }\n  }\n})",
    "index.scss": "@use './common/config';\n@use './common/Chart';"
  },
  "type": "normal",
  "task": "In `common/Chart.js`, `Chart` class contains properties: `svg` (SVG element, id `config.id`, class `chart {config.type}`, viewBox `0 0 100 70`). \nIn `index.js`, For each `config` whose `type` is line, create a `LineChart` instance and append its `svg` to `.root`.\n",
  "error": "> @web-bench/svg-chart@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 7 tests using 7 workers\n  1) [chromium] › test/task-2.spec.js:23:1 › Chart.svg ─────────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('svg#line')\n    Expected: \"0 0 100 70\"\n    Received: \"0 0 100 50\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('svg#line')\n        9 × locator resolved to <svg id=\"line\" class=\"chart line\" viewBox=\"0 0 100 50\"></svg>\n          - unexpected value \"0 0 100 50\"\n      27 |   await expect(await page.locator(`svg.chart.line`).count()).toBeGreaterThanOrEqual(1)\n      28 |\n    > 29 |   await expect(page.locator(`svg#line`)).toHaveAttribute('viewBox', '0 0 100 70')\n         |                                          ^\n      30 | })\n      31 |\n      32 | test('LineChart', async ({ page }) => {\n        at ./task-2.spec.js:29:42\n    Error Context: test-results/task-2-Chart-svg-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-2.spec.js:23:1 › Chart.svg ──────────────────────────────────────────────\n  6 passed (6.7s)"
}
```
        
        
*Response (1049 outputTokens):*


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
    svg.classList.add('chart')
    if (config?.type) {
      svg.classList.add(config.type)
    }
    if (config?.id) {
      svg.setAttribute('id', config.id)
    }
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg
  }

  draw() {}

  /**
   * Append chart svg to a container element
   * @param {HTMLElement} container
   */
  mount(container) {
    container.appendChild(this.svg)
  }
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
    this.draw()
  }

  draw() {
    const { width = 100, height = 50, data = [] } = this.config

    if (!Array.isArray(data) || data.length === 0) return

    const xs = data.map(d => d.x)
    const ys = data.map(d => d.y)

    const minX = Math.min(...xs)
    const maxX = Math.max(...xs)
    const minY = Math.min(...ys)
    const maxY = Math.max(...ys)

    const norm = v => (v - minX) / (maxX - minX || 1)
    const normY = v => (v - minY) / (maxY - minY || 1)

    const points = data
      .map(d => {
        const x = norm(d.x) * 100
        const y = 70 - normY(d.y) * 70
        return `${x},${y}`
      })
      .join(' ')

    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
    polyline.setAttribute('points', points)
    this.svg.appendChild(polyline)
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

    if (chart) {
      chart.mount(root)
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
> npx @web-bench/test-util 2
test/init.spec test/task-1.spec test/task-2.spec 
Running 7 tests using 7 workers
  1) [chromium] › test/task-2.spec.js:23:1 › Chart.svg ─────────────────────────────────────────────
    Error: expect(locator).toHaveAttribute(expected) failed
    Locator:  locator('svg#line')
    Expected: "0 0 100 70"
    Received: "0 0 100 50"
    Timeout:  5000ms
    Call log:
      - Expect "toHaveAttribute" with timeout 5000ms
      - waiting for locator('svg#line')
        9 × locator resolved to <svg id="line" class="chart line" viewBox="0 0 100 50"></svg>
          - unexpected value "0 0 100 50"
      27 |   await expect(await page.locator(`svg.chart.line`).count()).toBeGreaterThanOrEqual(1)
      28 |
    > 29 |   await expect(page.locator(`svg#line`)).toHaveAttribute('viewBox', '0 0 100 70')
         |                                          ^
      30 | })
      31 |
      32 | test('LineChart', async ({ page }) => {
        at ./task-2.spec.js:29:42
    Error Context: test-results/task-2-Chart-svg-chromium/error-context.md
  1 failed
    [chromium] › test/task-2.spec.js:23:1 › Chart.svg ──────────────────────────────────────────────
  6 passed (6.6s)


			  
			  
