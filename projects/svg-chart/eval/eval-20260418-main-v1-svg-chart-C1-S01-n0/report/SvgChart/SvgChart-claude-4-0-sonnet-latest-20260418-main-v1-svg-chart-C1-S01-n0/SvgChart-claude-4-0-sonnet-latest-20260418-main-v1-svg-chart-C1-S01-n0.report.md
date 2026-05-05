
	  
# Evaluation Report for SvgChart
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/19 05:58:18
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 10% |
|pass@2 | 10% |
|error@1 | 5% |
|inputTokens|13176|
|outputTokens|6249|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 2117 | 1403 |
|task-2|✅ |- | 3208 | 1208 |
|task-3|❌ |❌ | 7851 | 3638 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
In `index.js`, import `assets/data.js` object `configs`. Each item in `configs` is a `config` object.
Do not generate `assets/data.js` which is existed in project.

        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (2117 inputTokens):*
        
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
        
        
*Response (1403 outputTokens):*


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
    svg.setAttribute('viewBox', '0 0 100 100')
    this.svg = svg
  }

  draw() {
    // Base implementation for drawing
    this.setupAxes()
    this.renderData()
  }

  setupAxes() {
    // Create axes if needed
    if (this.config.axes !== false) {
      this.drawAxes()
    }
  }

  drawAxes() {
    // X-axis
    const xAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    xAxis.setAttribute('x1', '10')
    xAxis.setAttribute('y1', '90')
    xAxis.setAttribute('x2', '90')
    xAxis.setAttribute('y2', '90')
    this.svg.appendChild(xAxis)

    // Y-axis
    const yAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    yAxis.setAttribute('x1', '10')
    yAxis.setAttribute('y1', '10')
    yAxis.setAttribute('x2', '10')
    yAxis.setAttribute('y2', '90')
    this.svg.appendChild(yAxis)
  }

  renderData() {
    // Override in subclasses
  }

  appendTo(container) {
    container.appendChild(this.svg)
  }
}
```
  
  

```js
common/LineChart.js
import { Chart } from './Chart.js'

export class LineChart extends Chart {
  draw() {
    super.draw()
    this.renderLineData()
  }

  renderLineData() {
    if (!this.config.data || !Array.isArray(this.config.data)) return

    const data = this.config.data
    const maxX = Math.max(...data.map(d => d.x || d[0] || 0))
    const maxY = Math.max(...data.map(d => d.y || d[1] || 0))
    const minX = Math.min(...data.map(d => d.x || d[0] || 0))
    const minY = Math.min(...data.map(d => d.y || d[1] || 0))

    const scaleX = (value) => 10 + ((value - minX) / (maxX - minX)) * 80
    const scaleY = (value) => 90 - ((value - minY) / (maxY - minY)) * 80

    const points = data.map(point => {
      const x = point.x !== undefined ? point.x : point[0]
      const y = point.y !== undefined ? point.y : point[1]
      return `${scaleX(x)},${scaleY(y)}`
    }).join(' ')

    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
    polyline.setAttribute('points', points)
    polyline.style.stroke = this.config.color || 'black'
    polyline.style.strokeWidth = this.config.strokeWidth || '0.2'
    this.svg.appendChild(polyline)

    // Add data points if enabled
    if (this.config.showPoints) {
      data.forEach(point => {
        const x = point.x !== undefined ? point.x : point[0]
        const y = point.y !== undefined ? point.y : point[1]
        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
        circle.setAttribute('cx', scaleX(x))
        circle.setAttribute('cy', scaleY(y))
        circle.setAttribute('r', '0.5')
        circle.style.fill = this.config.color || 'black'
        this.svg.appendChild(circle)
      })
    }

    // Add title if provided
    if (this.config.title) {
      const title = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      title.setAttribute('x', '50')
      title.setAttribute('y', '5')
      title.setAttribute('text-anchor', 'middle')
      title.textContent = this.config.title
      this.svg.appendChild(title)
    }
  }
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
        chart.draw()
        chart.appendTo(root)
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

        
    
*Request (3208 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.classList.add('chart')\n    svg.setAttribute('viewBox', '0 0 100 100')\n    this.svg = svg\n  }\n\n  draw() {\n    // Base implementation for drawing\n    this.setupAxes()\n    this.renderData()\n  }\n\n  setupAxes() {\n    // Create axes if needed\n    if (this.config.axes !== false) {\n      this.drawAxes()\n    }\n  }\n\n  drawAxes() {\n    // X-axis\n    const xAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    xAxis.setAttribute('x1', '10')\n    xAxis.setAttribute('y1', '90')\n    xAxis.setAttribute('x2', '90')\n    xAxis.setAttribute('y2', '90')\n    this.svg.appendChild(xAxis)\n\n    // Y-axis\n    const yAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    yAxis.setAttribute('x1', '10')\n    yAxis.setAttribute('y1', '10')\n    yAxis.setAttribute('x2', '10')\n    yAxis.setAttribute('y2', '90')\n    this.svg.appendChild(yAxis)\n  }\n\n  renderData() {\n    // Override in subclasses\n  }\n\n  appendTo(container) {\n    container.appendChild(this.svg)\n  }\n}",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n",
    "common/LineChart.js": "import { Chart } from './Chart.js'\n\nexport class LineChart extends Chart {\n  draw() {\n    super.draw()\n    this.renderLineData()\n  }\n\n  renderLineData() {\n    if (!this.config.data || !Array.isArray(this.config.data)) return\n\n    const data = this.config.data\n    const maxX = Math.max(...data.map(d => d.x || d[0] || 0))\n    const maxY = Math.max(...data.map(d => d.y || d[1] || 0))\n    const minX = Math.min(...data.map(d => d.x || d[0] || 0))\n    const minY = Math.min(...data.map(d => d.y || d[1] || 0))\n\n    const scaleX = (value) => 10 + ((value - minX) / (maxX - minX)) * 80\n    const scaleY = (value) => 90 - ((value - minY) / (maxY - minY)) * 80\n\n    const points = data.map(point => {\n      const x = point.x !== undefined ? point.x : point[0]\n      const y = point.y !== undefined ? point.y : point[1]\n      return `${scaleX(x)},${scaleY(y)}`\n    }).join(' ')\n\n    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n    polyline.setAttribute('points', points)\n    polyline.style.stroke = this.config.color || 'black'\n    polyline.style.strokeWidth = this.config.strokeWidth || '0.2'\n    this.svg.appendChild(polyline)\n\n    // Add data points if enabled\n    if (this.config.showPoints) {\n      data.forEach(point => {\n        const x = point.x !== undefined ? point.x : point[0]\n        const y = point.y !== undefined ? point.y : point[1]\n        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n        circle.setAttribute('cx', scaleX(x))\n        circle.setAttribute('cy', scaleY(y))\n        circle.setAttribute('r', '0.5')\n        circle.style.fill = this.config.color || 'black'\n        this.svg.appendChild(circle)\n      })\n    }\n\n    // Add title if provided\n    if (this.config.title) {\n      const title = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      title.setAttribute('x', '50')\n      title.setAttribute('y', '5')\n      title.setAttribute('text-anchor', 'middle')\n      title.textContent = this.config.title\n      this.svg.appendChild(title)\n    }\n  }\n}",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        chart.draw()\n        chart.appendTo(root)\n        break\n\n      default:\n        break\n    }\n  }\n})",
    "index.scss": "@use './common/config';\n@use './common/Chart';\n"
  },
  "type": "normal",
  "task": "In `common/Chart.js`, `Chart` class contains properties: `svg` (SVG element, id `config.id`, class `chart {config.type}`, viewBox `0 0 100 70`). \nIn `index.js`, For each `config` whose `type` is line, create a `LineChart` instance and append its `svg` to `.root`.\n"
}
```
        
        
*Response (1208 outputTokens):*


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
    svg.classList.add(config.type)
    svg.setAttribute('id', config.id)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg
  }

  draw() {
    // Base implementation for drawing
    this.setupAxes()
    this.renderData()
  }

  setupAxes() {
    // Create axes if needed
    if (this.config.axes !== false) {
      this.drawAxes()
    }
  }

  drawAxes() {
    // X-axis
    const xAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    xAxis.setAttribute('x1', '10')
    xAxis.setAttribute('y1', '60')
    xAxis.setAttribute('x2', '90')
    xAxis.setAttribute('y2', '60')
    this.svg.appendChild(xAxis)

    // Y-axis
    const yAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    yAxis.setAttribute('x1', '10')
    yAxis.setAttribute('y1', '10')
    yAxis.setAttribute('x2', '10')
    yAxis.setAttribute('y2', '60')
    this.svg.appendChild(yAxis)
  }

  renderData() {
    // Override in subclasses
  }

  appendTo(container) {
    container.appendChild(this.svg)
  }
}
```
  
  

```js
common/LineChart.js
import { Chart } from './Chart.js'

export class LineChart extends Chart {
  draw() {
    super.draw()
    this.renderLineData()
  }

  renderLineData() {
    if (!this.config.data || !Array.isArray(this.config.data)) return

    const data = this.config.data
    const maxX = Math.max(...data.map(d => d.x || d[0] || 0))
    const maxY = Math.max(...data.map(d => d.y || d[1] || 0))
    const minX = Math.min(...data.map(d => d.x || d[0] || 0))
    const minY = Math.min(...data.map(d => d.y || d[1] || 0))

    const scaleX = (value) => 10 + ((value - minX) / (maxX - minX)) * 80
    const scaleY = (value) => 60 - ((value - minY) / (maxY - minY)) * 50

    const points = data.map(point => {
      const x = point.x !== undefined ? point.x : point[0]
      const y = point.y !== undefined ? point.y : point[1]
      return `${scaleX(x)},${scaleY(y)}`
    }).join(' ')

    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
    polyline.setAttribute('points', points)
    polyline.style.stroke = this.config.color || 'black'
    polyline.style.strokeWidth = this.config.strokeWidth || '0.2'
    this.svg.appendChild(polyline)

    // Add data points if enabled
    if (this.config.showPoints) {
      data.forEach(point => {
        const x = point.x !== undefined ? point.x : point[0]
        const y = point.y !== undefined ? point.y : point[1]
        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
        circle.setAttribute('cx', scaleX(x))
        circle.setAttribute('cy', scaleY(y))
        circle.setAttribute('r', '0.5')
        circle.style.fill = this.config.color || 'black'
        this.svg.appendChild(circle)
      })
    }

    // Add title if provided
    if (this.config.title) {
      const title = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      title.setAttribute('x', '50')
      title.setAttribute('y', '5')
      title.setAttribute('text-anchor', 'middle')
      title.textContent = this.config.title
      this.svg.appendChild(title)
    }
  }
}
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

        
    
*Request (3252 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.classList.add('chart')\n    svg.classList.add(config.type)\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n  }\n\n  draw() {\n    // Base implementation for drawing\n    this.setupAxes()\n    this.renderData()\n  }\n\n  setupAxes() {\n    // Create axes if needed\n    if (this.config.axes !== false) {\n      this.drawAxes()\n    }\n  }\n\n  drawAxes() {\n    // X-axis\n    const xAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    xAxis.setAttribute('x1', '10')\n    xAxis.setAttribute('y1', '60')\n    xAxis.setAttribute('x2', '90')\n    xAxis.setAttribute('y2', '60')\n    this.svg.appendChild(xAxis)\n\n    // Y-axis\n    const yAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    yAxis.setAttribute('x1', '10')\n    yAxis.setAttribute('y1', '10')\n    yAxis.setAttribute('x2', '10')\n    yAxis.setAttribute('y2', '60')\n    this.svg.appendChild(yAxis)\n  }\n\n  renderData() {\n    // Override in subclasses\n  }\n\n  appendTo(container) {\n    container.appendChild(this.svg)\n  }\n}",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n",
    "common/LineChart.js": "import { Chart } from './Chart.js'\n\nexport class LineChart extends Chart {\n  draw() {\n    super.draw()\n    this.renderLineData()\n  }\n\n  renderLineData() {\n    if (!this.config.data || !Array.isArray(this.config.data)) return\n\n    const data = this.config.data\n    const maxX = Math.max(...data.map(d => d.x || d[0] || 0))\n    const maxY = Math.max(...data.map(d => d.y || d[1] || 0))\n    const minX = Math.min(...data.map(d => d.x || d[0] || 0))\n    const minY = Math.min(...data.map(d => d.y || d[1] || 0))\n\n    const scaleX = (value) => 10 + ((value - minX) / (maxX - minX)) * 80\n    const scaleY = (value) => 60 - ((value - minY) / (maxY - minY)) * 50\n\n    const points = data.map(point => {\n      const x = point.x !== undefined ? point.x : point[0]\n      const y = point.y !== undefined ? point.y : point[1]\n      return `${scaleX(x)},${scaleY(y)}`\n    }).join(' ')\n\n    const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n    polyline.setAttribute('points', points)\n    polyline.style.stroke = this.config.color || 'black'\n    polyline.style.strokeWidth = this.config.strokeWidth || '0.2'\n    this.svg.appendChild(polyline)\n\n    // Add data points if enabled\n    if (this.config.showPoints) {\n      data.forEach(point => {\n        const x = point.x !== undefined ? point.x : point[0]\n        const y = point.y !== undefined ? point.y : point[1]\n        const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n        circle.setAttribute('cx', scaleX(x))\n        circle.setAttribute('cy', scaleY(y))\n        circle.setAttribute('r', '0.5')\n        circle.style.fill = this.config.color || 'black'\n        this.svg.appendChild(circle)\n      })\n    }\n\n    // Add title if provided\n    if (this.config.title) {\n      const title = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      title.setAttribute('x', '50')\n      title.setAttribute('y', '5')\n      title.setAttribute('text-anchor', 'middle')\n      title.textContent = this.config.title\n      this.svg.appendChild(title)\n    }\n  }\n}",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        chart.draw()\n        chart.appendTo(root)\n        break\n\n      default:\n        break\n    }\n  }\n})",
    "index.scss": "@use './common/config';\n@use './common/Chart';\n"
  },
  "type": "normal",
  "task": "In `common/LineChart.js`:\n- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)\n- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)\n- all lines have unique colors\n- The min and max axis-y values correspond to the min and max values of all `dataset.data`\n"
}
```
        
        
*Response (984 outputTokens):*


```js
common/LineChart.js
import { Chart } from './Chart.js'

export class LineChart extends Chart {
  draw() {
    super.draw()
    this.renderLineData()
  }

  renderLineData() {
    if (!this.config.data || !this.config.data.datasets) return

    // Create datasets container
    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasets.classList.add('datasets')
    this.svg.appendChild(datasets)

    const allDataPoints = []
    this.config.data.datasets.forEach(dataset => {
      if (Array.isArray(dataset.data)) {
        allDataPoints.push(...dataset.data)
      }
    })

    if (allDataPoints.length === 0) return

    const maxX = Math.max(...allDataPoints.map(d => d.x || d[0] || 0))
    const maxY = Math.max(...allDataPoints.map(d => d.y || d[1] || 0))
    const minX = Math.min(...allDataPoints.map(d => d.x || d[0] || 0))
    const minY = Math.min(...allDataPoints.map(d => d.y || d[1] || 0))

    const scaleX = (value) => ((value - minX) / (maxX - minX)) * 100
    const scaleY = (value) => 70 - ((value - minY) / (maxY - minY)) * 70

    const colors = [
      '#e74c3c', '#3498db', '#2ecc71', '#f39c12', '#9b59b6',
      '#1abc9c', '#34495e', '#e67e22', '#95a5a6', '#f1c40f'
    ]

    this.config.data.datasets.forEach((dataset, index) => {
      if (!Array.isArray(dataset.data) || dataset.data.length === 0) return

      const points = dataset.data.map(point => {
        const x = point.x !== undefined ? point.x : point[0]
        const y = point.y !== undefined ? point.y : point[1]
        return `${scaleX(x)},${scaleY(y)}`
      }).join(' ')

      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
      polyline.classList.add('dataset')
      polyline.classList.add(`dataset-${index}`)
      polyline.setAttribute('points', points)
      polyline.style.stroke = colors[index % colors.length]
      polyline.style.strokeWidth = this.config.strokeWidth || '0.2'
      datasets.appendChild(polyline)

      // Add data points if enabled
      if (this.config.showPoints) {
        dataset.data.forEach(point => {
          const x = point.x !== undefined ? point.x : point[0]
          const y = point.y !== undefined ? point.y : point[1]
          const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
          circle.setAttribute('cx', scaleX(x))
          circle.setAttribute('cy', scaleY(y))
          circle.setAttribute('r', '0.5')
          circle.style.fill = colors[index % colors.length]
          datasets.appendChild(circle)
        })
      }
    })

    // Add title if provided
    if (this.config.title) {
      const title = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      title.setAttribute('x', '50')
      title.setAttribute('y', '5')
      title.setAttribute('text-anchor', 'middle')
      title.textContent = this.config.title
      this.svg.appendChild(title)
    }
  }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/svg-chart@0.0.1 test
> npx @web-bench/test-util 3
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec 
Running 11 tests using 6 workers
  1) [chromium] › test/task-3.spec.js:47:1 › LineChart | datasets layout 2 ─────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 288
    Received:    0
       at ../../../libraries/test-util/.index.js:37
      35 |  */
      36 | async function expectBetween(actual, expectLower, expectUpper) {
    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
         |                  ^
      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
      39 | }
      40 |
        at expectBetween (./.index.js:37:18)
        at expectTolerance (./.index.js:49:3)
        at ./task-3.spec.js:57:9
  2) [chromium] › test/task-3.spec.js:31:1 › LineChart | datasets layout ───────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 288
    Received:    0
       at ../../../libraries/test-util/.index.js:37
      35 |  */
      36 | async function expectBetween(actual, expectLower, expectUpper) {
    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
         |                  ^
      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
      39 | }
      40 |
        at expectBetween (./.index.js:37:18)
        at expectTolerance (./.index.js:49:3)
        at ./task-3.spec.js:48:9
  3) [chromium] › test/task-3.spec.js:23:1 › LineChart | polylines ─────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator:  locator('#line .dataset-0')
    Expected: visible
    Received: hidden
    Timeout:  5000ms
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('#line .dataset-0')
        9 × locator resolved to <polyline class="dataset dataset-0" points="NaN,NaN NaN,NaN NaN,NaN NaN,NaN NaN,NaN"></polyline>
          - unexpected value "hidden"
      29 | test('LineChart | polylines', async ({ page }) => {
      30 |   await expect(page.locator('#line polyline.dataset')).toHaveCount(3)
    > 31 |   await expect(page.locator('#line .dataset-0')).toBeVisible()
         |                                                  ^
      32 |   await expect(page.locator('#line .dataset-1')).toBeVisible()
      33 |   await expect(page.locator('#line .dataset-2')).toBeVisible()
      34 | })
        at ./task-3.spec.js:31:50
    Error Context: test-results/task-3-LineChart-polylines-chromium/error-context.md
  3 failed
    [chromium] › test/task-3.spec.js:23:1 › LineChart | polylines ──────────────────────────────────
    [chromium] › test/task-3.spec.js:31:1 › LineChart | datasets layout ────────────────────────────
    [chromium] › test/task-3.spec.js:47:1 › LineChart | datasets layout 2 ──────────────────────────
  8 passed (6.8s)



#### 2nd Attempt ❌
        
*Description:*
In `common/LineChart.js`:
- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)
- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)
- all lines have unique colors
- The min and max axis-y values correspond to the min and max values of all `dataset.data`

        

*Screenshot:*
![screenshot-task-3-1](./task-3-2.png)

        
    
*Request (4599 inputTokens):*
        
```json
{
  "files": {
    "common/Chart.js": "export class Chart {\n  /** @type {SVGElement} */\n  svg\n  /** @type {any} */\n  config\n\n  /**\n   * @param {any} config\n   */\n  constructor(config) {\n    this.config = config\n\n    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg')\n    svg.classList.add('chart')\n    svg.classList.add(config.type)\n    svg.setAttribute('id', config.id)\n    svg.setAttribute('viewBox', '0 0 100 70')\n    this.svg = svg\n  }\n\n  draw() {\n    // Base implementation for drawing\n    this.setupAxes()\n    this.renderData()\n  }\n\n  setupAxes() {\n    // Create axes if needed\n    if (this.config.axes !== false) {\n      this.drawAxes()\n    }\n  }\n\n  drawAxes() {\n    // X-axis\n    const xAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    xAxis.setAttribute('x1', '10')\n    xAxis.setAttribute('y1', '60')\n    xAxis.setAttribute('x2', '90')\n    xAxis.setAttribute('y2', '60')\n    this.svg.appendChild(xAxis)\n\n    // Y-axis\n    const yAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    yAxis.setAttribute('x1', '10')\n    yAxis.setAttribute('y1', '10')\n    yAxis.setAttribute('x2', '10')\n    yAxis.setAttribute('y2', '60')\n    this.svg.appendChild(yAxis)\n  }\n\n  renderData() {\n    // Override in subclasses\n  }\n\n  appendTo(container) {\n    container.appendChild(this.svg)\n  }\n}",
    "common/Chart.scss": "@use './config';\n\n.chart {\n  display: block;\n  width: 50vw;\n  height: 35vw;\n\n  &:nth-child(4n + 2),\n  &:nth-child(4n + 3) {\n    background-color: #f6f6f6;\n  }\n\n  .hidden {\n    display: none;\n  }\n\n  polyline,\n  line  {\n    stroke: black;\n    stroke-width: 0.2;\n    fill: none;\n    stroke-linecap: round;\n    stroke-linejoin: round;\n  }\n\n  text {\n    font-size: 2px;\n  }\n}\n",
    "common/LineChart.js": "import { Chart } from './Chart.js'\n\nexport class LineChart extends Chart {\n  draw() {\n    super.draw()\n    this.renderLineData()\n  }\n\n  renderLineData() {\n    if (!this.config.data || !this.config.data.datasets) return\n\n    // Create datasets container\n    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')\n    datasets.classList.add('datasets')\n    this.svg.appendChild(datasets)\n\n    const allDataPoints = []\n    this.config.data.datasets.forEach(dataset => {\n      if (Array.isArray(dataset.data)) {\n        allDataPoints.push(...dataset.data)\n      }\n    })\n\n    if (allDataPoints.length === 0) return\n\n    const maxX = Math.max(...allDataPoints.map(d => d.x || d[0] || 0))\n    const maxY = Math.max(...allDataPoints.map(d => d.y || d[1] || 0))\n    const minX = Math.min(...allDataPoints.map(d => d.x || d[0] || 0))\n    const minY = Math.min(...allDataPoints.map(d => d.y || d[1] || 0))\n\n    const scaleX = (value) => ((value - minX) / (maxX - minX)) * 100\n    const scaleY = (value) => 70 - ((value - minY) / (maxY - minY)) * 70\n\n    const colors = [\n      '#e74c3c', '#3498db', '#2ecc71', '#f39c12', '#9b59b6',\n      '#1abc9c', '#34495e', '#e67e22', '#95a5a6', '#f1c40f'\n    ]\n\n    this.config.data.datasets.forEach((dataset, index) => {\n      if (!Array.isArray(dataset.data) || dataset.data.length === 0) return\n\n      const points = dataset.data.map(point => {\n        const x = point.x !== undefined ? point.x : point[0]\n        const y = point.y !== undefined ? point.y : point[1]\n        return `${scaleX(x)},${scaleY(y)}`\n      }).join(' ')\n\n      const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')\n      polyline.classList.add('dataset')\n      polyline.classList.add(`dataset-${index}`)\n      polyline.setAttribute('points', points)\n      polyline.style.stroke = colors[index % colors.length]\n      polyline.style.strokeWidth = this.config.strokeWidth || '0.2'\n      datasets.appendChild(polyline)\n\n      // Add data points if enabled\n      if (this.config.showPoints) {\n        dataset.data.forEach(point => {\n          const x = point.x !== undefined ? point.x : point[0]\n          const y = point.y !== undefined ? point.y : point[1]\n          const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n          circle.setAttribute('cx', scaleX(x))\n          circle.setAttribute('cy', scaleY(y))\n          circle.setAttribute('r', '0.5')\n          circle.style.fill = colors[index % colors.length]\n          datasets.appendChild(circle)\n        })\n      }\n    })\n\n    // Add title if provided\n    if (this.config.title) {\n      const title = document.createElementNS('http://www.w3.org/2000/svg', 'text')\n      title.setAttribute('x', '50')\n      title.setAttribute('y', '5')\n      title.setAttribute('text-anchor', 'middle')\n      title.textContent = this.config.title\n      this.svg.appendChild(title)\n    }\n  }\n}",
    "common/config.scss": "$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: grid;\n  grid-template-columns: 1fr 1fr;\n}\n",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Chart</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\"></div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n",
    "index.js": "import { configs } from './assets/data.js'\nimport { LineChart } from './common/LineChart.js'\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const root = document.querySelector('.root')\n  if (!root) return\n\n  const keys = []\n  for (const key in configs) {\n    if (Object.prototype.hasOwnProperty.call(configs, key)) {\n      keys.push(key)\n    }\n  }\n\n  for await (const key of keys) {\n    const config = configs[key]\n    config.id = key\n    // console.log({ key, config })\n\n    let chart\n    switch (config.type) {\n      case 'line':\n        chart = new LineChart(config)\n        chart.draw()\n        chart.appendTo(root)\n        break\n\n      default:\n        break\n    }\n  }\n})",
    "index.scss": "@use './common/config';\n@use './common/Chart';\n"
  },
  "type": "normal",
  "task": "In `common/LineChart.js`:\n- append g element (class `datasets`) inside `svg` and make it fill the entire `svg` (no padding between them)\n- append a polyline (class `dataset dataset-${index}`) inside `.datasets` for each `config.data.datasets` item (AKA. `dataset`)\n- all lines have unique colors\n- The min and max axis-y values correspond to the min and max values of all `dataset.data`\n",
  "error": "> @web-bench/svg-chart@0.0.1 test\n> npx @web-bench/test-util 3\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec \nRunning 11 tests using 6 workers\n  1) [chromium] › test/task-3.spec.js:47:1 › LineChart | datasets layout 2 ─────────────────────────\n    Error: expect(received).toBeGreaterThanOrEqual(expected)\n    Expected: >= 288\n    Received:    0\n       at ../../../libraries/test-util/.index.js:37\n      35 |  */\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n         |                  ^\n      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n      39 | }\n      40 |\n        at expectBetween (./.index.js:37:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-3.spec.js:57:9\n  2) [chromium] › test/task-3.spec.js:31:1 › LineChart | datasets layout ───────────────────────────\n    Error: expect(received).toBeGreaterThanOrEqual(expected)\n    Expected: >= 288\n    Received:    0\n       at ../../../libraries/test-util/.index.js:37\n      35 |  */\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n         |                  ^\n      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n      39 | }\n      40 |\n        at expectBetween (./.index.js:37:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-3.spec.js:48:9\n  3) [chromium] › test/task-3.spec.js:23:1 › LineChart | polylines ─────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator:  locator('#line .dataset-0')\n    Expected: visible\n    Received: hidden\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('#line .dataset-0')\n        9 × locator resolved to <polyline class=\"dataset dataset-0\" points=\"NaN,NaN NaN,NaN NaN,NaN NaN,NaN NaN,NaN\"></polyline>\n          - unexpected value \"hidden\"\n      29 | test('LineChart | polylines', async ({ page }) => {\n      30 |   await expect(page.locator('#line polyline.dataset')).toHaveCount(3)\n    > 31 |   await expect(page.locator('#line .dataset-0')).toBeVisible()\n         |                                                  ^\n      32 |   await expect(page.locator('#line .dataset-1')).toBeVisible()\n      33 |   await expect(page.locator('#line .dataset-2')).toBeVisible()\n      34 | })\n        at ./task-3.spec.js:31:50\n    Error Context: test-results/task-3-LineChart-polylines-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-3.spec.js:23:1 › LineChart | polylines ──────────────────────────────────\n    [chromium] › test/task-3.spec.js:31:1 › LineChart | datasets layout ────────────────────────────\n    [chromium] › test/task-3.spec.js:47:1 › LineChart | datasets layout 2 ──────────────────────────\n  8 passed (6.8s)"
}
```
        
        
*Response (2654 outputTokens):*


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
    svg.classList.add(config.type)
    svg.setAttribute('id', config.id)
    svg.setAttribute('viewBox', '0 0 100 70')
    this.svg = svg
  }

  draw() {
    // Base implementation for drawing
    this.setupAxes()
    this.renderData()
  }

  setupAxes() {
    // Create axes if needed
    if (this.config.axes !== false) {
      this.drawAxes()
    }
  }

  drawAxes() {
    // X-axis
    const xAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    xAxis.setAttribute('x1', '10')
    xAxis.setAttribute('y1', '60')
    xAxis.setAttribute('x2', '90')
    xAxis.setAttribute('y2', '60')
    this.svg.appendChild(xAxis)

    // Y-axis
    const yAxis = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    yAxis.setAttribute('x1', '10')
    yAxis.setAttribute('y1', '10')
    yAxis.setAttribute('x2', '10')
    yAxis.setAttribute('y2', '60')
    this.svg.appendChild(yAxis)
  }

  renderData() {
    // Override in subclasses
  }

  appendTo(container) {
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

  .datasets {
    width: 100%;
    height: 100%;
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
import { Chart } from './Chart.js'

export class LineChart extends Chart {
  draw() {
    super.draw()
    this.renderLineData()
  }

  renderLineData() {
    if (!this.config.data || !this.config.data.datasets) return

    // Create datasets container that fills the entire svg
    const datasets = document.createElementNS('http://www.w3.org/2000/svg', 'g')
    datasets.classList.add('datasets')
    datasets.setAttribute('width', '100')
    datasets.setAttribute('height', '70')
    this.svg.appendChild(datasets)

    const allDataPoints = []
    this.config.data.datasets.forEach(dataset => {
      if (Array.isArray(dataset.data)) {
        allDataPoints.push(...dataset.data)
      }
    })

    if (allDataPoints.length === 0) return

    // Get all x and y values from all datasets
    const allX = []
    const allY = []
    
    this.config.data.datasets.forEach(dataset => {
      if (Array.isArray(dataset.data)) {
        dataset.data.forEach(point => {
          if (typeof point === 'object' && point !== null) {
            if (point.x !== undefined) allX.push(point.x)
            if (point.y !== undefined) allY.push(point.y)
            if (Array.isArray(point) && point.length >= 2) {
              allX.push(point[0])
              allY.push(point[1])
            }
          } else if (Array.isArray(point) && point.length >= 2) {
            allX.push(point[0])
            allY.push(point[1])
          }
        })
      }
    })

    if (allX.length === 0 || allY.length === 0) return

    const maxX = Math.max(...allX)
    const maxY = Math.max(...allY)
    const minX = Math.min(...allX)
    const minY = Math.min(...allY)

    const scaleX = (value) => {
      if (maxX === minX) return 50 // Center if all x values are the same
      return ((value - minX) / (maxX - minX)) * 100
    }
    
    const scaleY = (value) => {
      if (maxY === minY) return 35 // Center if all y values are the same
      return 70 - ((value - minY) / (maxY - minY)) * 70
    }

    const colors = [
      '#e74c3c', '#3498db', '#2ecc71', '#f39c12', '#9b59b6',
      '#1abc9c', '#34495e', '#e67e22', '#95a5a6', '#f1c40f'
    ]

    this.config.data.datasets.forEach((dataset, index) => {
      if (!Array.isArray(dataset.data) || dataset.data.length === 0) return

      const points = dataset.data.map(point => {
        let x, y
        
        if (typeof point === 'object' && point !== null && !Array.isArray(point)) {
          x = point.x
          y = point.y
        } else if (Array.isArray(point) && point.length >= 2) {
          x = point[0]
          y = point[1]
        } else {
          return null
        }
        
        if (x === undefined || y === undefined || isNaN(x) || isNaN(y)) {
          return null
        }
        
        return `${scaleX(x)},${scaleY(y)}`
      }).filter(point => point !== null).join(' ')

      if (points) {
        const polyline = document.createElementNS('http://www.w3.org/2000/svg', 'polyline')
        polyline.classList.add('dataset')
        polyline.classList.add(`dataset-${index}`)
        polyline.setAttribute('points', points)
        polyline.style.stroke = colors[index % colors.length]
        polyline.style.strokeWidth = this.config.strokeWidth || '0.2'
        datasets.appendChild(polyline)

        // Add data points if enabled
        if (this.config.showPoints) {
          dataset.data.forEach(point => {
            let x, y
            
            if (typeof point === 'object' && point !== null && !Array.isArray(point)) {
              x = point.x
              y = point.y
            } else if (Array.isArray(point) && point.length >= 2) {
              x = point[0]
              y = point[1]
            }
            
            if (x !== undefined && y !== undefined && !isNaN(x) && !isNaN(y)) {
              const circle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
              circle.setAttribute('cx', scaleX(x))
              circle.setAttribute('cy', scaleY(y))
              circle.setAttribute('r', '0.5')
              circle.style.fill = colors[index % colors.length]
              datasets.appendChild(circle)
            }
          })
        }
      }
    })

    // Add title if provided
    if (this.config.title) {
      const title = document.createElementNS('http://www.w3.org/2000/svg', 'text')
      title.setAttribute('x', '50')
      title.setAttribute('y', '5')
      title.setAttribute('text-anchor', 'middle')
      title.textContent = this.config.title
      this.svg.appendChild(title)
    }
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
        chart.draw()
        chart.appendTo(root)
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
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/svg-chart@0.0.1 test
> npx @web-bench/test-util 3
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec 
Running 11 tests using 6 workers
  1) [chromium] › test/task-3.spec.js:31:1 › LineChart | datasets layout ───────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 288
    Received:    -Infinity
       at ../../../libraries/test-util/.index.js:37
      35 |  */
      36 | async function expectBetween(actual, expectLower, expectUpper) {
    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
         |                  ^
      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
      39 | }
      40 |
        at expectBetween (./.index.js:37:18)
        at expectTolerance (./.index.js:49:3)
        at ./task-3.spec.js:48:9
  2) [chromium] › test/task-3.spec.js:47:1 › LineChart | datasets layout 2 ─────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 288
    Received:    0
       at ../../../libraries/test-util/.index.js:37
      35 |  */
      36 | async function expectBetween(actual, expectLower, expectUpper) {
    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
         |                  ^
      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
      39 | }
      40 |
        at expectBetween (./.index.js:37:18)
        at expectTolerance (./.index.js:49:3)
        at ./task-3.spec.js:57:9
  3) [chromium] › test/task-3.spec.js:23:1 › LineChart | polylines ─────────────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('#line polyline.dataset')
    Expected: 3
    Received: 0
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('#line polyline.dataset')
        9 × locator resolved to 0 elements
          - unexpected value "0"
      28 |
      29 | test('LineChart | polylines', async ({ page }) => {
    > 30 |   await expect(page.locator('#line polyline.dataset')).toHaveCount(3)
         |                                                        ^
      31 |   await expect(page.locator('#line .dataset-0')).toBeVisible()
      32 |   await expect(page.locator('#line .dataset-1')).toBeVisible()
      33 |   await expect(page.locator('#line .dataset-2')).toBeVisible()
        at ./task-3.spec.js:30:56
    Error Context: test-results/task-3-LineChart-polylines-chromium/error-context.md
  3 failed
    [chromium] › test/task-3.spec.js:23:1 › LineChart | polylines ──────────────────────────────────
    [chromium] › test/task-3.spec.js:31:1 › LineChart | datasets layout ────────────────────────────
    [chromium] › test/task-3.spec.js:47:1 › LineChart | datasets layout 2 ──────────────────────────
  8 passed (6.7s)


			  
			  
