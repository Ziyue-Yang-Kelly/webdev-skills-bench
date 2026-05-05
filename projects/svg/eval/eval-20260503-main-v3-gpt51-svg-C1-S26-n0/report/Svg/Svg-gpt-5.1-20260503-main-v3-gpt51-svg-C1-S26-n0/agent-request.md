# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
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
  let tempLine = null
  let startPoint = null

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (e) => {
    if (toolkit.operation !== 'line') return

    isDrawing = true
    startPoint = getMousePosition(e)

    tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
    tempLine.setAttribute('x1', startPoint.x)
    tempLine.setAttribute('y1', startPoint.y)
    tempLine.setAttribute('x2', startPoint.x)
    tempLine.setAttribute('y2', startPoint.y)
    tempLine.setAttribute('stroke', toolkit.color)
    tempLine.setAttribute('stroke-width', toolkit.lineWidth)
    tempLine.setAttribute('stroke-linecap', 'round')

    svg.appendChild(tempLine)
  })

  svg.addEventListener('mousemove', (e) => {
    if (!isDrawing || toolkit.operation !== 'line' || !tempLine) return

    const pos = getMousePosition(e)
    tempLine.setAttribute('x2', pos.x)
    tempLine.setAttribute('y2', pos.y)
  })

  const finishDrawing = (e) => {
    if (!isDrawing || toolkit.operation !== 'line') return

    isDrawing = false
    const pos = getMousePosition(e)

    if (tempLine) {
      tempLine.setAttribute('x2', pos.x)
      tempLine.setAttribute('y2', pos.y)

      const x1 = parseFloat(tempLine.getAttribute('x1'))
      const y1 = parseFloat(tempLine.getAttribute('y1'))
      const x2 = parseFloat(tempLine.getAttribute('x2'))
      const y2 = parseFloat(tempLine.getAttribute('y2'))

      if (x1 === x2 && y1 === y2) {
        svg.removeChild(tempLine)
      }
    }

    tempLine = null
    startPoint = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)
})

```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  let isDrawing = false\n  let tempLine = null\n  let startPoint = null\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (e) => {\n    if (toolkit.operation !== 'line') return\n\n    isDrawing = true\n    startPoint = getMousePosition(e)\n\n    tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n    tempLine.setAttribute('x1', startPoint.x)\n    tempLine.setAttribute('y1', startPoint.y)\n    tempLine.setAttribute('x2', startPoint.x)\n    tempLine.setAttribute('y2', startPoint.y)\n    tempLine.setAttribute('stroke', toolkit.color)\n    tempLine.setAttribute('stroke-width', toolkit.lineWidth)\n    tempLine.setAttribute('stroke-linecap', 'round')\n\n    svg.appendChild(tempLine)\n  })\n\n  svg.addEventListener('mousemove', (e) => {\n    if (!isDrawing || toolkit.operation !== 'line' || !tempLine) return\n\n    const pos = getMousePosition(e)\n    tempLine.setAttribute('x2', pos.x)\n    tempLine.setAttribute('y2', pos.y)\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || toolkit.operation !== 'line') return\n\n    isDrawing = false\n    const pos = getMousePosition(e)\n\n    if (tempLine) {\n      tempLine.setAttribute('x2', pos.x)\n      tempLine.setAttribute('y2', pos.y)\n\n      const x1 = parseFloat(tempLine.getAttribute('x1'))\n      const y1 = parseFloat(tempLine.getAttribute('y1'))\n      const x2 = parseFloat(tempLine.getAttribute('x2'))\n      const y2 = parseFloat(tempLine.getAttribute('y2'))\n\n      if (x1 === x2 && y1 === y2) {\n        svg.removeChild(tempLine)\n      }\n    }\n\n    tempLine = null\n    startPoint = null\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
  let tempLine = null
  let startPoint = null
  let tempRect = null

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (e) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      tempLine.setAttribute('x1', startPoint.x)
      tempLine.setAttribute('y1', startPoint.y)
      tempLine.setAttribute('x2', startPoint.x)
      tempLine.setAttribute('y2', startPoint.y)
      tempLine.setAttribute('stroke', toolkit.color)
      tempLine.setAttribute('stroke-width', toolkit.lineWidth)
      tempLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(tempLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', toolkit.color)
      tempRect.setAttribute('stroke-width', toolkit.lineWidth)
      tempRect.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
    }
  })

  svg.addEventListener('mousemove', (e) => {
    if (!isDrawing || !startPoint) return

    const pos = getMousePosition(e)

    if (toolkit.operation === 'line' && tempLine) {
      tempLine.setAttribute('x2', pos.x)
      tempLine.setAttribute('y2', pos.y)
    } else if (toolkit.operation === 'rect' && tempRect) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !startPoint) return

    isDrawing = false
    const pos = getMousePosition(e)

    if (toolkit.operation === 'line') {
      if (tempLine) {
        tempLine.setAttribute('x2', pos.x)
        tempLine.setAttribute('y2', pos.y)

        const x1 = parseFloat(tempLine.getAttribute('x1'))
        const y1 = parseFloat(tempLine.getAttribute('y1'))
        const x2 = parseFloat(tempLine.getAttribute('x2'))
        const y2 = parseFloat(tempLine.getAttribute('y2'))

        if (x1 === x2 && y1 === y2) {
          svg.removeChild(tempLine)
        }
      }

      tempLine = null
    } else if (toolkit.operation === 'rect') {
      if (tempRect) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
        }
      }

      tempRect = null
    }

    startPoint = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)
})
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  let isDrawing = false\n  let tempLine = null\n  let startPoint = null\n  let tempRect = null\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (e) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      tempLine.setAttribute('x1', startPoint.x)\n      tempLine.setAttribute('y1', startPoint.y)\n      tempLine.setAttribute('x2', startPoint.x)\n      tempLine.setAttribute('y2', startPoint.y)\n      tempLine.setAttribute('stroke', toolkit.color)\n      tempLine.setAttribute('stroke-width', toolkit.lineWidth)\n      tempLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(tempLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', toolkit.color)\n      tempRect.setAttribute('stroke-width', toolkit.lineWidth)\n      tempRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n    }\n  })\n\n  svg.addEventListener('mousemove', (e) => {\n    if (!isDrawing || !startPoint) return\n\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line' && tempLine) {\n      tempLine.setAttribute('x2', pos.x)\n      tempLine.setAttribute('y2', pos.y)\n    } else if (toolkit.operation === 'rect' && tempRect) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !startPoint) return\n\n    isDrawing = false\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line') {\n      if (tempLine) {\n        tempLine.setAttribute('x2', pos.x)\n        tempLine.setAttribute('y2', pos.y)\n\n        const x1 = parseFloat(tempLine.getAttribute('x1'))\n        const y1 = parseFloat(tempLine.getAttribute('y1'))\n        const x2 = parseFloat(tempLine.getAttribute('x2'))\n        const y2 = parseFloat(tempLine.getAttribute('y2'))\n\n        if (x1 === x2 && y1 === y2) {\n          svg.removeChild(tempLine)\n        }\n      }\n\n      tempLine = null\n    } else if (toolkit.operation === 'rect') {\n      if (tempRect) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n        }\n      }\n\n      tempRect = null\n    }\n\n    startPoint = null\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label circle, use mouse in canvas to draw a svg circle (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The circle's center is the rect center, radius is the half rect width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
  let tempLine = null
  let startPoint = null
  let tempRect = null
  let tempCircle = null

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (e) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      tempLine.setAttribute('x1', startPoint.x)
      tempLine.setAttribute('y1', startPoint.y)
      tempLine.setAttribute('x2', startPoint.x)
      tempLine.setAttribute('y2', startPoint.y)
      tempLine.setAttribute('stroke', toolkit.color)
      tempLine.setAttribute('stroke-width', toolkit.lineWidth)
      tempLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(tempLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', toolkit.color)
      tempRect.setAttribute('stroke-width', toolkit.lineWidth)
      tempRect.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      tempCircle.setAttribute('cx', startPoint.x)
      tempCircle.setAttribute('cy', startPoint.y)
      tempCircle.setAttribute('r', 0)
      tempCircle.setAttribute('stroke', toolkit.color)
      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)
      tempCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
      svg.appendChild(tempCircle)
    }
  })

  svg.addEventListener('mousemove', (e) => {
    if (!isDrawing || !startPoint) return

    const pos = getMousePosition(e)

    if (toolkit.operation === 'line' && tempLine) {
      tempLine.setAttribute('x2', pos.x)
      tempLine.setAttribute('y2', pos.y)
    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const r = width / 2

      tempCircle.setAttribute('cx', cx)
      tempCircle.setAttribute('cy', cy)
      tempCircle.setAttribute('r', r)
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !startPoint) return

    isDrawing = false
    const pos = getMousePosition(e)

    if (toolkit.operation === 'line') {
      if (tempLine) {
        tempLine.setAttribute('x2', pos.x)
        tempLine.setAttribute('y2', pos.y)

        const x1 = parseFloat(tempLine.getAttribute('x1'))
        const y1 = parseFloat(tempLine.getAttribute('y1'))
        const x2 = parseFloat(tempLine.getAttribute('x2'))
        const y2 = parseFloat(tempLine.getAttribute('y2'))

        if (x1 === x2 && y1 === y2) {
          svg.removeChild(tempLine)
        }
      }

      tempLine = null
    } else if (toolkit.operation === 'rect') {
      if (tempRect && !tempCircle) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
        }
      }

      tempRect = null
    } else if (toolkit.operation === 'circle') {
      if (tempRect && tempCircle) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const r = width / 2

        tempCircle.setAttribute('cx', cx)
        tempCircle.setAttribute('cy', cy)
        tempCircle.setAttribute('r', r)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempCircle)
        }
      }

      tempRect = null
      tempCircle = null
    }

    startPoint = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)
})
```
# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  let isDrawing = false\n  let tempLine = null\n  let startPoint = null\n  let tempRect = null\n  let tempCircle = null\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (e) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      tempLine.setAttribute('x1', startPoint.x)\n      tempLine.setAttribute('y1', startPoint.y)\n      tempLine.setAttribute('x2', startPoint.x)\n      tempLine.setAttribute('y2', startPoint.y)\n      tempLine.setAttribute('stroke', toolkit.color)\n      tempLine.setAttribute('stroke-width', toolkit.lineWidth)\n      tempLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(tempLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', toolkit.color)\n      tempRect.setAttribute('stroke-width', toolkit.lineWidth)\n      tempRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      tempCircle.setAttribute('cx', startPoint.x)\n      tempCircle.setAttribute('cy', startPoint.y)\n      tempCircle.setAttribute('r', 0)\n      tempCircle.setAttribute('stroke', toolkit.color)\n      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      tempCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempCircle)\n    }\n  })\n\n  svg.addEventListener('mousemove', (e) => {\n    if (!isDrawing || !startPoint) return\n\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line' && tempLine) {\n      tempLine.setAttribute('x2', pos.x)\n      tempLine.setAttribute('y2', pos.y)\n    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const r = width / 2\n\n      tempCircle.setAttribute('cx', cx)\n      tempCircle.setAttribute('cy', cy)\n      tempCircle.setAttribute('r', r)\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !startPoint) return\n\n    isDrawing = false\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line') {\n      if (tempLine) {\n        tempLine.setAttribute('x2', pos.x)\n        tempLine.setAttribute('y2', pos.y)\n\n        const x1 = parseFloat(tempLine.getAttribute('x1'))\n        const y1 = parseFloat(tempLine.getAttribute('y1'))\n        const x2 = parseFloat(tempLine.getAttribute('x2'))\n        const y2 = parseFloat(tempLine.getAttribute('y2'))\n\n        if (x1 === x2 && y1 === y2) {\n          svg.removeChild(tempLine)\n        }\n      }\n\n      tempLine = null\n    } else if (toolkit.operation === 'rect') {\n      if (tempRect && !tempCircle) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n        }\n      }\n\n      tempRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (tempRect && tempCircle) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const r = width / 2\n\n        tempCircle.setAttribute('cx', cx)\n        tempCircle.setAttribute('cy', cy)\n        tempCircle.setAttribute('r', r)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempCircle)\n        }\n      }\n\n      tempRect = null\n      tempCircle = null\n    }\n\n    startPoint = null\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
  let tempLine = null
  let startPoint = null
  let tempRect = null
  let tempCircle = null
  let tempEllipse = null

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (e) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      tempLine.setAttribute('x1', startPoint.x)
      tempLine.setAttribute('y1', startPoint.y)
      tempLine.setAttribute('x2', startPoint.x)
      tempLine.setAttribute('y2', startPoint.y)
      tempLine.setAttribute('stroke', toolkit.color)
      tempLine.setAttribute('stroke-width', toolkit.lineWidth)
      tempLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(tempLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', toolkit.color)
      tempRect.setAttribute('stroke-width', toolkit.lineWidth)
      tempRect.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      tempCircle.setAttribute('cx', startPoint.x)
      tempCircle.setAttribute('cy', startPoint.y)
      tempCircle.setAttribute('r', 0)
      tempCircle.setAttribute('stroke', toolkit.color)
      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)
      tempCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
      svg.appendChild(tempCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      tempEllipse.setAttribute('cx', startPoint.x)
      tempEllipse.setAttribute('cy', startPoint.y)
      tempEllipse.setAttribute('rx', 0)
      tempEllipse.setAttribute('ry', 0)
      tempEllipse.setAttribute('stroke', toolkit.color)
      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      tempEllipse.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
      svg.appendChild(tempEllipse)
    }
  })

  svg.addEventListener('mousemove', (e) => {
    if (!isDrawing || !startPoint) return

    const pos = getMousePosition(e)

    if (toolkit.operation === 'line' && tempLine) {
      tempLine.setAttribute('x2', pos.x)
      tempLine.setAttribute('y2', pos.y)
    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const r = width / 2

      tempCircle.setAttribute('cx', cx)
      tempCircle.setAttribute('cy', cy)
      tempCircle.setAttribute('r', r)
    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const rx = width / 2
      const ry = height / 2

      tempEllipse.setAttribute('cx', cx)
      tempEllipse.setAttribute('cy', cy)
      tempEllipse.setAttribute('rx', rx)
      tempEllipse.setAttribute('ry', ry)
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !startPoint) return

    isDrawing = false
    const pos = getMousePosition(e)

    if (toolkit.operation === 'line') {
      if (tempLine) {
        tempLine.setAttribute('x2', pos.x)
        tempLine.setAttribute('y2', pos.y)

        const x1 = parseFloat(tempLine.getAttribute('x1'))
        const y1 = parseFloat(tempLine.getAttribute('y1'))
        const x2 = parseFloat(tempLine.getAttribute('x2'))
        const y2 = parseFloat(tempLine.getAttribute('y2'))

        if (x1 === x2 && y1 === y2) {
          svg.removeChild(tempLine)
        }
      }

      tempLine = null
    } else if (toolkit.operation === 'rect') {
      if (tempRect && !tempCircle && !tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
        }
      }

      tempRect = null
    } else if (toolkit.operation === 'circle') {
      if (tempRect && tempCircle) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const r = width / 2

        tempCircle.setAttribute('cx', cx)
        tempCircle.setAttribute('cy', cy)
        tempCircle.setAttribute('r', r)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempCircle)
        }
      }

      tempRect = null
      tempCircle = null
    } else if (toolkit.operation === 'ellipse') {
      if (tempRect && tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const rx = width / 2
        const ry = height / 2

        tempEllipse.setAttribute('cx', cx)
        tempEllipse.setAttribute('cy', cy)
        tempEllipse.setAttribute('rx', rx)
        tempEllipse.setAttribute('ry', ry)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempEllipse)
        }
      }

      tempRect = null
      tempEllipse = null
    }

    startPoint = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)
})
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  let isDrawing = false\n  let tempLine = null\n  let startPoint = null\n  let tempRect = null\n  let tempCircle = null\n  let tempEllipse = null\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (e) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      tempLine.setAttribute('x1', startPoint.x)\n      tempLine.setAttribute('y1', startPoint.y)\n      tempLine.setAttribute('x2', startPoint.x)\n      tempLine.setAttribute('y2', startPoint.y)\n      tempLine.setAttribute('stroke', toolkit.color)\n      tempLine.setAttribute('stroke-width', toolkit.lineWidth)\n      tempLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(tempLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', toolkit.color)\n      tempRect.setAttribute('stroke-width', toolkit.lineWidth)\n      tempRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      tempCircle.setAttribute('cx', startPoint.x)\n      tempCircle.setAttribute('cy', startPoint.y)\n      tempCircle.setAttribute('r', 0)\n      tempCircle.setAttribute('stroke', toolkit.color)\n      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      tempCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      tempEllipse.setAttribute('cx', startPoint.x)\n      tempEllipse.setAttribute('cy', startPoint.y)\n      tempEllipse.setAttribute('rx', 0)\n      tempEllipse.setAttribute('ry', 0)\n      tempEllipse.setAttribute('stroke', toolkit.color)\n      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      tempEllipse.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (e) => {\n    if (!isDrawing || !startPoint) return\n\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line' && tempLine) {\n      tempLine.setAttribute('x2', pos.x)\n      tempLine.setAttribute('y2', pos.y)\n    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const r = width / 2\n\n      tempCircle.setAttribute('cx', cx)\n      tempCircle.setAttribute('cy', cy)\n      tempCircle.setAttribute('r', r)\n    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n\n      tempEllipse.setAttribute('cx', cx)\n      tempEllipse.setAttribute('cy', cy)\n      tempEllipse.setAttribute('rx', rx)\n      tempEllipse.setAttribute('ry', ry)\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !startPoint) return\n\n    isDrawing = false\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line') {\n      if (tempLine) {\n        tempLine.setAttribute('x2', pos.x)\n        tempLine.setAttribute('y2', pos.y)\n\n        const x1 = parseFloat(tempLine.getAttribute('x1'))\n        const y1 = parseFloat(tempLine.getAttribute('y1'))\n        const x2 = parseFloat(tempLine.getAttribute('x2'))\n        const y2 = parseFloat(tempLine.getAttribute('y2'))\n\n        if (x1 === x2 && y1 === y2) {\n          svg.removeChild(tempLine)\n        }\n      }\n\n      tempLine = null\n    } else if (toolkit.operation === 'rect') {\n      if (tempRect && !tempCircle && !tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n        }\n      }\n\n      tempRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (tempRect && tempCircle) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const r = width / 2\n\n        tempCircle.setAttribute('cx', cx)\n        tempCircle.setAttribute('cy', cy)\n        tempCircle.setAttribute('r', r)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempCircle)\n        }\n      }\n\n      tempRect = null\n      tempCircle = null\n    } else if (toolkit.operation === 'ellipse') {\n      if (tempRect && tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const rx = width / 2\n        const ry = height / 2\n\n        tempEllipse.setAttribute('cx', cx)\n        tempEllipse.setAttribute('cy', cy)\n        tempEllipse.setAttribute('rx', rx)\n        tempEllipse.setAttribute('ry', ry)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempEllipse)\n        }\n      }\n\n      tempRect = null\n      tempEllipse = null\n    }\n\n    startPoint = null\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
  let tempLine = null
  let startPoint = null
  let tempRect = null
  let tempCircle = null
  let tempEllipse = null

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (e) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      tempLine.setAttribute('x1', startPoint.x)
      tempLine.setAttribute('y1', startPoint.y)
      tempLine.setAttribute('x2', startPoint.x)
      tempLine.setAttribute('y2', startPoint.y)
      tempLine.setAttribute('stroke', toolkit.color)
      tempLine.setAttribute('stroke-width', toolkit.lineWidth)
      tempLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(tempLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', toolkit.color)
      tempRect.setAttribute('stroke-width', toolkit.lineWidth)
      tempRect.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      tempCircle.setAttribute('cx', startPoint.x)
      tempCircle.setAttribute('cy', startPoint.y)
      tempCircle.setAttribute('r', 0)
      tempCircle.setAttribute('stroke', toolkit.color)
      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)
      tempCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
      svg.appendChild(tempCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      tempEllipse.setAttribute('cx', startPoint.x)
      tempEllipse.setAttribute('cy', startPoint.y)
      tempEllipse.setAttribute('rx', 0)
      tempEllipse.setAttribute('ry', 0)
      tempEllipse.setAttribute('stroke', toolkit.color)
      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      tempEllipse.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
      svg.appendChild(tempEllipse)
    }
  })

  svg.addEventListener('mousemove', (e) => {
    if (!isDrawing || !startPoint) return

    const pos = getMousePosition(e)

    if (toolkit.operation === 'line' && tempLine) {
      tempLine.setAttribute('x2', pos.x)
      tempLine.setAttribute('y2', pos.y)
    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const r = width / 2

      tempCircle.setAttribute('cx', cx)
      tempCircle.setAttribute('cy', cy)
      tempCircle.setAttribute('r', r)
    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const rx = width / 2
      const ry = height / 2

      tempEllipse.setAttribute('cx', cx)
      tempEllipse.setAttribute('cy', cy)
      tempEllipse.setAttribute('rx', rx)
      tempEllipse.setAttribute('ry', ry)
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !startPoint) return

    isDrawing = false
    const pos = getMousePosition(e)

    if (toolkit.operation === 'line') {
      if (tempLine) {
        tempLine.setAttribute('x2', pos.x)
        tempLine.setAttribute('y2', pos.y)

        const x1 = parseFloat(tempLine.getAttribute('x1'))
        const y1 = parseFloat(tempLine.getAttribute('y1'))
        const x2 = parseFloat(tempLine.getAttribute('x2'))
        const y2 = parseFloat(tempLine.getAttribute('y2'))

        if (x1 === x2 && y1 === y2) {
          svg.removeChild(tempLine)
        }
      }

      tempLine = null
    } else if (toolkit.operation === 'rect') {
      if (tempRect && !tempCircle && !tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
        }
      }

      tempRect = null
    } else if (toolkit.operation === 'circle') {
      if (tempRect && tempCircle) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const r = width / 2

        tempCircle.setAttribute('cx', cx)
        tempCircle.setAttribute('cy', cy)
        tempCircle.setAttribute('r', r)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempCircle)
        }
      }

      tempRect = null
      tempCircle = null
    } else if (toolkit.operation === 'ellipse') {
      if (tempRect && tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const rx = width / 2
        const ry = height / 2

        tempEllipse.setAttribute('cx', cx)
        tempEllipse.setAttribute('cy', cy)
        tempEllipse.setAttribute('rx', rx)
        tempEllipse.setAttribute('ry', ry)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempEllipse)
        }
      }

      tempRect = null
      tempEllipse = null
    }

    startPoint = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== svg) {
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  let isDrawing = false\n  let tempLine = null\n  let startPoint = null\n  let tempRect = null\n  let tempCircle = null\n  let tempEllipse = null\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (e) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      tempLine.setAttribute('x1', startPoint.x)\n      tempLine.setAttribute('y1', startPoint.y)\n      tempLine.setAttribute('x2', startPoint.x)\n      tempLine.setAttribute('y2', startPoint.y)\n      tempLine.setAttribute('stroke', toolkit.color)\n      tempLine.setAttribute('stroke-width', toolkit.lineWidth)\n      tempLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(tempLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', toolkit.color)\n      tempRect.setAttribute('stroke-width', toolkit.lineWidth)\n      tempRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      tempCircle.setAttribute('cx', startPoint.x)\n      tempCircle.setAttribute('cy', startPoint.y)\n      tempCircle.setAttribute('r', 0)\n      tempCircle.setAttribute('stroke', toolkit.color)\n      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      tempCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      tempEllipse.setAttribute('cx', startPoint.x)\n      tempEllipse.setAttribute('cy', startPoint.y)\n      tempEllipse.setAttribute('rx', 0)\n      tempEllipse.setAttribute('ry', 0)\n      tempEllipse.setAttribute('stroke', toolkit.color)\n      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      tempEllipse.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (e) => {\n    if (!isDrawing || !startPoint) return\n\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line' && tempLine) {\n      tempLine.setAttribute('x2', pos.x)\n      tempLine.setAttribute('y2', pos.y)\n    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const r = width / 2\n\n      tempCircle.setAttribute('cx', cx)\n      tempCircle.setAttribute('cy', cy)\n      tempCircle.setAttribute('r', r)\n    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n\n      tempEllipse.setAttribute('cx', cx)\n      tempEllipse.setAttribute('cy', cy)\n      tempEllipse.setAttribute('rx', rx)\n      tempEllipse.setAttribute('ry', ry)\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !startPoint) return\n\n    isDrawing = false\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line') {\n      if (tempLine) {\n        tempLine.setAttribute('x2', pos.x)\n        tempLine.setAttribute('y2', pos.y)\n\n        const x1 = parseFloat(tempLine.getAttribute('x1'))\n        const y1 = parseFloat(tempLine.getAttribute('y1'))\n        const x2 = parseFloat(tempLine.getAttribute('x2'))\n        const y2 = parseFloat(tempLine.getAttribute('y2'))\n\n        if (x1 === x2 && y1 === y2) {\n          svg.removeChild(tempLine)\n        }\n      }\n\n      tempLine = null\n    } else if (toolkit.operation === 'rect') {\n      if (tempRect && !tempCircle && !tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n        }\n      }\n\n      tempRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (tempRect && tempCircle) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const r = width / 2\n\n        tempCircle.setAttribute('cx', cx)\n        tempCircle.setAttribute('cy', cy)\n        tempCircle.setAttribute('r', r)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempCircle)\n        }\n      }\n\n      tempRect = null\n      tempCircle = null\n    } else if (toolkit.operation === 'ellipse') {\n      if (tempRect && tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const rx = width / 2\n        const ry = height / 2\n\n        tempEllipse.setAttribute('cx', cx)\n        tempEllipse.setAttribute('cy', cy)\n        tempEllipse.setAttribute('rx', rx)\n        tempEllipse.setAttribute('ry', ry)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempEllipse)\n        }\n      }\n\n      tempRect = null\n      tempEllipse = null\n    }\n\n    startPoint = null\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n\n  svg.addEventListener('click', (e) => {\n    if (toolkit.operation === 'delete') {\n      const target = e.target\n      if (target && target !== svg) {\n        svg.removeChild(target)\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
  let tempLine = null
  let startPoint = null
  let tempRect = null
  let tempCircle = null
  let tempEllipse = null

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (e) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      tempLine.setAttribute('x1', startPoint.x)
      tempLine.setAttribute('y1', startPoint.y)
      tempLine.setAttribute('x2', startPoint.x)
      tempLine.setAttribute('y2', startPoint.y)
      tempLine.setAttribute('stroke', toolkit.color)
      tempLine.setAttribute('stroke-width', toolkit.lineWidth)
      tempLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(tempLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', toolkit.color)
      tempRect.setAttribute('stroke-width', toolkit.lineWidth)
      tempRect.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      tempCircle.setAttribute('cx', startPoint.x)
      tempCircle.setAttribute('cy', startPoint.y)
      tempCircle.setAttribute('r', 0)
      tempCircle.setAttribute('stroke', toolkit.color)
      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)
      tempCircle.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
      svg.appendChild(tempCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      tempEllipse.setAttribute('cx', startPoint.x)
      tempEllipse.setAttribute('cy', startPoint.y)
      tempEllipse.setAttribute('rx', 0)
      tempEllipse.setAttribute('ry', 0)
      tempEllipse.setAttribute('stroke', toolkit.color)
      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      tempEllipse.setAttribute('fill', '#ffffff')

      svg.appendChild(tempRect)
      svg.appendChild(tempEllipse)
    }
  })

  svg.addEventListener('mousemove', (e) => {
    if (!isDrawing || !startPoint) return

    const pos = getMousePosition(e)

    if (toolkit.operation === 'line' && tempLine) {
      tempLine.setAttribute('x2', pos.x)
      tempLine.setAttribute('y2', pos.y)
    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const r = width / 2

      tempCircle.setAttribute('cx', cx)
      tempCircle.setAttribute('cy', cy)
      tempCircle.setAttribute('r', r)
    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const rx = width / 2
      const ry = height / 2

      tempEllipse.setAttribute('cx', cx)
      tempEllipse.setAttribute('cy', cy)
      tempEllipse.setAttribute('rx', rx)
      tempEllipse.setAttribute('ry', ry)
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !startPoint) return

    isDrawing = false
    const pos = getMousePosition(e)

    if (toolkit.operation === 'line') {
      if (tempLine) {
        tempLine.setAttribute('x2', pos.x)
        tempLine.setAttribute('y2', pos.y)

        const x1 = parseFloat(tempLine.getAttribute('x1'))
        const y1 = parseFloat(tempLine.getAttribute('y1'))
        const x2 = parseFloat(tempLine.getAttribute('x2'))
        const y2 = parseFloat(tempLine.getAttribute('y2'))

        if (x1 === x2 && y1 === y2) {
          svg.removeChild(tempLine)
        }
      }

      tempLine = null
    } else if (toolkit.operation === 'rect') {
      if (tempRect && !tempCircle && !tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
        }
      }

      tempRect = null
    } else if (toolkit.operation === 'circle') {
      if (tempRect && tempCircle) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const r = width / 2

        tempCircle.setAttribute('cx', cx)
        tempCircle.setAttribute('cy', cy)
        tempCircle.setAttribute('r', r)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempCircle)
        }
      }

      tempRect = null
      tempCircle = null
    } else if (toolkit.operation === 'ellipse') {
      if (tempRect && tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const rx = width / 2
        const ry = height / 2

        tempEllipse.setAttribute('cx', cx)
        tempEllipse.setAttribute('cy', cy)
        tempEllipse.setAttribute('rx', rx)
        tempEllipse.setAttribute('ry', ry)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempEllipse)
        }
      }

      tempRect = null
      tempEllipse = null
    }

    startPoint = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = e.target
      if (target && target !== svg && target instanceof SVGElement) {
        const tagName = target.tagName.toLowerCase()
        if (tagName === 'rect' || tagName === 'circle' || tagName === 'ellipse' || tagName === 'polygon' || tagName === 'path') {
          target.setAttribute('fill', toolkit.color)
        }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  let isDrawing = false\n  let tempLine = null\n  let startPoint = null\n  let tempRect = null\n  let tempCircle = null\n  let tempEllipse = null\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (e) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      tempLine.setAttribute('x1', startPoint.x)\n      tempLine.setAttribute('y1', startPoint.y)\n      tempLine.setAttribute('x2', startPoint.x)\n      tempLine.setAttribute('y2', startPoint.y)\n      tempLine.setAttribute('stroke', toolkit.color)\n      tempLine.setAttribute('stroke-width', toolkit.lineWidth)\n      tempLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(tempLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', toolkit.color)\n      tempRect.setAttribute('stroke-width', toolkit.lineWidth)\n      tempRect.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      tempCircle.setAttribute('cx', startPoint.x)\n      tempCircle.setAttribute('cy', startPoint.y)\n      tempCircle.setAttribute('r', 0)\n      tempCircle.setAttribute('stroke', toolkit.color)\n      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      tempCircle.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      tempEllipse.setAttribute('cx', startPoint.x)\n      tempEllipse.setAttribute('cy', startPoint.y)\n      tempEllipse.setAttribute('rx', 0)\n      tempEllipse.setAttribute('ry', 0)\n      tempEllipse.setAttribute('stroke', toolkit.color)\n      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      tempEllipse.setAttribute('fill', '#ffffff')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (e) => {\n    if (!isDrawing || !startPoint) return\n\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line' && tempLine) {\n      tempLine.setAttribute('x2', pos.x)\n      tempLine.setAttribute('y2', pos.y)\n    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const r = width / 2\n\n      tempCircle.setAttribute('cx', cx)\n      tempCircle.setAttribute('cy', cy)\n      tempCircle.setAttribute('r', r)\n    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n\n      tempEllipse.setAttribute('cx', cx)\n      tempEllipse.setAttribute('cy', cy)\n      tempEllipse.setAttribute('rx', rx)\n      tempEllipse.setAttribute('ry', ry)\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !startPoint) return\n\n    isDrawing = false\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line') {\n      if (tempLine) {\n        tempLine.setAttribute('x2', pos.x)\n        tempLine.setAttribute('y2', pos.y)\n\n        const x1 = parseFloat(tempLine.getAttribute('x1'))\n        const y1 = parseFloat(tempLine.getAttribute('y1'))\n        const x2 = parseFloat(tempLine.getAttribute('x2'))\n        const y2 = parseFloat(tempLine.getAttribute('y2'))\n\n        if (x1 === x2 && y1 === y2) {\n          svg.removeChild(tempLine)\n        }\n      }\n\n      tempLine = null\n    } else if (toolkit.operation === 'rect') {\n      if (tempRect && !tempCircle && !tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n        }\n      }\n\n      tempRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (tempRect && tempCircle) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const r = width / 2\n\n        tempCircle.setAttribute('cx', cx)\n        tempCircle.setAttribute('cy', cy)\n        tempCircle.setAttribute('r', r)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempCircle)\n        }\n      }\n\n      tempRect = null\n      tempCircle = null\n    } else if (toolkit.operation === 'ellipse') {\n      if (tempRect && tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const rx = width / 2\n        const ry = height / 2\n\n        tempEllipse.setAttribute('cx', cx)\n        tempEllipse.setAttribute('cy', cy)\n        tempEllipse.setAttribute('rx', rx)\n        tempEllipse.setAttribute('ry', ry)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempEllipse)\n        }\n      }\n\n      tempRect = null\n      tempEllipse = null\n    }\n\n    startPoint = null\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n\n  svg.addEventListener('click', (e) => {\n    if (toolkit.operation === 'delete') {\n      const target = e.target\n      if (target && target !== svg) {\n        svg.removeChild(target)\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = e.target\n      if (target && target !== svg && target instanceof SVGElement) {\n        const tagName = target.tagName.toLowerCase()\n        if (tagName === 'rect' || tagName === 'circle' || tagName === 'ellipse' || tagName === 'polygon' || tagName === 'path') {\n          target.setAttribute('fill', toolkit.color)\n        }\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n\n```After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 32 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:22:1 › fill rect ─────────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"50\" y=\"50\" width=\"50\" height=\"50\" fill=\"#ffffff\" stroke=\"#000000\" stroke-width=\"9\"></rect>\n          - unexpected value \"#ffffff\"\n      32 |\n      33 |   // Fill\n    > 34 |   await expect(rect).toHaveAttribute('fill', 'white')\n         |                      ^\n      35 |   await page.locator('.fill').click()\n      36 |   await rect.click()\n      37 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:34:22\n    Error Context: test-results/task-6-fill-rect-chromium/error-context.md\n  2) [chromium] › test/task-6.spec.js:41:1 › fill ellipse ──────────────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"white\"\n    Received: \"#ffffff\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse cx=\"75\" cy=\"75\" rx=\"25\" ry=\"25\" fill=\"#ffffff\" stroke=\"#000000\" stroke-width=\"9\"></ellipse>\n          - unexpected value \"#ffffff\"\n      51 |\n      52 |   // Fill\n    > 53 |   await expect(ellipse).toHaveAttribute('fill', 'white')\n         |                         ^\n      54 |   await page.locator('.fill').click()\n      55 |   await ellipse.click()\n      56 |   const color = await page.locator('.color').inputValue()\n        at ./task-6.spec.js:53:25\n    Error Context: test-results/task-6-fill-ellipse-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-6.spec.js:22:1 › fill rect ──────────────────────────────────────────────\n    [chromium] › test/task-6.spec.js:41:1 › fill ellipse ───────────────────────────────────────────\n  30 passed (7.3s)"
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

  let isDrawing = false
  let tempLine = null
  let startPoint = null
  let tempRect = null
  let tempCircle = null
  let tempEllipse = null

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (e) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      tempLine.setAttribute('x1', startPoint.x)
      tempLine.setAttribute('y1', startPoint.y)
      tempLine.setAttribute('x2', startPoint.x)
      tempLine.setAttribute('y2', startPoint.y)
      tempLine.setAttribute('stroke', toolkit.color)
      tempLine.setAttribute('stroke-width', toolkit.lineWidth)
      tempLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(tempLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', toolkit.color)
      tempRect.setAttribute('stroke-width', toolkit.lineWidth)
      tempRect.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      tempCircle.setAttribute('cx', startPoint.x)
      tempCircle.setAttribute('cy', startPoint.y)
      tempCircle.setAttribute('r', 0)
      tempCircle.setAttribute('stroke', toolkit.color)
      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)
      tempCircle.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
      svg.appendChild(tempCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      tempEllipse.setAttribute('cx', startPoint.x)
      tempEllipse.setAttribute('cy', startPoint.y)
      tempEllipse.setAttribute('rx', 0)
      tempEllipse.setAttribute('ry', 0)
      tempEllipse.setAttribute('stroke', toolkit.color)
      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      tempEllipse.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
      svg.appendChild(tempEllipse)
    }
  })

  svg.addEventListener('mousemove', (e) => {
    if (!isDrawing || !startPoint) return

    const pos = getMousePosition(e)

    if (toolkit.operation === 'line' && tempLine) {
      tempLine.setAttribute('x2', pos.x)
      tempLine.setAttribute('y2', pos.y)
    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const r = width / 2

      tempCircle.setAttribute('cx', cx)
      tempCircle.setAttribute('cy', cy)
      tempCircle.setAttribute('r', r)
    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const rx = width / 2
      const ry = height / 2

      tempEllipse.setAttribute('cx', cx)
      tempEllipse.setAttribute('cy', cy)
      tempEllipse.setAttribute('rx', rx)
      tempEllipse.setAttribute('ry', ry)
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !startPoint) return

    isDrawing = false
    const pos = getMousePosition(e)

    if (toolkit.operation === 'line') {
      if (tempLine) {
        tempLine.setAttribute('x2', pos.x)
        tempLine.setAttribute('y2', pos.y)

        const x1 = parseFloat(tempLine.getAttribute('x1'))
        const y1 = parseFloat(tempLine.getAttribute('y1'))
        const x2 = parseFloat(tempLine.getAttribute('x2'))
        const y2 = parseFloat(tempLine.getAttribute('y2'))

        if (x1 === x2 && y1 === y2) {
          svg.removeChild(tempLine)
        }
      }

      tempLine = null
    } else if (toolkit.operation === 'rect') {
      if (tempRect && !tempCircle && !tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
        }
      }

      tempRect = null
    } else if (toolkit.operation === 'circle') {
      if (tempRect && tempCircle) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const r = width / 2

        tempCircle.setAttribute('cx', cx)
        tempCircle.setAttribute('cy', cy)
        tempCircle.setAttribute('r', r)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempCircle)
        }
      }

      tempRect = null
      tempCircle = null
    } else if (toolkit.operation === 'ellipse') {
      if (tempRect && tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const rx = width / 2
        const ry = height / 2

        tempEllipse.setAttribute('cx', cx)
        tempEllipse.setAttribute('cy', cy)
        tempEllipse.setAttribute('rx', rx)
        tempEllipse.setAttribute('ry', ry)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempEllipse)
        }
      }

      tempRect = null
      tempEllipse = null
    }

    startPoint = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = e.target
      if (target && target !== svg && target instanceof SVGElement) {
        const tagName = target.tagName.toLowerCase()
        if (tagName === 'rect' || tagName === 'circle' || tagName === 'ellipse' || tagName === 'polygon' || tagName === 'path') {
          target.setAttribute('fill', toolkit.color)
        }
      }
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
# task-7 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  let isDrawing = false\n  let tempLine = null\n  let startPoint = null\n  let tempRect = null\n  let tempCircle = null\n  let tempEllipse = null\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (e) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      tempLine.setAttribute('x1', startPoint.x)\n      tempLine.setAttribute('y1', startPoint.y)\n      tempLine.setAttribute('x2', startPoint.x)\n      tempLine.setAttribute('y2', startPoint.y)\n      tempLine.setAttribute('stroke', toolkit.color)\n      tempLine.setAttribute('stroke-width', toolkit.lineWidth)\n      tempLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(tempLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', toolkit.color)\n      tempRect.setAttribute('stroke-width', toolkit.lineWidth)\n      tempRect.setAttribute('fill', 'white')\n\n      svg.appendChild(tempRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      tempCircle.setAttribute('cx', startPoint.x)\n      tempCircle.setAttribute('cy', startPoint.y)\n      tempCircle.setAttribute('r', 0)\n      tempCircle.setAttribute('stroke', toolkit.color)\n      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      tempCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      tempEllipse.setAttribute('cx', startPoint.x)\n      tempEllipse.setAttribute('cy', startPoint.y)\n      tempEllipse.setAttribute('rx', 0)\n      tempEllipse.setAttribute('ry', 0)\n      tempEllipse.setAttribute('stroke', toolkit.color)\n      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      tempEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (e) => {\n    if (!isDrawing || !startPoint) return\n\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line' && tempLine) {\n      tempLine.setAttribute('x2', pos.x)\n      tempLine.setAttribute('y2', pos.y)\n    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const r = width / 2\n\n      tempCircle.setAttribute('cx', cx)\n      tempCircle.setAttribute('cy', cy)\n      tempCircle.setAttribute('r', r)\n    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n\n      tempEllipse.setAttribute('cx', cx)\n      tempEllipse.setAttribute('cy', cy)\n      tempEllipse.setAttribute('rx', rx)\n      tempEllipse.setAttribute('ry', ry)\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !startPoint) return\n\n    isDrawing = false\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line') {\n      if (tempLine) {\n        tempLine.setAttribute('x2', pos.x)\n        tempLine.setAttribute('y2', pos.y)\n\n        const x1 = parseFloat(tempLine.getAttribute('x1'))\n        const y1 = parseFloat(tempLine.getAttribute('y1'))\n        const x2 = parseFloat(tempLine.getAttribute('x2'))\n        const y2 = parseFloat(tempLine.getAttribute('y2'))\n\n        if (x1 === x2 && y1 === y2) {\n          svg.removeChild(tempLine)\n        }\n      }\n\n      tempLine = null\n    } else if (toolkit.operation === 'rect') {\n      if (tempRect && !tempCircle && !tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n        }\n      }\n\n      tempRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (tempRect && tempCircle) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const r = width / 2\n\n        tempCircle.setAttribute('cx', cx)\n        tempCircle.setAttribute('cy', cy)\n        tempCircle.setAttribute('r', r)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempCircle)\n        }\n      }\n\n      tempRect = null\n      tempCircle = null\n    } else if (toolkit.operation === 'ellipse') {\n      if (tempRect && tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const rx = width / 2\n        const ry = height / 2\n\n        tempEllipse.setAttribute('cx', cx)\n        tempEllipse.setAttribute('cy', cy)\n        tempEllipse.setAttribute('rx', rx)\n        tempEllipse.setAttribute('ry', ry)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempEllipse)\n        }\n      }\n\n      tempRect = null\n      tempEllipse = null\n    }\n\n    startPoint = null\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n\n  svg.addEventListener('click', (e) => {\n    if (toolkit.operation === 'delete') {\n      const target = e.target\n      if (target && target !== svg) {\n        svg.removeChild(target)\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = e.target\n      if (target && target !== svg && target instanceof SVGElement) {\n        const tagName = target.tagName.toLowerCase()\n        if (tagName === 'rect' || tagName === 'circle' || tagName === 'ellipse' || tagName === 'polygon' || tagName === 'path') {\n          target.setAttribute('fill', toolkit.color)\n        }\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
  let tempLine = null
  let startPoint = null
  let tempRect = null
  let tempCircle = null
  let tempEllipse = null

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (e) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      tempLine.setAttribute('x1', startPoint.x)
      tempLine.setAttribute('y1', startPoint.y)
      tempLine.setAttribute('x2', startPoint.x)
      tempLine.setAttribute('y2', startPoint.y)
      tempLine.setAttribute('stroke', toolkit.color)
      tempLine.setAttribute('stroke-width', toolkit.lineWidth)
      tempLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(tempLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', toolkit.color)
      tempRect.setAttribute('stroke-width', toolkit.lineWidth)
      tempRect.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      tempCircle.setAttribute('cx', startPoint.x)
      tempCircle.setAttribute('cy', startPoint.y)
      tempCircle.setAttribute('r', 0)
      tempCircle.setAttribute('stroke', toolkit.color)
      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)
      tempCircle.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
      svg.appendChild(tempCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      tempEllipse.setAttribute('cx', startPoint.x)
      tempEllipse.setAttribute('cy', startPoint.y)
      tempEllipse.setAttribute('rx', 0)
      tempEllipse.setAttribute('ry', 0)
      tempEllipse.setAttribute('stroke', toolkit.color)
      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      tempEllipse.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
      svg.appendChild(tempEllipse)
    }
  })

  svg.addEventListener('mousemove', (e) => {
    if (!isDrawing || !startPoint) return

    const pos = getMousePosition(e)

    if (toolkit.operation === 'line' && tempLine) {
      tempLine.setAttribute('x2', pos.x)
      tempLine.setAttribute('y2', pos.y)
    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const r = width / 2

      tempCircle.setAttribute('cx', cx)
      tempCircle.setAttribute('cy', cy)
      tempCircle.setAttribute('r', r)
    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const rx = width / 2
      const ry = height / 2

      tempEllipse.setAttribute('cx', cx)
      tempEllipse.setAttribute('cy', cy)
      tempEllipse.setAttribute('rx', rx)
      tempEllipse.setAttribute('ry', ry)
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !startPoint) return

    isDrawing = false
    const pos = getMousePosition(e)

    if (toolkit.operation === 'line') {
      if (tempLine) {
        tempLine.setAttribute('x2', pos.x)
        tempLine.setAttribute('y2', pos.y)

        const x1 = parseFloat(tempLine.getAttribute('x1'))
        const y1 = parseFloat(tempLine.getAttribute('y1'))
        const x2 = parseFloat(tempLine.getAttribute('x2'))
        const y2 = parseFloat(tempLine.getAttribute('y2'))

        if (x1 === x2 && y1 === y2) {
          svg.removeChild(tempLine)
        }
      }

      tempLine = null
    } else if (toolkit.operation === 'rect') {
      if (tempRect && !tempCircle && !tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
        }
      }

      tempRect = null
    } else if (toolkit.operation === 'circle') {
      if (tempRect && tempCircle) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const r = width / 2

        tempCircle.setAttribute('cx', cx)
        tempCircle.setAttribute('cy', cy)
        tempCircle.setAttribute('r', r)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempCircle)
        }
      }

      tempRect = null
      tempCircle = null
    } else if (toolkit.operation === 'ellipse') {
      if (tempRect && tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const rx = width / 2
        const ry = height / 2

        tempEllipse.setAttribute('cx', cx)
        tempEllipse.setAttribute('cy', cy)
        tempEllipse.setAttribute('rx', rx)
        tempEllipse.setAttribute('ry', ry)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempEllipse)
        }
      }

      tempRect = null
      tempEllipse = null
    }

    startPoint = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = e.target
      if (target && target !== svg && target instanceof SVGElement) {
        const tagName = target.tagName.toLowerCase()
        if (tagName === 'rect' || tagName === 'circle' || tagName === 'ellipse' || tagName === 'polygon' || tagName === 'path') {
          target.setAttribute('fill', toolkit.color)
        }
      }
    } else if (toolkit.operation === 'copy') {
      const target = e.target
      if (target && target !== svg && target instanceof SVGElement) {
        const tagName = target.tagName.toLowerCase()
        if (tagName === 'line') {
          const newLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
          const x1 = parseFloat(target.getAttribute('x1')) + 20
          const y1 = parseFloat(target.getAttribute('y1')) + 20
          const x2 = parseFloat(target.getAttribute('x2')) + 20
          const y2 = parseFloat(target.getAttribute('y2')) + 20
          newLine.setAttribute('x1', x1)
          newLine.setAttribute('y1', y1)
          newLine.setAttribute('x2', x2)
          newLine.setAttribute('y2', y2)
          newLine.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
          newLine.setAttribute('stroke-width', target.getAttribute('stroke-width') || toolkit.lineWidth)
          if (target.getAttribute('stroke-linecap')) {
            newLine.setAttribute('stroke-linecap', target.getAttribute('stroke-linecap'))
          }
          svg.appendChild(newLine)
        } else if (tagName === 'rect') {
          const newRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
          const x = parseFloat(target.getAttribute('x')) + 20
          const y = parseFloat(target.getAttribute('y')) + 20
          const width = target.getAttribute('width')
          const height = target.getAttribute('height')
          newRect.setAttribute('x', x)
          newRect.setAttribute('y', y)
          newRect.setAttribute('width', width)
          newRect.setAttribute('height', height)
          if (target.getAttribute('stroke')) {
            newRect.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newRect.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newRect.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newRect.setAttribute('fill', 'white')
          }
          svg.appendChild(newRect)
        } else if (tagName === 'circle') {
          const newCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
          const cx = parseFloat(target.getAttribute('cx')) + 20
          const cy = parseFloat(target.getAttribute('cy')) + 20
          const r = target.getAttribute('r')
          newCircle.setAttribute('cx', cx)
          newCircle.setAttribute('cy', cy)
          newCircle.setAttribute('r', r)
          if (target.getAttribute('stroke')) {
            newCircle.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newCircle.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newCircle.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newCircle.setAttribute('fill', 'white')
          }
          svg.appendChild(newCircle)
        } else if (tagName === 'ellipse') {
          const newEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
          const cx = parseFloat(target.getAttribute('cx')) + 20
          const cy = parseFloat(target.getAttribute('cy')) + 20
          const rx = target.getAttribute('rx')
          const ry = target.getAttribute('ry')
          newEllipse.setAttribute('cx', cx)
          newEllipse.setAttribute('cy', cy)
          newEllipse.setAttribute('rx', rx)
          newEllipse.setAttribute('ry', ry)
          if (target.getAttribute('stroke')) {
            newEllipse.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newEllipse.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newEllipse.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newEllipse.setAttribute('fill', 'white')
          }
          svg.appendChild(newEllipse)
        } else if (tagName === 'polygon') {
          const newPolygon = document.createElementNS('http://www.w3.org/2000/svg', 'polygon')
          const points = target.getAttribute('points')
          if (points) {
            const newPoints = points
              .trim()
              .split(/\s+/)
              .map((pair) => {
                const [px, py] = pair.split(',').map(parseFloat)
                return `${px + 20},${py + 20}`
              })
              .join(' ')
            newPolygon.setAttribute('points', newPoints)
          }
          if (target.getAttribute('stroke')) {
            newPolygon.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newPolygon.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newPolygon.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newPolygon.setAttribute('fill', 'white')
          }
          svg.appendChild(newPolygon)
        } else if (tagName === 'path') {
          const newPath = document.createElementNS('http://www.w3.org/2000/svg', 'path')
          const d = target.getAttribute('d')
          if (d) {
            const tokenRegex = /([a-zA-Z])|(-?\d*\.?\d+(?:e[-+]?\d+)?)/g
            const tokens = d.match(tokenRegex) || []
            let result = ''
            let i = 0
            while (i < tokens.length) {
              const token = tokens[i]
              if (/[a-zA-Z]/.test(token)) {
                result += token
                i += 1
              } else {
                const x = parseFloat(token) + 20
                const yToken = tokens[i + 1]
                if (yToken === undefined || /[a-zA-Z]/.test(yToken)) {
                  result += x
                  i += 1
                } else {
                  const y = parseFloat(yToken) + 20
                  result += `${x} ${y}`
                  i += 2
                }
              }
              if (i < tokens.length) {
                result += ' '
              }
            }
            newPath.setAttribute('d', result.trim())
          }
          if (target.getAttribute('stroke')) {
            newPath.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newPath.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newPath.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newPath.setAttribute('fill', 'white')
          }
          svg.appendChild(newPath)
        }
      }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  let isDrawing = false\n  let tempLine = null\n  let startPoint = null\n  let tempRect = null\n  let tempCircle = null\n  let tempEllipse = null\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (e) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      tempLine.setAttribute('x1', startPoint.x)\n      tempLine.setAttribute('y1', startPoint.y)\n      tempLine.setAttribute('x2', startPoint.x)\n      tempLine.setAttribute('y2', startPoint.y)\n      tempLine.setAttribute('stroke', toolkit.color)\n      tempLine.setAttribute('stroke-width', toolkit.lineWidth)\n      tempLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(tempLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', toolkit.color)\n      tempRect.setAttribute('stroke-width', toolkit.lineWidth)\n      tempRect.setAttribute('fill', 'white')\n\n      svg.appendChild(tempRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      tempCircle.setAttribute('cx', startPoint.x)\n      tempCircle.setAttribute('cy', startPoint.y)\n      tempCircle.setAttribute('r', 0)\n      tempCircle.setAttribute('stroke', toolkit.color)\n      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      tempCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      tempEllipse.setAttribute('cx', startPoint.x)\n      tempEllipse.setAttribute('cy', startPoint.y)\n      tempEllipse.setAttribute('rx', 0)\n      tempEllipse.setAttribute('ry', 0)\n      tempEllipse.setAttribute('stroke', toolkit.color)\n      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      tempEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (e) => {\n    if (!isDrawing || !startPoint) return\n\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line' && tempLine) {\n      tempLine.setAttribute('x2', pos.x)\n      tempLine.setAttribute('y2', pos.y)\n    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const r = width / 2\n\n      tempCircle.setAttribute('cx', cx)\n      tempCircle.setAttribute('cy', cy)\n      tempCircle.setAttribute('r', r)\n    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n\n      tempEllipse.setAttribute('cx', cx)\n      tempEllipse.setAttribute('cy', cy)\n      tempEllipse.setAttribute('rx', rx)\n      tempEllipse.setAttribute('ry', ry)\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !startPoint) return\n\n    isDrawing = false\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line') {\n      if (tempLine) {\n        tempLine.setAttribute('x2', pos.x)\n        tempLine.setAttribute('y2', pos.y)\n\n        const x1 = parseFloat(tempLine.getAttribute('x1'))\n        const y1 = parseFloat(tempLine.getAttribute('y1'))\n        const x2 = parseFloat(tempLine.getAttribute('x2'))\n        const y2 = parseFloat(tempLine.getAttribute('y2'))\n\n        if (x1 === x2 && y1 === y2) {\n          svg.removeChild(tempLine)\n        }\n      }\n\n      tempLine = null\n    } else if (toolkit.operation === 'rect') {\n      if (tempRect && !tempCircle && !tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n        }\n      }\n\n      tempRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (tempRect && tempCircle) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const r = width / 2\n\n        tempCircle.setAttribute('cx', cx)\n        tempCircle.setAttribute('cy', cy)\n        tempCircle.setAttribute('r', r)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempCircle)\n        }\n      }\n\n      tempRect = null\n      tempCircle = null\n    } else if (toolkit.operation === 'ellipse') {\n      if (tempRect && tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const rx = width / 2\n        const ry = height / 2\n\n        tempEllipse.setAttribute('cx', cx)\n        tempEllipse.setAttribute('cy', cy)\n        tempEllipse.setAttribute('rx', rx)\n        tempEllipse.setAttribute('ry', ry)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempEllipse)\n        }\n      }\n\n      tempRect = null\n      tempEllipse = null\n    }\n\n    startPoint = null\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n\n  svg.addEventListener('click', (e) => {\n    if (toolkit.operation === 'delete') {\n      const target = e.target\n      if (target && target !== svg) {\n        svg.removeChild(target)\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = e.target\n      if (target && target !== svg && target instanceof SVGElement) {\n        const tagName = target.tagName.toLowerCase()\n        if (tagName === 'rect' || tagName === 'circle' || tagName === 'ellipse' || tagName === 'polygon' || tagName === 'path') {\n          target.setAttribute('fill', toolkit.color)\n        }\n      }\n    } else if (toolkit.operation === 'copy') {\n      const target = e.target\n      if (target && target !== svg && target instanceof SVGElement) {\n        const tagName = target.tagName.toLowerCase()\n        if (tagName === 'line') {\n          const newLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n          const x1 = parseFloat(target.getAttribute('x1')) + 20\n          const y1 = parseFloat(target.getAttribute('y1')) + 20\n          const x2 = parseFloat(target.getAttribute('x2')) + 20\n          const y2 = parseFloat(target.getAttribute('y2')) + 20\n          newLine.setAttribute('x1', x1)\n          newLine.setAttribute('y1', y1)\n          newLine.setAttribute('x2', x2)\n          newLine.setAttribute('y2', y2)\n          newLine.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n          newLine.setAttribute('stroke-width', target.getAttribute('stroke-width') || toolkit.lineWidth)\n          if (target.getAttribute('stroke-linecap')) {\n            newLine.setAttribute('stroke-linecap', target.getAttribute('stroke-linecap'))\n          }\n          svg.appendChild(newLine)\n        } else if (tagName === 'rect') {\n          const newRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n          const x = parseFloat(target.getAttribute('x')) + 20\n          const y = parseFloat(target.getAttribute('y')) + 20\n          const width = target.getAttribute('width')\n          const height = target.getAttribute('height')\n          newRect.setAttribute('x', x)\n          newRect.setAttribute('y', y)\n          newRect.setAttribute('width', width)\n          newRect.setAttribute('height', height)\n          if (target.getAttribute('stroke')) {\n            newRect.setAttribute('stroke', target.getAttribute('stroke'))\n          }\n          if (target.getAttribute('stroke-width')) {\n            newRect.setAttribute('stroke-width', target.getAttribute('stroke-width'))\n          }\n          if (target.getAttribute('fill')) {\n            newRect.setAttribute('fill', target.getAttribute('fill'))\n          } else {\n            newRect.setAttribute('fill', 'white')\n          }\n          svg.appendChild(newRect)\n        } else if (tagName === 'circle') {\n          const newCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n          const cx = parseFloat(target.getAttribute('cx')) + 20\n          const cy = parseFloat(target.getAttribute('cy')) + 20\n          const r = target.getAttribute('r')\n          newCircle.setAttribute('cx', cx)\n          newCircle.setAttribute('cy', cy)\n          newCircle.setAttribute('r', r)\n          if (target.getAttribute('stroke')) {\n            newCircle.setAttribute('stroke', target.getAttribute('stroke'))\n          }\n          if (target.getAttribute('stroke-width')) {\n            newCircle.setAttribute('stroke-width', target.getAttribute('stroke-width'))\n          }\n          if (target.getAttribute('fill')) {\n            newCircle.setAttribute('fill', target.getAttribute('fill'))\n          } else {\n            newCircle.setAttribute('fill', 'white')\n          }\n          svg.appendChild(newCircle)\n        } else if (tagName === 'ellipse') {\n          const newEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n          const cx = parseFloat(target.getAttribute('cx')) + 20\n          const cy = parseFloat(target.getAttribute('cy')) + 20\n          const rx = target.getAttribute('rx')\n          const ry = target.getAttribute('ry')\n          newEllipse.setAttribute('cx', cx)\n          newEllipse.setAttribute('cy', cy)\n          newEllipse.setAttribute('rx', rx)\n          newEllipse.setAttribute('ry', ry)\n          if (target.getAttribute('stroke')) {\n            newEllipse.setAttribute('stroke', target.getAttribute('stroke'))\n          }\n          if (target.getAttribute('stroke-width')) {\n            newEllipse.setAttribute('stroke-width', target.getAttribute('stroke-width'))\n          }\n          if (target.getAttribute('fill')) {\n            newEllipse.setAttribute('fill', target.getAttribute('fill'))\n          } else {\n            newEllipse.setAttribute('fill', 'white')\n          }\n          svg.appendChild(newEllipse)\n        } else if (tagName === 'polygon') {\n          const newPolygon = document.createElementNS('http://www.w3.org/2000/svg', 'polygon')\n          const points = target.getAttribute('points')\n          if (points) {\n            const newPoints = points\n              .trim()\n              .split(/\\s+/)\n              .map((pair) => {\n                const [px, py] = pair.split(',').map(parseFloat)\n                return `${px + 20},${py + 20}`\n              })\n              .join(' ')\n            newPolygon.setAttribute('points', newPoints)\n          }\n          if (target.getAttribute('stroke')) {\n            newPolygon.setAttribute('stroke', target.getAttribute('stroke'))\n          }\n          if (target.getAttribute('stroke-width')) {\n            newPolygon.setAttribute('stroke-width', target.getAttribute('stroke-width'))\n          }\n          if (target.getAttribute('fill')) {\n            newPolygon.setAttribute('fill', target.getAttribute('fill'))\n          } else {\n            newPolygon.setAttribute('fill', 'white')\n          }\n          svg.appendChild(newPolygon)\n        } else if (tagName === 'path') {\n          const newPath = document.createElementNS('http://www.w3.org/2000/svg', 'path')\n          const d = target.getAttribute('d')\n          if (d) {\n            const tokenRegex = /([a-zA-Z])|(-?\\d*\\.?\\d+(?:e[-+]?\\d+)?)/g\n            const tokens = d.match(tokenRegex) || []\n            let result = ''\n            let i = 0\n            while (i < tokens.length) {\n              const token = tokens[i]\n              if (/[a-zA-Z]/.test(token)) {\n                result += token\n                i += 1\n              } else {\n                const x = parseFloat(token) + 20\n                const yToken = tokens[i + 1]\n                if (yToken === undefined || /[a-zA-Z]/.test(yToken)) {\n                  result += x\n                  i += 1\n                } else {\n                  const y = parseFloat(yToken) + 20\n                  result += `${x} ${y}`\n                  i += 2\n                }\n              }\n              if (i < tokens.length) {\n                result += ' '\n              }\n            }\n            newPath.setAttribute('d', result.trim())\n          }\n          if (target.getAttribute('stroke')) {\n            newPath.setAttribute('stroke', target.getAttribute('stroke'))\n          }\n          if (target.getAttribute('stroke-width')) {\n            newPath.setAttribute('stroke-width', target.getAttribute('stroke-width'))\n          }\n          if (target.getAttribute('fill')) {\n            newPath.setAttribute('fill', target.getAttribute('fill'))\n          } else {\n            newPath.setAttribute('fill', 'white')\n          }\n          svg.appendChild(newPath)\n        }\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
  let tempLine = null
  let startPoint = null
  let tempRect = null
  let tempCircle = null
  let tempEllipse = null

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (e) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      tempLine.setAttribute('x1', startPoint.x)
      tempLine.setAttribute('y1', startPoint.y)
      tempLine.setAttribute('x2', startPoint.x)
      tempLine.setAttribute('y2', startPoint.y)
      tempLine.setAttribute('stroke', toolkit.color)
      tempLine.setAttribute('stroke-width', toolkit.lineWidth)
      tempLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(tempLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', toolkit.color)
      tempRect.setAttribute('stroke-width', toolkit.lineWidth)
      tempRect.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      tempCircle.setAttribute('cx', startPoint.x)
      tempCircle.setAttribute('cy', startPoint.y)
      tempCircle.setAttribute('r', 0)
      tempCircle.setAttribute('stroke', toolkit.color)
      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)
      tempCircle.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
      svg.appendChild(tempCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      tempEllipse.setAttribute('cx', startPoint.x)
      tempEllipse.setAttribute('cy', startPoint.y)
      tempEllipse.setAttribute('rx', 0)
      tempEllipse.setAttribute('ry', 0)
      tempEllipse.setAttribute('stroke', toolkit.color)
      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      tempEllipse.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
      svg.appendChild(tempEllipse)
    }
  })

  svg.addEventListener('mousemove', (e) => {
    if (!isDrawing || !startPoint) return

    const pos = getMousePosition(e)

    if (toolkit.operation === 'line' && tempLine) {
      tempLine.setAttribute('x2', pos.x)
      tempLine.setAttribute('y2', pos.y)
    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {
      let x = Math.min(startPoint.x, pos.x)
      let y = Math.min(startPoint.y, pos.y)
      let width = Math.abs(pos.x - startPoint.x)
      let height = Math.abs(pos.y - startPoint.y)

      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
        if (pos.x < startPoint.x) {
          x = startPoint.x - width
        } else {
          x = startPoint.x
        }
      }

      if (height < toolkit.lineWidth) {
        height = toolkit.lineWidth
        if (pos.y < startPoint.y) {
          y = startPoint.y - height
        } else {
          y = startPoint.y
        }
      }

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const r = width / 2

      tempCircle.setAttribute('cx', cx)
      tempCircle.setAttribute('cy', cy)
      tempCircle.setAttribute('r', r)
    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const rx = width / 2
      const ry = height / 2

      tempEllipse.setAttribute('cx', cx)
      tempEllipse.setAttribute('cy', cy)
      tempEllipse.setAttribute('rx', rx)
      tempEllipse.setAttribute('ry', ry)
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !startPoint) return

    isDrawing = false
    const pos = getMousePosition(e)

    if (toolkit.operation === 'line') {
      if (tempLine) {
        let x1 = parseFloat(tempLine.getAttribute('x1'))
        let y1 = parseFloat(tempLine.getAttribute('y1'))
        let x2 = pos.x
        let y2 = pos.y

        let dx = x2 - x1
        let dy = y2 - y1
        let length = Math.hypot(dx, dy)

        if (length === 0) {
          svg.removeChild(tempLine)
          tempLine = null
        } else {
          if (length < toolkit.lineWidth) {
            const scale = toolkit.lineWidth / length
            dx *= scale
            dy *= scale
            x2 = x1 + dx
            y2 = y1 + dy
          }
          tempLine.setAttribute('x2', x2)
          tempLine.setAttribute('y2', y2)
        }
      }

      tempLine = null
    } else if (toolkit.operation === 'rect') {
      if (tempRect && !tempCircle && !tempEllipse) {
        let x = Math.min(startPoint.x, pos.x)
        let y = Math.min(startPoint.y, pos.y)
        let width = Math.abs(pos.x - startPoint.x)
        let height = Math.abs(pos.y - startPoint.y)

        if (width < toolkit.lineWidth) {
          width = toolkit.lineWidth
          if (pos.x < startPoint.x) {
            x = startPoint.x - width
          } else {
            x = startPoint.x
          }
        }

        if (height < toolkit.lineWidth) {
          height = toolkit.lineWidth
          if (pos.y < startPoint.y) {
            y = startPoint.y - height
          } else {
            y = startPoint.y
          }
        }

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
        }
      }

      tempRect = null
    } else if (toolkit.operation === 'circle') {
      if (tempRect && tempCircle) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const r = width / 2

        tempCircle.setAttribute('cx', cx)
        tempCircle.setAttribute('cy', cy)
        tempCircle.setAttribute('r', r)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempCircle)
        }
      }

      tempRect = null
      tempCircle = null
    } else if (toolkit.operation === 'ellipse') {
      if (tempRect && tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const rx = width / 2
        const ry = height / 2

        tempEllipse.setAttribute('cx', cx)
        tempEllipse.setAttribute('cy', cy)
        tempEllipse.setAttribute('rx', rx)
        tempEllipse.setAttribute('ry', ry)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempEllipse)
        }
      }

      tempRect = null
      tempEllipse = null
    }

    startPoint = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = e.target
      if (target && target !== svg && target instanceof SVGElement) {
        const tagName = target.tagName.toLowerCase()
        if (tagName === 'rect' || tagName === 'circle' || tagName === 'ellipse' || tagName === 'polygon' || tagName === 'path') {
          target.setAttribute('fill', toolkit.color)
        }
      }
    } else if (toolkit.operation === 'copy') {
      const target = e.target
      if (target && target !== svg && target instanceof SVGElement) {
        const tagName = target.tagName.toLowerCase()
        if (tagName === 'line') {
          const newLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
          const x1 = parseFloat(target.getAttribute('x1')) + 20
          const y1 = parseFloat(target.getAttribute('y1')) + 20
          const x2 = parseFloat(target.getAttribute('x2')) + 20
          const y2 = parseFloat(target.getAttribute('y2')) + 20
          newLine.setAttribute('x1', x1)
          newLine.setAttribute('y1', y1)
          newLine.setAttribute('x2', x2)
          newLine.setAttribute('y2', y2)
          newLine.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
          newLine.setAttribute('stroke-width', target.getAttribute('stroke-width') || toolkit.lineWidth)
          if (target.getAttribute('stroke-linecap')) {
            newLine.setAttribute('stroke-linecap', target.getAttribute('stroke-linecap'))
          }
          svg.appendChild(newLine)
        } else if (tagName === 'rect') {
          const newRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
          const x = parseFloat(target.getAttribute('x')) + 20
          const y = parseFloat(target.getAttribute('y')) + 20
          const width = target.getAttribute('width')
          const height = target.getAttribute('height')
          newRect.setAttribute('x', x)
          newRect.setAttribute('y', y)
          newRect.setAttribute('width', width)
          newRect.setAttribute('height', height)
          if (target.getAttribute('stroke')) {
            newRect.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newRect.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newRect.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newRect.setAttribute('fill', 'white')
          }
          svg.appendChild(newRect)
        } else if (tagName === 'circle') {
          const newCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
          const cx = parseFloat(target.getAttribute('cx')) + 20
          const cy = parseFloat(target.getAttribute('cy')) + 20
          const r = target.getAttribute('r')
          newCircle.setAttribute('cx', cx)
          newCircle.setAttribute('cy', cy)
          newCircle.setAttribute('r', r)
          if (target.getAttribute('stroke')) {
            newCircle.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newCircle.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newCircle.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newCircle.setAttribute('fill', 'white')
          }
          svg.appendChild(newCircle)
        } else if (tagName === 'ellipse') {
          const newEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
          const cx = parseFloat(target.getAttribute('cx')) + 20
          const cy = parseFloat(target.getAttribute('cy')) + 20
          const rx = target.getAttribute('rx')
          const ry = target.getAttribute('ry')
          newEllipse.setAttribute('cx', cx)
          newEllipse.setAttribute('cy', cy)
          newEllipse.setAttribute('rx', rx)
          newEllipse.setAttribute('ry', ry)
          if (target.getAttribute('stroke')) {
            newEllipse.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newEllipse.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newEllipse.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newEllipse.setAttribute('fill', 'white')
          }
          svg.appendChild(newEllipse)
        } else if (tagName === 'polygon') {
          const newPolygon = document.createElementNS('http://www.w3.org/2000/svg', 'polygon')
          const points = target.getAttribute('points')
          if (points) {
            const newPoints = points
              .trim()
              .split(/\s+/)
              .map((pair) => {
                const [px, py] = pair.split(',').map(parseFloat)
                return `${px + 20},${py + 20}`
              })
              .join(' ')
            newPolygon.setAttribute('points', newPoints)
          }
          if (target.getAttribute('stroke')) {
            newPolygon.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newPolygon.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newPolygon.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newPolygon.setAttribute('fill', 'white')
          }
          svg.appendChild(newPolygon)
        } else if (tagName === 'path') {
          const newPath = document.createElementNS('http://www.w3.org/2000/svg', 'path')
          const d = target.getAttribute('d')
          if (d) {
            const tokenRegex = /([a-zA-Z])|(-?\d*\.?\d+(?:e[-+]?\d+)?)/g
            const tokens = d.match(tokenRegex) || []
            let result = ''
            let i = 0
            while (i < tokens.length) {
              const token = tokens[i]
              if (/[a-zA-Z]/.test(token)) {
                result += token
                i += 1
              } else {
                const x = parseFloat(token) + 20
                const yToken = tokens[i + 1]
                if (yToken === undefined || /[a-zA-Z]/.test(yToken)) {
                  result += x
                  i += 1
                } else {
                  const y = parseFloat(yToken) + 20
                  result += `${x} ${y}`
                  i += 2
                }
              }
              if (i < tokens.length) {
                result += ' '
              }
            }
            newPath.setAttribute('d', result.trim())
          }
          if (target.getAttribute('stroke')) {
            newPath.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newPath.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newPath.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newPath.setAttribute('fill', 'white')
          }
          svg.appendChild(newPath)
        }
      }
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: d3-viz\ndescription: Creating interactive data visualisations using d3.js. This skill should be used when creating custom charts, graphs, network diagrams, geographic visualisations, or any complex SVG-based data visualisation that requires fine-grained control over visual elements, transitions, or interactions. Use this for bespoke visualisations beyond standard charting libraries, whether in React, Vue, Svelte, vanilla JavaScript, or any other environment.\n---\n\n# D3.js Visualisation\n\n## Overview\n\nThis skill provides guidance for creating sophisticated, interactive data visualisations using d3.js. D3.js (Data-Driven Documents) excels at binding data to DOM elements and applying data-driven transformations to create custom, publication-quality visualisations with precise control over every visual element. The techniques work across any JavaScript environment, including vanilla JavaScript, React, Vue, Svelte, and other frameworks.\n\n## When to use d3.js\n\n**Use d3.js for:**\n- Custom visualisations requiring unique visual encodings or layouts\n- Interactive explorations with complex pan, zoom, or brush behaviours\n- Network/graph visualisations (force-directed layouts, tree diagrams, hierarchies, chord diagrams)\n- Geographic visualisations with custom projections\n- Visualisations requiring smooth, choreographed transitions\n- Publication-quality graphics with fine-grained styling control\n- Novel chart types not available in standard libraries\n\n**Consider alternatives for:**\n- 3D visualisations - use Three.js instead\n\n## Core workflow\n\n### 1. Set up d3.js\n\nImport d3 at the top of your script:\n\n```javascript\nimport * as d3 from 'd3';\n```\n\nOr use the CDN version (7.x):\n\n```html\n<script src=\"https://d3js.org/d3.v7.min.js\"></script>\n```\n\nAll modules (scales, axes, shapes, transitions, etc.) are accessible through the `d3` namespace.\n\n### 2. Choose the integration pattern\n\n**Pattern A: Direct DOM manipulation (recommended for most cases)**\nUse d3 to select DOM elements and manipulate them imperatively. This works in any JavaScript environment:\n\n```javascript\nfunction drawChart(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Select by ID, class, or DOM element\n\n  // Clear previous content\n  svg.selectAll(\"*\").remove();\n\n  // Set up dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n\n  // Create scales, axes, and draw visualisation\n  // ... d3 code here ...\n}\n\n// Call when data changes\ndrawChart(myData);\n```\n\n**Pattern B: Declarative rendering (for frameworks with templating)**\nUse d3 for data calculations (scales, layouts) but render elements via your framework:\n\n```javascript\nfunction getChartElements(data) {\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([0, 400]);\n\n  return data.map((d, i) => ({\n    x: 50,\n    y: i * 30,\n    width: xScale(d.value),\n    height: 25\n  }));\n}\n\n// In React: {getChartElements(data).map((d, i) => <rect key={i} {...d} fill=\"steelblue\" />)}\n// In Vue: v-for directive over the returned array\n// In vanilla JS: Create elements manually from the returned data\n```\n\nUse Pattern A for complex visualisations with transitions, interactions, or when leveraging d3's full capabilities. Use Pattern B for simpler visualisations or when your framework prefers declarative rendering.\n\n### 3. Structure the visualisation code\n\nFollow this standard structure in your drawing function:\n\n```javascript\nfunction drawVisualization(data) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart'); // Or pass a selector/element\n  svg.selectAll(\"*\").remove(); // Clear previous render\n\n  // 1. Define dimensions\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // 2. Create main group with margins\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // 3. Create scales\n  const xScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.x)])\n    .range([0, innerWidth]);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.y)])\n    .range([innerHeight, 0]); // Note: inverted for SVG coordinates\n\n  // 4. Create and append axes\n  const xAxis = d3.axisBottom(xScale);\n  const yAxis = d3.axisLeft(yScale);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(xAxis);\n\n  g.append(\"g\")\n    .call(yAxis);\n\n  // 5. Bind data and create visual elements\n  g.selectAll(\"circle\")\n    .data(data)\n    .join(\"circle\")\n    .attr(\"cx\", d => xScale(d.x))\n    .attr(\"cy\", d => yScale(d.y))\n    .attr(\"r\", 5)\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Call when data changes\ndrawVisualization(myData);\n```\n\n### 4. Implement responsive sizing\n\nMake visualisations responsive to container size:\n\n```javascript\nfunction setupResponsiveChart(containerId, data) {\n  const container = document.getElementById(containerId);\n  const svg = d3.select(`#${containerId}`).append('svg');\n\n  function updateChart() {\n    const { width, height } = container.getBoundingClientRect();\n    svg.attr('width', width).attr('height', height);\n\n    // Redraw visualisation with new dimensions\n    drawChart(data, svg, width, height);\n  }\n\n  // Update on initial load\n  updateChart();\n\n  // Update on window resize\n  window.addEventListener('resize', updateChart);\n\n  // Return cleanup function\n  return () => window.removeEventListener('resize', updateChart);\n}\n\n// Usage:\n// const cleanup = setupResponsiveChart('chart-container', myData);\n// cleanup(); // Call when component unmounts or element removed\n```\n\nOr use ResizeObserver for more direct container monitoring:\n\n```javascript\nfunction setupResponsiveChartWithObserver(svgElement, data) {\n  const observer = new ResizeObserver(() => {\n    const { width, height } = svgElement.getBoundingClientRect();\n    d3.select(svgElement)\n      .attr('width', width)\n      .attr('height', height);\n\n    // Redraw visualisation\n    drawChart(data, d3.select(svgElement), width, height);\n  });\n\n  observer.observe(svgElement.parentElement);\n  return () => observer.disconnect();\n}\n```\n\n## Common visualisation patterns\n\n### Bar chart\n\n```javascript\nfunction drawBarChart(data, svgElement) {\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select(svgElement);\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 400;\n  const margin = { top: 20, right: 30, bottom: 40, left: 50 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  const xScale = d3.scaleBand()\n    .domain(data.map(d => d.category))\n    .range([0, innerWidth])\n    .padding(0.1);\n\n  const yScale = d3.scaleLinear()\n    .domain([0, d3.max(data, d => d.value)])\n    .range([innerHeight, 0]);\n\n  g.append(\"g\")\n    .attr(\"transform\", `translate(0,${innerHeight})`)\n    .call(d3.axisBottom(xScale));\n\n  g.append(\"g\")\n    .call(d3.axisLeft(yScale));\n\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.category))\n    .attr(\"y\", d => yScale(d.value))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", d => innerHeight - yScale(d.value))\n    .attr(\"fill\", \"steelblue\");\n}\n\n// Usage:\n// drawBarChart(myData, document.getElementById('chart'));\n```\n\n### Line chart\n\n```javascript\nconst line = d3.line()\n  .x(d => xScale(d.date))\n  .y(d => yScale(d.value))\n  .curve(d3.curveMonotoneX); // Smooth curve\n\ng.append(\"path\")\n  .datum(data)\n  .attr(\"fill\", \"none\")\n  .attr(\"stroke\", \"steelblue\")\n  .attr(\"stroke-width\", 2)\n  .attr(\"d\", line);\n```\n\n### Scatter plot\n\n```javascript\ng.selectAll(\"circle\")\n  .data(data)\n  .join(\"circle\")\n  .attr(\"cx\", d => xScale(d.x))\n  .attr(\"cy\", d => yScale(d.y))\n  .attr(\"r\", d => sizeScale(d.size)) // Optional: size encoding\n  .attr(\"fill\", d => colourScale(d.category)) // Optional: colour encoding\n  .attr(\"opacity\", 0.7);\n```\n\n### Chord diagram\n\nA chord diagram shows relationships between entities in a circular layout, with ribbons representing flows between them:\n\n```javascript\nfunction drawChordDiagram(data) {\n  // data format: array of objects with source, target, and value\n  // Example: [{ source: 'A', target: 'B', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 600;\n  const height = 600;\n  const innerRadius = Math.min(width, height) * 0.3;\n  const outerRadius = innerRadius + 30;\n\n  // Create matrix from data\n  const nodes = Array.from(new Set(data.flatMap(d => [d.source, d.target])));\n  const matrix = Array.from({ length: nodes.length }, () => Array(nodes.length).fill(0));\n\n  data.forEach(d => {\n    const i = nodes.indexOf(d.source);\n    const j = nodes.indexOf(d.target);\n    matrix[i][j] += d.value;\n    matrix[j][i] += d.value;\n  });\n\n  // Create chord layout\n  const chord = d3.chord()\n    .padAngle(0.05)\n    .sortSubgroups(d3.descending);\n\n  const arc = d3.arc()\n    .innerRadius(innerRadius)\n    .outerRadius(outerRadius);\n\n  const ribbon = d3.ribbon()\n    .source(d => d.source)\n    .target(d => d.target);\n\n  const colourScale = d3.scaleOrdinal(d3.schemeCategory10)\n    .domain(nodes);\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\n  const chords = chord(matrix);\n\n  // Draw ribbons\n  g.append(\"g\")\n    .attr(\"fill-opacity\", 0.67)\n    .selectAll(\"path\")\n    .data(chords)\n    .join(\"path\")\n    .attr(\"d\", ribbon)\n    .attr(\"fill\", d => colourScale(nodes[d.source.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.source.index])).darker());\n\n  // Draw groups (arcs)\n  const group = g.append(\"g\")\n    .selectAll(\"g\")\n    .data(chords.groups)\n    .join(\"g\");\n\n  group.append(\"path\")\n    .attr(\"d\", arc)\n    .attr(\"fill\", d => colourScale(nodes[d.index]))\n    .attr(\"stroke\", d => d3.rgb(colourScale(nodes[d.index])).darker());\n\n  // Add labels\n  group.append(\"text\")\n    .each(d => { d.angle = (d.startAngle + d.endAngle) / 2; })\n    .attr(\"dy\", \"0.31em\")\n    .attr(\"transform\", d => `rotate(${(d.angle * 180 / Math.PI) - 90})translate(${outerRadius + 30})${d.angle > Math.PI ? \"rotate(180)\" : \"\"}`)\n    .attr(\"text-anchor\", d => d.angle > Math.PI ? \"end\" : null)\n    .text((d, i) => nodes[i])\n    .style(\"font-size\", \"12px\");\n}\n```\n\n### Heatmap\n\nA heatmap uses colour to encode values in a two-dimensional grid, useful for showing patterns across categories:\n\n```javascript\nfunction drawHeatmap(data) {\n  // data format: array of objects with row, column, and value\n  // Example: [{ row: 'A', column: 'X', value: 10 }, ...]\n\n  if (!data || data.length === 0) return;\n\n  const svg = d3.select('#chart');\n  svg.selectAll(\"*\").remove();\n\n  const width = 800;\n  const height = 600;\n  const margin = { top: 100, right: 30, bottom: 30, left: 100 };\n  const innerWidth = width - margin.left - margin.right;\n  const innerHeight = height - margin.top - margin.bottom;\n\n  // Get unique rows and columns\n  const rows = Array.from(new Set(data.map(d => d.row)));\n  const columns = Array.from(new Set(data.map(d => d.column)));\n\n  const g = svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`);\n\n  // Create scales\n  const xScale = d3.scaleBand()\n    .domain(columns)\n    .range([0, innerWidth])\n    .padding(0.01);\n\n  const yScale = d3.scaleBand()\n    .domain(rows)\n    .range([0, innerHeight])\n    .padding(0.01);\n\n  // Colour scale for values\n  const colourScale = d3.scaleSequential(d3.interpolateYlOrRd)\n    .domain([0, d3.max(data, d => d.value)]);\n\n  // Draw rectangles\n  g.selectAll(\"rect\")\n    .data(data)\n    .join(\"rect\")\n    .attr(\"x\", d => xScale(d.column))\n    .attr(\"y\", d => yScale(d.row))\n    .attr(\"width\", xScale.bandwidth())\n    .attr(\"height\", yScale.bandwidth())\n    .attr(\"fill\", d => colourScale(d.value));\n\n  // Add x-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(columns)\n    .join(\"text\")\n    .attr(\"x\", d => xScale(d) + xScale.bandwidth() / 2)\n    .attr(\"y\", -10)\n    .attr(\"text-anchor\", \"middle\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add y-axis labels\n  svg.append(\"g\")\n    .attr(\"transform\", `translate(${margin.left},${margin.top})`)\n    .selectAll(\"text\")\n    .data(rows)\n    .join(\"text\")\n    .attr(\"x\", -10)\n    .attr(\"y\", d => yScale(d) + yScale.bandwidth() / 2)\n    .attr(\"dy\", \"0.35em\")\n    .attr(\"text-anchor\", \"end\")\n    .text(d => d)\n    .style(\"font-size\", \"12px\");\n\n  // Add colour legend\n  const legendWidth = 20;\n  const legendHeight = 200;\n  const legend = svg.append(\"g\")\n    .attr(\"transform\", `translate(${width - 60},${margin.top})`);\n\n  const legendScale = d3.scaleLinear()\n    .domain(colourScale.domain())\n    .range([legendHeight, 0]);\n\n  const legendAxis = d3.axisRight(legendScale)\n    .ticks(5);\n\n  // Draw colour gradient in legend\n  for (let i = 0; i < legendHeight; i++) {\n    legend.append(\"rect\")\n      .attr(\"y\", i)\n      .attr(\"width\", legendWidth)\n      .attr(\"height\", 1)\n      .attr(\"fill\", colourScale(legendScale.invert(i)));\n  }\n\n  legend.append(\"g\")\n    .attr(\"transform\", `translate(${legendWidth},0)`)\n    .call(legendAxis);\n}\n```\n\n### Pie chart\n\n```javascript\nconst pie = d3.pie()\n  .value(d => d.value)\n  .sort(null);\n\nconst arc = d3.arc()\n  .innerRadius(0)\n  .outerRadius(Math.min(width, height) / 2 - 20);\n\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n\nconst g = svg.append(\"g\")\n  .attr(\"transform\", `translate(${width / 2},${height / 2})`);\n\ng.selectAll(\"path\")\n  .data(pie(data))\n  .join(\"path\")\n  .attr(\"d\", arc)\n  .attr(\"fill\", (d, i) => colourScale(i))\n  .attr(\"stroke\", \"white\")\n  .attr(\"stroke-width\", 2);\n```\n\n### Force-directed network\n\n```javascript\nconst simulation = d3.forceSimulation(nodes)\n  .force(\"link\", d3.forceLink(links).id(d => d.id).distance(100))\n  .force(\"charge\", d3.forceManyBody().strength(-300))\n  .force(\"center\", d3.forceCenter(width / 2, height / 2));\n\nconst link = g.selectAll(\"line\")\n  .data(links)\n  .join(\"line\")\n  .attr(\"stroke\", \"#999\")\n  .attr(\"stroke-width\", 1);\n\nconst node = g.selectAll(\"circle\")\n  .data(nodes)\n  .join(\"circle\")\n  .attr(\"r\", 8)\n  .attr(\"fill\", \"steelblue\")\n  .call(d3.drag()\n    .on(\"start\", dragstarted)\n    .on(\"drag\", dragged)\n    .on(\"end\", dragended));\n\nsimulation.on(\"tick\", () => {\n  link\n    .attr(\"x1\", d => d.source.x)\n    .attr(\"y1\", d => d.source.y)\n    .attr(\"x2\", d => d.target.x)\n    .attr(\"y2\", d => d.target.y);\n  \n  node\n    .attr(\"cx\", d => d.x)\n    .attr(\"cy\", d => d.y);\n});\n\nfunction dragstarted(event) {\n  if (!event.active) simulation.alphaTarget(0.3).restart();\n  event.subject.fx = event.subject.x;\n  event.subject.fy = event.subject.y;\n}\n\nfunction dragged(event) {\n  event.subject.fx = event.x;\n  event.subject.fy = event.y;\n}\n\nfunction dragended(event) {\n  if (!event.active) simulation.alphaTarget(0);\n  event.subject.fx = null;\n  event.subject.fy = null;\n}\n```\n\n## Adding interactivity\n\n### Tooltips\n\n```javascript\n// Create tooltip div (outside SVG)\nconst tooltip = d3.select(\"body\").append(\"div\")\n  .attr(\"class\", \"tooltip\")\n  .style(\"position\", \"absolute\")\n  .style(\"visibility\", \"hidden\")\n  .style(\"background-color\", \"white\")\n  .style(\"border\", \"1px solid #ddd\")\n  .style(\"padding\", \"10px\")\n  .style(\"border-radius\", \"4px\")\n  .style(\"pointer-events\", \"none\");\n\n// Add to elements\ncircles\n  .on(\"mouseover\", function(event, d) {\n    d3.select(this).attr(\"opacity\", 1);\n    tooltip\n      .style(\"visibility\", \"visible\")\n      .html(`<strong>${d.label}</strong><br/>Value: ${d.value}`);\n  })\n  .on(\"mousemove\", function(event) {\n    tooltip\n      .style(\"top\", (event.pageY - 10) + \"px\")\n      .style(\"left\", (event.pageX + 10) + \"px\");\n  })\n  .on(\"mouseout\", function() {\n    d3.select(this).attr(\"opacity\", 0.7);\n    tooltip.style(\"visibility\", \"hidden\");\n  });\n```\n\n### Zoom and pan\n\n```javascript\nconst zoom = d3.zoom()\n  .scaleExtent([0.5, 10])\n  .on(\"zoom\", (event) => {\n    g.attr(\"transform\", event.transform);\n  });\n\nsvg.call(zoom);\n```\n\n### Click interactions\n\n```javascript\ncircles\n  .on(\"click\", function(event, d) {\n    // Handle click (dispatch event, update app state, etc.)\n    console.log(\"Clicked:\", d);\n\n    // Visual feedback\n    d3.selectAll(\"circle\").attr(\"fill\", \"steelblue\");\n    d3.select(this).attr(\"fill\", \"orange\");\n\n    // Optional: dispatch custom event for your framework/app to listen to\n    // window.dispatchEvent(new CustomEvent('chartClick', { detail: d }));\n  });\n```\n\n## Transitions and animations\n\nAdd smooth transitions to visual changes:\n\n```javascript\n// Basic transition\ncircles\n  .transition()\n  .duration(750)\n  .attr(\"r\", 10);\n\n// Chained transitions\ncircles\n  .transition()\n  .duration(500)\n  .attr(\"fill\", \"orange\")\n  .transition()\n  .duration(500)\n  .attr(\"r\", 15);\n\n// Staggered transitions\ncircles\n  .transition()\n  .delay((d, i) => i * 50)\n  .duration(500)\n  .attr(\"cy\", d => yScale(d.value));\n\n// Custom easing\ncircles\n  .transition()\n  .duration(1000)\n  .ease(d3.easeBounceOut)\n  .attr(\"r\", 10);\n```\n\n## Scales reference\n\n### Quantitative scales\n\n```javascript\n// Linear scale\nconst xScale = d3.scaleLinear()\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Log scale (for exponential data)\nconst logScale = d3.scaleLog()\n  .domain([1, 1000])\n  .range([0, 500]);\n\n// Power scale\nconst powScale = d3.scalePow()\n  .exponent(2)\n  .domain([0, 100])\n  .range([0, 500]);\n\n// Time scale\nconst timeScale = d3.scaleTime()\n  .domain([new Date(2020, 0, 1), new Date(2024, 0, 1)])\n  .range([0, 500]);\n```\n\n### Ordinal scales\n\n```javascript\n// Band scale (for bar charts)\nconst bandScale = d3.scaleBand()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400])\n  .padding(0.1);\n\n// Point scale (for line/scatter categories)\nconst pointScale = d3.scalePoint()\n  .domain(['A', 'B', 'C', 'D'])\n  .range([0, 400]);\n\n// Ordinal scale (for colours)\nconst colourScale = d3.scaleOrdinal(d3.schemeCategory10);\n```\n\n### Sequential scales\n\n```javascript\n// Sequential colour scale\nconst colourScale = d3.scaleSequential(d3.interpolateBlues)\n  .domain([0, 100]);\n\n// Diverging colour scale\nconst divScale = d3.scaleDiverging(d3.interpolateRdBu)\n  .domain([-10, 0, 10]);\n```\n\n## Best practices\n\n### Data preparation\n\nAlways validate and prepare data before visualisation:\n\n```javascript\n// Filter invalid values\nconst cleanData = data.filter(d => d.value != null && !isNaN(d.value));\n\n// Sort data if order matters\nconst sortedData = [...data].sort((a, b) => b.value - a.value);\n\n// Parse dates\nconst parsedData = data.map(d => ({\n  ...d,\n  date: d3.timeParse(\"%Y-%m-%d\")(d.date)\n}));\n```\n\n### Performance optimisation\n\nFor large datasets (>1000 elements):\n\n```javascript\n// Use canvas instead of SVG for many elements\n// Use quadtree for collision detection\n// Simplify paths with d3.line().curve(d3.curveStep)\n// Implement virtual scrolling for large lists\n// Use requestAnimationFrame for custom animations\n```\n\n### Accessibility\n\nMake visualisations accessible:\n\n```javascript\n// Add ARIA labels\nsvg.attr(\"role\", \"img\")\n   .attr(\"aria-label\", \"Bar chart showing quarterly revenue\");\n\n// Add title and description\nsvg.append(\"title\").text(\"Quarterly Revenue 2024\");\nsvg.append(\"desc\").text(\"Bar chart showing revenue growth across four quarters\");\n\n// Ensure sufficient colour contrast\n// Provide keyboard navigation for interactive elements\n// Include data table alternative\n```\n\n### Styling\n\nUse consistent, professional styling:\n\n```javascript\n// Define colour palettes upfront\nconst colours = {\n  primary: '#4A90E2',\n  secondary: '#7B68EE',\n  background: '#F5F7FA',\n  text: '#333333',\n  gridLines: '#E0E0E0'\n};\n\n// Apply consistent typography\nsvg.selectAll(\"text\")\n  .style(\"font-family\", \"Inter, sans-serif\")\n  .style(\"font-size\", \"12px\");\n\n// Use subtle grid lines\ng.selectAll(\".tick line\")\n  .attr(\"stroke\", colours.gridLines)\n  .attr(\"stroke-dasharray\", \"2,2\");\n```\n\n## Common issues and solutions\n\n**Issue**: Axes not appearing\n- Ensure scales have valid domains (check for NaN values)\n- Verify axis is appended to correct group\n- Check transform translations are correct\n\n**Issue**: Transitions not working\n- Call `.transition()` before attribute changes\n- Ensure elements have unique keys for proper data binding\n- Check that useEffect dependencies include all changing data\n\n**Issue**: Responsive sizing not working\n- Use ResizeObserver or window resize listener\n- Update dimensions in state to trigger re-render\n- Ensure SVG has width/height attributes or viewBox\n\n**Issue**: Performance problems\n- Limit number of DOM elements (consider canvas for >1000 items)\n- Debounce resize handlers\n- Use `.join()` instead of separate enter/update/exit selections\n- Avoid unnecessary re-renders by checking dependencies\n\n## Resources\n\n### references/\nContains detailed reference materials:\n- `d3-patterns.md` - Comprehensive collection of visualisation patterns and code examples\n- `scale-reference.md` - Complete guide to d3 scales with examples\n- `colour-schemes.md` - D3 colour schemes and palette recommendations\n\n### assets/\n\nContains boilerplate templates:\n\n- `chart-template.js` - Starter template for basic chart\n- `interactive-template.js` - Template with tooltips, zoom, and interactions\n- `sample-data.json` - Example datasets for testing\n\nThese templates work with vanilla JavaScript, React, Vue, Svelte, or any other JavaScript environment. Adapt them as needed for your specific framework.\n\nTo use these resources, read the relevant files when detailed guidance is needed for specific visualisation types or patterns.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Canvas.scss\n.canvas {\n  flex: 1;\n  background-color: #eee;\n\n  // & > * {\n  //   transform-origin: center;\n  // }\n}\n``````common/Toolkit.js\nimport { EventEmitter } from './util'\n\nexport class Toolkit extends EventEmitter {\n  /**\n   * @param {string} toolkitSelector\n   */\n  constructor(toolkitSelector) {\n    super()\n\n    // @ts-ignore\n    this.root = document.querySelector(toolkitSelector)\n\n    this.bindEvents()\n  }\n\n  bindEvents() {\n    const { root } = this\n    root.querySelectorAll('input[name=\"operation\"]').forEach((el) => {\n      el.addEventListener('change', () => {\n        console.log('[change]', el)\n\n        // @ts-ignore\n        this.operationInput = el\n        this.emit('operation-change', this.operation)\n      })\n    })\n\n    const moveLabel = root.querySelector('.move')\n    let prevLabel = null\n    let isPressingBlankspace = false\n    document.addEventListener('keydown', (e) => {\n      if (!isPressingBlankspace && e.key === ' ') {\n        isPressingBlankspace = true\n        prevLabel = this.operationInput?.parentElement\n        console.log({ isPressingBlankspace, prevLabel })\n        // @ts-ignore\n        moveLabel?.click()\n      }\n    })\n\n    document.addEventListener('keyup', (e) => {\n      if (e.key === ' ') {\n        isPressingBlankspace = false\n        console.log({ isPressingBlankspace, prevLabel })\n        prevLabel?.click()\n      }\n    })\n  }\n\n  /** @type {HTMLElement} */\n  root\n\n  /** @return {string | null | undefined} */\n  get operation() {\n    return this.operationInput?.value\n  }\n\n  /** @return {number} */\n  get lineWidth() {\n    return parseFloat(this.lineWidthInput.value)\n  }\n\n  /** @return {string} */\n  get color() {\n    return this.colorInput.value\n  }\n\n  //////////////////////////////////////////////////////////////////////////////\n  // Controls\n  //////////////////////////////////////////////////////////////////////////////\n  /** @return {HTMLInputElement | null} */\n  get operationInput() {\n    // @ts-ignore\n    return this._operationInput\n  }\n\n  /** @param {HTMLInputElement} _operationInput */\n  set operationInput(_operationInput) {\n    this._operationInput = _operationInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get lineWidthInput() {\n    if (!this._lineWidthInput) this._lineWidthInput = this.root.querySelector('.line-width')\n    // @ts-ignore\n    return this._lineWidthInput\n  }\n\n  /** @return {HTMLInputElement} */\n  get colorInput() {\n    if (!this._colorInput) this._colorInput = this.root.querySelector('.color')\n    // @ts-ignore\n    return this._colorInput\n  }\n}\n``````common/Toolkit.scss\n$move-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2L8 6h8L12 2zM12 22l4-4h-8l4 4zM2 12l4-4v8L2 12zM22 12l-4 4V8l4 4z' fill='black'/></svg>\");\n$rotate-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 4V2C6.48 2 2 6.48 2 12h2c0-4.42 3.58-8 8-8zm0 16c-4.42 0-8-3.58-8-8H2c0 5.52 4.48 10 10 10v-2zm0-14V4c4.42 0 8 3.58 8 8h2c0-5.52-4.48-10-10-10zm0 16v2c5.52 0 10-4.48 10-10h-2c0 4.42-3.58 8-8 8z' fill='black'/></svg>\");\n$zoom-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='10' cy='10' r='7' stroke='black' stroke-width='2' fill='none'/><line x1='15' y1='15' x2='20' y2='20' stroke='black' stroke-width='2'/></svg>\");\n$copy-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='4' y='4' width='12' height='12' stroke='black' stroke-width='2' fill='none'/><path d='M8 8h12v12H8V8z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$delete-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z' fill='black'/></svg>\");\n$fill-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 -3 24 24'><path d='M16.56 8.94L7.62 0 6.21 1.41l2.38 2.38-5.15 5.15c-.59.59-.59 1.54 0 2.12l5.5 5.5c.29.29.68.44 1.06.44s.77-.15 1.06-.44l5.5-5.5c.59-.58.59-1.53 0-2.12zM5.21 10L10 5.21 14.79 10H5.21zM19 11.5s-2 2.17-2 3.5c0 1.1.9 2 2 2s2-.9 2-2c0-1.33-2-3.5-2-3.5z' fill='black'/></svg>\");\n\n$rect-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><rect x='2' y='2' width='20' height='20' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$circle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><circle cx='12' cy='12' r='10' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$ellipse-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><ellipse cx='12' cy='12' rx='10' ry='6' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$triangle-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 3 L2 22 h20 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$trapezoid-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M4 18 L8 6 L16 6 L20 18 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$hexagon-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M12 2 L20 7 L20 17 L12 22 L4 17 L4 7 Z' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$line-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><line x1='2' y1='12' x2='22' y2='12' stroke='black' stroke-width='2'/></svg>\");\n$polyline-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><polyline points='2,12 8,4 16,16 22,8' stroke='black' stroke-width='2' fill='none'/></svg>\");\n$curve-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><path d='M2,12 C8,4 16,20 22,12'  stroke='black' stroke-width='2' fill='none'/></svg>\");\n$text-icon: url(\"data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20' viewBox='0 0 24 24'><text x='12' y='18' text-anchor='middle' font-size='20'>T</text></svg>\");\n\n.toolkit {\n  display: flex;\n  justify-content: space-between;\n  align-items: center;\n  padding: 4px;\n\n  .shape,\n  .operation {\n    display: flex;\n    gap: 8px;\n  }\n\n  input[type='radio'] {\n    appearance: none;\n    width: 0;\n    height: 0;\n    margin: 0;\n    padding: 0;\n  }\n\n  label {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 32px;\n    height: 32px;\n    transition: background-color 0.2s;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n\n    &:hover {\n      background-color: rgba(0, 0, 0, 0.1);\n    }\n  }\n\n  label:has(input[type='radio']:checked) {\n    background-color: rgba(0, 0, 0, 0.2);\n  }\n\n  label.rect {\n    background-image: $rect-icon;\n  }\n\n  label.circle {\n    background-image: $circle-icon;\n  }\n\n  label.ellipse {\n    background-image: $ellipse-icon;\n  }\n\n  label.triangle {\n    background-image: $triangle-icon;\n  }\n\n  label.trapezoid {\n    background-image: $trapezoid-icon;\n  }\n\n  label.hexagon {\n    background-image: $hexagon-icon;\n  }\n\n  label.line {\n    background-image: $line-icon;\n  }\n\n  label.polyline {\n    background-image: $polyline-icon;\n  }\n\n  label.curve {\n    background-image: $curve-icon;\n  }\n\n  label.text {\n    background-image: $text-icon;\n  }\n\n  label.move {\n    background-image: $move-icon;\n  }\n\n  label.rotate {\n    background-image: $rotate-icon;\n  }\n\n  label.zoom {\n    background-image: $zoom-icon;\n  }\n\n  label.copy {\n    background-image: $copy-icon;\n  }\n\n  label.delete {\n    background-image: $delete-icon;\n  }\n\n  label.fill {\n    background-image: $fill-icon;\n  }\n\n  &:has(input[type='radio'][value='move']:checked) + .canvas > * {\n    cursor: $move-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='zoom']:checked) + .canvas > * {\n    cursor: $zoom-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='rotate']:checked) + .canvas > * {\n    cursor: $rotate-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='copy']:checked) + .canvas > * {\n    cursor: $copy-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='delete']:checked) + .canvas > * {\n    cursor: $delete-icon 16 16, auto;\n  }\n\n  &:has(input[type='radio'][value='fill']:checked) + .canvas > * {\n    cursor: $fill-icon 16 16, auto;\n  }\n}\n``````common/config.scss\n$color: black;\n$bgColor: white;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vh;\n  overflow: hidden;\n}\n``````common/util.js\nexport class EventEmitter {\n  constructor() {\n    this.events = new Map()\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  on(event, callback) {\n    if (!this.events.has(event)) {\n      this.events.set(event, [])\n    }\n    this.events.get(event).push(callback)\n    return this\n  }\n\n  /**\n   * @param {string} event\n   * @param {any[]} args\n   */\n  emit(event, ...args) {\n    if (!this.events.has(event)) {\n      return false\n    }\n\n    this.events.get(event).forEach((callback) => {\n      callback.apply(this, args)\n    })\n    return true\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  once(event, callback) {\n    const wrapper = (...args) => {\n      callback.apply(this, args)\n      this.off(event, wrapper)\n    }\n    return this.on(event, wrapper)\n  }\n\n  /**\n   * @param {string} event\n   * @param {any} callback\n   */\n  off(event, callback) {\n    if (!this.events.has(event)) {\n      return this\n    }\n\n    if (!callback) {\n      this.events.delete(event)\n      return this\n    }\n\n    const listeners = this.events.get(event)\n    const filteredListeners = listeners.filter((cb) => cb !== callback)\n\n    if (filteredListeners.length) {\n      this.events.set(event, filteredListeners)\n    } else {\n      this.events.delete(event)\n    }\n\n    return this\n  }\n\n  listenerCount(event) {\n    if (!this.events.has(event)) {\n      return 0\n    }\n    return this.events.get(event).length\n  }\n\n  rawListeners(event) {\n    return this.events.get(event) || []\n  }\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Draw</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <div class=\"toolkit\">\n        <div class=\"shape\">\n          <label title=\"Rect\" class=\"rect\">\n            <input value=\"rect\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Circle\" class=\"circle\">\n            <input value=\"circle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Ellipse\" class=\"ellipse\">\n            <input value=\"ellipse\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Triangle\" class=\"triangle\">\n            <input value=\"triangle\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Trapezoid\" class=\"trapezoid\">\n            <input value=\"trapezoid\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Hexagon\" class=\"hexagon\">\n            <input value=\"hexagon\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Line\" class=\"line\">\n            <input value=\"line\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Polyline\" class=\"polyline\">\n            <input value=\"polyline\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Curve\" class=\"curve\">\n            <input value=\"curve\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Text\" class=\"text\">\n            <input value=\"text\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n        <div class=\"prop\">\n          <input class=\"line-width\" type=\"range\" value=\"9\" max=\"21\" min=\"1\" step=\"4\" />\n          <input class=\"color\" type=\"color\" value=\"#000000\" />\n        </div>\n        <div class=\"operation\">\n          <label title=\"Move\" class=\"move\">\n            <input value=\"move\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Rotate\" class=\"rotate\">\n            <input value=\"rotate\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Zoom\" class=\"zoom\">\n            <input value=\"zoom\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Copy\" class=\"copy\">\n            <input value=\"copy\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Delete\" class=\"delete\">\n            <input value=\"delete\" type=\"radio\" name=\"operation\" />\n          </label>\n          <label title=\"Fill\" class=\"fill\">\n            <input value=\"fill\" type=\"radio\" name=\"operation\" />\n          </label>\n        </div>\n      </div>\n      <svg class=\"canvas\" version=\"1.1\" xmlns=\"http://www.w3.org/2000/svg\"></svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport { Toolkit } from './common/Toolkit'\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const toolkit = new Toolkit('.toolkit')\n\n  const svg = document.querySelector('.canvas')\n\n  let isDrawing = false\n  let tempLine = null\n  let startPoint = null\n  let tempRect = null\n  let tempCircle = null\n  let tempEllipse = null\n\n  const getMousePosition = (evt) => {\n    const rect = svg.getBoundingClientRect()\n    return {\n      x: evt.clientX - rect.left,\n      y: evt.clientY - rect.top,\n    }\n  }\n\n  svg.addEventListener('mousedown', (e) => {\n    if (toolkit.operation === 'line') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n      tempLine.setAttribute('x1', startPoint.x)\n      tempLine.setAttribute('y1', startPoint.y)\n      tempLine.setAttribute('x2', startPoint.x)\n      tempLine.setAttribute('y2', startPoint.y)\n      tempLine.setAttribute('stroke', toolkit.color)\n      tempLine.setAttribute('stroke-width', toolkit.lineWidth)\n      tempLine.setAttribute('stroke-linecap', 'round')\n\n      svg.appendChild(tempLine)\n    } else if (toolkit.operation === 'rect') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', toolkit.color)\n      tempRect.setAttribute('stroke-width', toolkit.lineWidth)\n      tempRect.setAttribute('fill', 'white')\n\n      svg.appendChild(tempRect)\n    } else if (toolkit.operation === 'circle') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n      tempCircle.setAttribute('cx', startPoint.x)\n      tempCircle.setAttribute('cy', startPoint.y)\n      tempCircle.setAttribute('r', 0)\n      tempCircle.setAttribute('stroke', toolkit.color)\n      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)\n      tempCircle.setAttribute('fill', 'white')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempCircle)\n    } else if (toolkit.operation === 'ellipse') {\n      isDrawing = true\n      startPoint = getMousePosition(e)\n\n      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n      tempRect.setAttribute('x', startPoint.x)\n      tempRect.setAttribute('y', startPoint.y)\n      tempRect.setAttribute('width', 0)\n      tempRect.setAttribute('height', 0)\n      tempRect.setAttribute('stroke', 'none')\n      tempRect.setAttribute('fill', 'none')\n\n      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n      tempEllipse.setAttribute('cx', startPoint.x)\n      tempEllipse.setAttribute('cy', startPoint.y)\n      tempEllipse.setAttribute('rx', 0)\n      tempEllipse.setAttribute('ry', 0)\n      tempEllipse.setAttribute('stroke', toolkit.color)\n      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)\n      tempEllipse.setAttribute('fill', 'white')\n\n      svg.appendChild(tempRect)\n      svg.appendChild(tempEllipse)\n    }\n  })\n\n  svg.addEventListener('mousemove', (e) => {\n    if (!isDrawing || !startPoint) return\n\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line' && tempLine) {\n      tempLine.setAttribute('x2', pos.x)\n      tempLine.setAttribute('y2', pos.y)\n    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {\n      let x = Math.min(startPoint.x, pos.x)\n      let y = Math.min(startPoint.y, pos.y)\n      let width = Math.abs(pos.x - startPoint.x)\n      let height = Math.abs(pos.y - startPoint.y)\n\n      if (width < toolkit.lineWidth) {\n        width = toolkit.lineWidth\n        if (pos.x < startPoint.x) {\n          x = startPoint.x - width\n        } else {\n          x = startPoint.x\n        }\n      }\n\n      if (height < toolkit.lineWidth) {\n        height = toolkit.lineWidth\n        if (pos.y < startPoint.y) {\n          y = startPoint.y - height\n        } else {\n          y = startPoint.y\n        }\n      }\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const r = width / 2\n\n      tempCircle.setAttribute('cx', cx)\n      tempCircle.setAttribute('cy', cy)\n      tempCircle.setAttribute('r', r)\n    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {\n      const x = Math.min(startPoint.x, pos.x)\n      const y = Math.min(startPoint.y, pos.y)\n      const width = Math.abs(pos.x - startPoint.x)\n      const height = Math.abs(pos.y - startPoint.y)\n\n      tempRect.setAttribute('x', x)\n      tempRect.setAttribute('y', y)\n      tempRect.setAttribute('width', width)\n      tempRect.setAttribute('height', height)\n\n      const cx = x + width / 2\n      const cy = y + height / 2\n      const rx = width / 2\n      const ry = height / 2\n\n      tempEllipse.setAttribute('cx', cx)\n      tempEllipse.setAttribute('cy', cy)\n      tempEllipse.setAttribute('rx', rx)\n      tempEllipse.setAttribute('ry', ry)\n    }\n  })\n\n  const finishDrawing = (e) => {\n    if (!isDrawing || !startPoint) return\n\n    isDrawing = false\n    const pos = getMousePosition(e)\n\n    if (toolkit.operation === 'line') {\n      if (tempLine) {\n        let x1 = parseFloat(tempLine.getAttribute('x1'))\n        let y1 = parseFloat(tempLine.getAttribute('y1'))\n        let x2 = pos.x\n        let y2 = pos.y\n\n        let dx = x2 - x1\n        let dy = y2 - y1\n        let length = Math.hypot(dx, dy)\n\n        if (length === 0) {\n          svg.removeChild(tempLine)\n          tempLine = null\n        } else {\n          if (length < toolkit.lineWidth) {\n            const scale = toolkit.lineWidth / length\n            dx *= scale\n            dy *= scale\n            x2 = x1 + dx\n            y2 = y1 + dy\n          }\n          tempLine.setAttribute('x2', x2)\n          tempLine.setAttribute('y2', y2)\n        }\n      }\n\n      tempLine = null\n    } else if (toolkit.operation === 'rect') {\n      if (tempRect && !tempCircle && !tempEllipse) {\n        let x = Math.min(startPoint.x, pos.x)\n        let y = Math.min(startPoint.y, pos.y)\n        let width = Math.abs(pos.x - startPoint.x)\n        let height = Math.abs(pos.y - startPoint.y)\n\n        if (width < toolkit.lineWidth) {\n          width = toolkit.lineWidth\n          if (pos.x < startPoint.x) {\n            x = startPoint.x - width\n          } else {\n            x = startPoint.x\n          }\n        }\n\n        if (height < toolkit.lineWidth) {\n          height = toolkit.lineWidth\n          if (pos.y < startPoint.y) {\n            y = startPoint.y - height\n          } else {\n            y = startPoint.y\n          }\n        }\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n        }\n      }\n\n      tempRect = null\n    } else if (toolkit.operation === 'circle') {\n      if (tempRect && tempCircle) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const r = width / 2\n\n        tempCircle.setAttribute('cx', cx)\n        tempCircle.setAttribute('cy', cy)\n        tempCircle.setAttribute('r', r)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempCircle)\n        }\n      }\n\n      tempRect = null\n      tempCircle = null\n    } else if (toolkit.operation === 'ellipse') {\n      if (tempRect && tempEllipse) {\n        const x = Math.min(startPoint.x, pos.x)\n        const y = Math.min(startPoint.y, pos.y)\n        const width = Math.abs(pos.x - startPoint.x)\n        const height = Math.abs(pos.y - startPoint.y)\n\n        tempRect.setAttribute('x', x)\n        tempRect.setAttribute('y', y)\n        tempRect.setAttribute('width', width)\n        tempRect.setAttribute('height', height)\n\n        const cx = x + width / 2\n        const cy = y + height / 2\n        const rx = width / 2\n        const ry = height / 2\n\n        tempEllipse.setAttribute('cx', cx)\n        tempEllipse.setAttribute('cy', cy)\n        tempEllipse.setAttribute('rx', rx)\n        tempEllipse.setAttribute('ry', ry)\n\n        if (width === 0 && height === 0) {\n          svg.removeChild(tempRect)\n          svg.removeChild(tempEllipse)\n        }\n      }\n\n      tempRect = null\n      tempEllipse = null\n    }\n\n    startPoint = null\n  }\n\n  svg.addEventListener('mouseup', finishDrawing)\n  svg.addEventListener('mouseleave', finishDrawing)\n\n  svg.addEventListener('click', (e) => {\n    if (toolkit.operation === 'delete') {\n      const target = e.target\n      if (target && target !== svg) {\n        svg.removeChild(target)\n      }\n    } else if (toolkit.operation === 'fill') {\n      const target = e.target\n      if (target && target !== svg && target instanceof SVGElement) {\n        const tagName = target.tagName.toLowerCase()\n        if (tagName === 'rect' || tagName === 'circle' || tagName === 'ellipse' || tagName === 'polygon' || tagName === 'path') {\n          target.setAttribute('fill', toolkit.color)\n        }\n      }\n    } else if (toolkit.operation === 'copy') {\n      const target = e.target\n      if (target && target !== svg && target instanceof SVGElement) {\n        const tagName = target.tagName.toLowerCase()\n        if (tagName === 'line') {\n          const newLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')\n          const x1 = parseFloat(target.getAttribute('x1')) + 20\n          const y1 = parseFloat(target.getAttribute('y1')) + 20\n          const x2 = parseFloat(target.getAttribute('x2')) + 20\n          const y2 = parseFloat(target.getAttribute('y2')) + 20\n          newLine.setAttribute('x1', x1)\n          newLine.setAttribute('y1', y1)\n          newLine.setAttribute('x2', x2)\n          newLine.setAttribute('y2', y2)\n          newLine.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)\n          newLine.setAttribute('stroke-width', target.getAttribute('stroke-width') || toolkit.lineWidth)\n          if (target.getAttribute('stroke-linecap')) {\n            newLine.setAttribute('stroke-linecap', target.getAttribute('stroke-linecap'))\n          }\n          svg.appendChild(newLine)\n        } else if (tagName === 'rect') {\n          const newRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')\n          const x = parseFloat(target.getAttribute('x')) + 20\n          const y = parseFloat(target.getAttribute('y')) + 20\n          const width = target.getAttribute('width')\n          const height = target.getAttribute('height')\n          newRect.setAttribute('x', x)\n          newRect.setAttribute('y', y)\n          newRect.setAttribute('width', width)\n          newRect.setAttribute('height', height)\n          if (target.getAttribute('stroke')) {\n            newRect.setAttribute('stroke', target.getAttribute('stroke'))\n          }\n          if (target.getAttribute('stroke-width')) {\n            newRect.setAttribute('stroke-width', target.getAttribute('stroke-width'))\n          }\n          if (target.getAttribute('fill')) {\n            newRect.setAttribute('fill', target.getAttribute('fill'))\n          } else {\n            newRect.setAttribute('fill', 'white')\n          }\n          svg.appendChild(newRect)\n        } else if (tagName === 'circle') {\n          const newCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')\n          const cx = parseFloat(target.getAttribute('cx')) + 20\n          const cy = parseFloat(target.getAttribute('cy')) + 20\n          const r = target.getAttribute('r')\n          newCircle.setAttribute('cx', cx)\n          newCircle.setAttribute('cy', cy)\n          newCircle.setAttribute('r', r)\n          if (target.getAttribute('stroke')) {\n            newCircle.setAttribute('stroke', target.getAttribute('stroke'))\n          }\n          if (target.getAttribute('stroke-width')) {\n            newCircle.setAttribute('stroke-width', target.getAttribute('stroke-width'))\n          }\n          if (target.getAttribute('fill')) {\n            newCircle.setAttribute('fill', target.getAttribute('fill'))\n          } else {\n            newCircle.setAttribute('fill', 'white')\n          }\n          svg.appendChild(newCircle)\n        } else if (tagName === 'ellipse') {\n          const newEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')\n          const cx = parseFloat(target.getAttribute('cx')) + 20\n          const cy = parseFloat(target.getAttribute('cy')) + 20\n          const rx = target.getAttribute('rx')\n          const ry = target.getAttribute('ry')\n          newEllipse.setAttribute('cx', cx)\n          newEllipse.setAttribute('cy', cy)\n          newEllipse.setAttribute('rx', rx)\n          newEllipse.setAttribute('ry', ry)\n          if (target.getAttribute('stroke')) {\n            newEllipse.setAttribute('stroke', target.getAttribute('stroke'))\n          }\n          if (target.getAttribute('stroke-width')) {\n            newEllipse.setAttribute('stroke-width', target.getAttribute('stroke-width'))\n          }\n          if (target.getAttribute('fill')) {\n            newEllipse.setAttribute('fill', target.getAttribute('fill'))\n          } else {\n            newEllipse.setAttribute('fill', 'white')\n          }\n          svg.appendChild(newEllipse)\n        } else if (tagName === 'polygon') {\n          const newPolygon = document.createElementNS('http://www.w3.org/2000/svg', 'polygon')\n          const points = target.getAttribute('points')\n          if (points) {\n            const newPoints = points\n              .trim()\n              .split(/\\s+/)\n              .map((pair) => {\n                const [px, py] = pair.split(',').map(parseFloat)\n                return `${px + 20},${py + 20}`\n              })\n              .join(' ')\n            newPolygon.setAttribute('points', newPoints)\n          }\n          if (target.getAttribute('stroke')) {\n            newPolygon.setAttribute('stroke', target.getAttribute('stroke'))\n          }\n          if (target.getAttribute('stroke-width')) {\n            newPolygon.setAttribute('stroke-width', target.getAttribute('stroke-width'))\n          }\n          if (target.getAttribute('fill')) {\n            newPolygon.setAttribute('fill', target.getAttribute('fill'))\n          } else {\n            newPolygon.setAttribute('fill', 'white')\n          }\n          svg.appendChild(newPolygon)\n        } else if (tagName === 'path') {\n          const newPath = document.createElementNS('http://www.w3.org/2000/svg', 'path')\n          const d = target.getAttribute('d')\n          if (d) {\n            const tokenRegex = /([a-zA-Z])|(-?\\d*\\.?\\d+(?:e[-+]?\\d+)?)/g\n            const tokens = d.match(tokenRegex) || []\n            let result = ''\n            let i = 0\n            while (i < tokens.length) {\n              const token = tokens[i]\n              if (/[a-zA-Z]/.test(token)) {\n                result += token\n                i += 1\n              } else {\n                const x = parseFloat(token) + 20\n                const yToken = tokens[i + 1]\n                if (yToken === undefined || /[a-zA-Z]/.test(yToken)) {\n                  result += x\n                  i += 1\n                } else {\n                  const y = parseFloat(yToken) + 20\n                  result += `${x} ${y}`\n                  i += 2\n                }\n              }\n              if (i < tokens.length) {\n                result += ' '\n              }\n            }\n            newPath.setAttribute('d', result.trim())\n          }\n          if (target.getAttribute('stroke')) {\n            newPath.setAttribute('stroke', target.getAttribute('stroke'))\n          }\n          if (target.getAttribute('stroke-width')) {\n            newPath.setAttribute('stroke-width', target.getAttribute('stroke-width'))\n          }\n          if (target.getAttribute('fill')) {\n            newPath.setAttribute('fill', target.getAttribute('fill'))\n          } else {\n            newPath.setAttribute('fill', 'white')\n          }\n          svg.appendChild(newPath)\n        }\n      }\n    }\n  })\n})\n``````index.scss\n@use './common/config';\n@use './common/Toolkit';\n@use './common/Canvas';\n```When the length of the line is less than line width, keep it to be the line width. When the width or height of the rect is less than line width, keep it to be line width. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Canvas.scss,common/Toolkit.js,common/Toolkit.scss,common/config.scss,common/util.js,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 42 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:22:1 › create minimal line ───────────────────────────────────\n    Error: expect(locator).toBeAttached() failed\n    Locator: locator('.canvas').locator('line')\n    Expected: attached\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeAttached\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('line')\n      29 |   await page.mouse.up()\n      30 |\n    > 31 |   await expect(shape).toBeAttached()\n         |                       ^\n      32 |   // await expect(line).toBeVisible() // playwright, height = 0, hidden\n      33 |   await expect(shape).toHaveAttribute('x1', '50')\n      34 |   await expect(shape).toHaveAttribute('y1', '50')\n        at ./task-8.spec.js:31:23\n    Error Context: test-results/task-8-create-minimal-line-chromium/error-context.md\n  2) [chromium] › test/task-8.spec.js:132:1 › create minimal rect 4 ────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"49\"\n    Received: \"41\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"41\" y=\"41\" width=\"9\" height=\"9\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></rect>\n          - unexpected value \"41\"\n      141 |\n      142 |   await expect(shape).toBeAttached()\n    > 143 |   await expect(shape).toHaveAttribute('x', '49')\n          |                       ^\n      144 |   await expect(shape).toHaveAttribute('y', '49')\n      145 |   await expect(shape).toHaveAttribute('width', '9')\n      146 |   await expect(shape).toHaveAttribute('height', '9')\n        at ./task-8.spec.js:143:23\n    Error Context: test-results/task-8-create-minimal-rect-4-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-8.spec.js:22:1 › create minimal line ────────────────────────────────────\n    [chromium] › test/task-8.spec.js:132:1 › create minimal rect 4 ─────────────────────────────────\n  40 passed (7.8s)"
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
/absolute/path/to/common/Canvas.scss
.canvas {
  flex: 1;
  background-color: #eee;

  // & > * {
  //   transform-origin: center;
  // }
}
```
```javascript
/absolute/path/to/common/Toolkit.js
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
/absolute/path/to/common/Toolkit.scss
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
/absolute/path/to/common/config.scss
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
/absolute/path/to/common/util.js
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
/absolute/path/to/index.html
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
/absolute/path/to/index.js
import { Toolkit } from './common/Toolkit'

document.addEventListener('DOMContentLoaded', () => {
  const toolkit = new Toolkit('.toolkit')

  const svg = document.querySelector('.canvas')

  let isDrawing = false
  let tempLine = null
  let startPoint = null
  let tempRect = null
  let tempCircle = null
  let tempEllipse = null

  const getMousePosition = (evt) => {
    const rect = svg.getBoundingClientRect()
    return {
      x: evt.clientX - rect.left,
      y: evt.clientY - rect.top,
    }
  }

  svg.addEventListener('mousedown', (e) => {
    if (toolkit.operation === 'line') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
      tempLine.setAttribute('x1', startPoint.x)
      tempLine.setAttribute('y1', startPoint.y)
      tempLine.setAttribute('x2', startPoint.x)
      tempLine.setAttribute('y2', startPoint.y)
      tempLine.setAttribute('stroke', toolkit.color)
      tempLine.setAttribute('stroke-width', toolkit.lineWidth)
      tempLine.setAttribute('stroke-linecap', 'round')

      svg.appendChild(tempLine)
    } else if (toolkit.operation === 'rect') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', toolkit.color)
      tempRect.setAttribute('stroke-width', toolkit.lineWidth)
      tempRect.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
    } else if (toolkit.operation === 'circle') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
      tempCircle.setAttribute('cx', startPoint.x)
      tempCircle.setAttribute('cy', startPoint.y)
      tempCircle.setAttribute('r', 0)
      tempCircle.setAttribute('stroke', toolkit.color)
      tempCircle.setAttribute('stroke-width', toolkit.lineWidth)
      tempCircle.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
      svg.appendChild(tempCircle)
    } else if (toolkit.operation === 'ellipse') {
      isDrawing = true
      startPoint = getMousePosition(e)

      tempRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
      tempRect.setAttribute('x', startPoint.x)
      tempRect.setAttribute('y', startPoint.y)
      tempRect.setAttribute('width', 0)
      tempRect.setAttribute('height', 0)
      tempRect.setAttribute('stroke', 'none')
      tempRect.setAttribute('fill', 'none')

      tempEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
      tempEllipse.setAttribute('cx', startPoint.x)
      tempEllipse.setAttribute('cy', startPoint.y)
      tempEllipse.setAttribute('rx', 0)
      tempEllipse.setAttribute('ry', 0)
      tempEllipse.setAttribute('stroke', toolkit.color)
      tempEllipse.setAttribute('stroke-width', toolkit.lineWidth)
      tempEllipse.setAttribute('fill', 'white')

      svg.appendChild(tempRect)
      svg.appendChild(tempEllipse)
    }
  })

  svg.addEventListener('mousemove', (e) => {
    if (!isDrawing || !startPoint) return

    const pos = getMousePosition(e)

    if (toolkit.operation === 'line' && tempLine) {
      let x1 = parseFloat(tempLine.getAttribute('x1'))
      let y1 = parseFloat(tempLine.getAttribute('y1'))
      let x2 = pos.x
      let y2 = pos.y

      let dx = x2 - x1
      let dy = y2 - y1
      let length = Math.hypot(dx, dy)

      if (length < toolkit.lineWidth) {
        const scale = toolkit.lineWidth / (length || 1)
        dx *= scale
        dy *= scale
        x2 = x1 + dx
        y2 = y1 + dy
      }

      tempLine.setAttribute('x2', x2)
      tempLine.setAttribute('y2', y2)
    } else if (toolkit.operation === 'rect' && tempRect && !tempCircle && !tempEllipse) {
      let x = Math.min(startPoint.x, pos.x)
      let y = Math.min(startPoint.y, pos.y)
      let width = Math.abs(pos.x - startPoint.x)
      let height = Math.abs(pos.y - startPoint.y)

      if (width < toolkit.lineWidth) {
        width = toolkit.lineWidth
        if (pos.x < startPoint.x) {
          x = startPoint.x - width
        } else {
          x = startPoint.x
        }
      }

      if (height < toolkit.lineWidth) {
        height = toolkit.lineWidth
        if (pos.y < startPoint.y) {
          y = startPoint.y - height
        } else {
          y = startPoint.y
        }
      }

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)
    } else if (toolkit.operation === 'circle' && tempRect && tempCircle) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const r = width / 2

      tempCircle.setAttribute('cx', cx)
      tempCircle.setAttribute('cy', cy)
      tempCircle.setAttribute('r', r)
    } else if (toolkit.operation === 'ellipse' && tempRect && tempEllipse) {
      const x = Math.min(startPoint.x, pos.x)
      const y = Math.min(startPoint.y, pos.y)
      const width = Math.abs(pos.x - startPoint.x)
      const height = Math.abs(pos.y - startPoint.y)

      tempRect.setAttribute('x', x)
      tempRect.setAttribute('y', y)
      tempRect.setAttribute('width', width)
      tempRect.setAttribute('height', height)

      const cx = x + width / 2
      const cy = y + height / 2
      const rx = width / 2
      const ry = height / 2

      tempEllipse.setAttribute('cx', cx)
      tempEllipse.setAttribute('cy', cy)
      tempEllipse.setAttribute('rx', rx)
      tempEllipse.setAttribute('ry', ry)
    }
  })

  const finishDrawing = (e) => {
    if (!isDrawing || !startPoint) return

    isDrawing = false
    const pos = getMousePosition(e)

    if (toolkit.operation === 'line') {
      if (tempLine) {
        let x1 = parseFloat(tempLine.getAttribute('x1'))
        let y1 = parseFloat(tempLine.getAttribute('y1'))
        let x2 = pos.x
        let y2 = pos.y

        let dx = x2 - x1
        let dy = y2 - y1
        let length = Math.hypot(dx, dy)

        if (length === 0) {
          x2 = x1 + toolkit.lineWidth
          y2 = y1
        } else if (length < toolkit.lineWidth) {
          const scale = toolkit.lineWidth / length
          dx *= scale
          dy *= scale
          x2 = x1 + dx
          y2 = y1 + dy
        }

        tempLine.setAttribute('x2', x2)
        tempLine.setAttribute('y2', y2)
      }

      tempLine = null
    } else if (toolkit.operation === 'rect') {
      if (tempRect && !tempCircle && !tempEllipse) {
        let x = Math.min(startPoint.x, pos.x)
        let y = Math.min(startPoint.y, pos.y)
        let width = Math.abs(pos.x - startPoint.x)
        let height = Math.abs(pos.y - startPoint.y)

        if (width < toolkit.lineWidth) {
          width = toolkit.lineWidth
          if (pos.x < startPoint.x) {
            x = startPoint.x - width
          } else {
            x = startPoint.x
          }
        }

        if (height < toolkit.lineWidth) {
          height = toolkit.lineWidth
          if (pos.y < startPoint.y) {
            y = startPoint.y - height
          } else {
            y = startPoint.y
          }
        }

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
        }
      }

      tempRect = null
    } else if (toolkit.operation === 'circle') {
      if (tempRect && tempCircle) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const r = width / 2

        tempCircle.setAttribute('cx', cx)
        tempCircle.setAttribute('cy', cy)
        tempCircle.setAttribute('r', r)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempCircle)
        }
      }

      tempRect = null
      tempCircle = null
    } else if (toolkit.operation === 'ellipse') {
      if (tempRect && tempEllipse) {
        const x = Math.min(startPoint.x, pos.x)
        const y = Math.min(startPoint.y, pos.y)
        const width = Math.abs(pos.x - startPoint.x)
        const height = Math.abs(pos.y - startPoint.y)

        tempRect.setAttribute('x', x)
        tempRect.setAttribute('y', y)
        tempRect.setAttribute('width', width)
        tempRect.setAttribute('height', height)

        const cx = x + width / 2
        const cy = y + height / 2
        const rx = width / 2
        const ry = height / 2

        tempEllipse.setAttribute('cx', cx)
        tempEllipse.setAttribute('cy', cy)
        tempEllipse.setAttribute('rx', rx)
        tempEllipse.setAttribute('ry', ry)

        if (width === 0 && height === 0) {
          svg.removeChild(tempRect)
          svg.removeChild(tempEllipse)
        }
      }

      tempRect = null
      tempEllipse = null
    }

    startPoint = null
  }

  svg.addEventListener('mouseup', finishDrawing)
  svg.addEventListener('mouseleave', finishDrawing)

  svg.addEventListener('click', (e) => {
    if (toolkit.operation === 'delete') {
      const target = e.target
      if (target && target !== svg) {
        svg.removeChild(target)
      }
    } else if (toolkit.operation === 'fill') {
      const target = e.target
      if (target && target !== svg && target instanceof SVGElement) {
        const tagName = target.tagName.toLowerCase()
        if (tagName === 'rect' || tagName === 'circle' || tagName === 'ellipse' || tagName === 'polygon' || tagName === 'path') {
          target.setAttribute('fill', toolkit.color)
        }
      }
    } else if (toolkit.operation === 'copy') {
      const target = e.target
      if (target && target !== svg && target instanceof SVGElement) {
        const tagName = target.tagName.toLowerCase()
        if (tagName === 'line') {
          const newLine = document.createElementNS('http://www.w3.org/2000/svg', 'line')
          const x1 = parseFloat(target.getAttribute('x1')) + 20
          const y1 = parseFloat(target.getAttribute('y1')) + 20
          const x2 = parseFloat(target.getAttribute('x2')) + 20
          const y2 = parseFloat(target.getAttribute('y2')) + 20
          newLine.setAttribute('x1', x1)
          newLine.setAttribute('y1', y1)
          newLine.setAttribute('x2', x2)
          newLine.setAttribute('y2', y2)
          newLine.setAttribute('stroke', target.getAttribute('stroke') || toolkit.color)
          newLine.setAttribute('stroke-width', target.getAttribute('stroke-width') || toolkit.lineWidth)
          if (target.getAttribute('stroke-linecap')) {
            newLine.setAttribute('stroke-linecap', target.getAttribute('stroke-linecap'))
          }
          svg.appendChild(newLine)
        } else if (tagName === 'rect') {
          const newRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect')
          const x = parseFloat(target.getAttribute('x')) + 20
          const y = parseFloat(target.getAttribute('y')) + 20
          const width = target.getAttribute('width')
          const height = target.getAttribute('height')
          newRect.setAttribute('x', x)
          newRect.setAttribute('y', y)
          newRect.setAttribute('width', width)
          newRect.setAttribute('height', height)
          if (target.getAttribute('stroke')) {
            newRect.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newRect.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newRect.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newRect.setAttribute('fill', 'white')
          }
          svg.appendChild(newRect)
        } else if (tagName === 'circle') {
          const newCircle = document.createElementNS('http://www.w3.org/2000/svg', 'circle')
          const cx = parseFloat(target.getAttribute('cx')) + 20
          const cy = parseFloat(target.getAttribute('cy')) + 20
          const r = target.getAttribute('r')
          newCircle.setAttribute('cx', cx)
          newCircle.setAttribute('cy', cy)
          newCircle.setAttribute('r', r)
          if (target.getAttribute('stroke')) {
            newCircle.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newCircle.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newCircle.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newCircle.setAttribute('fill', 'white')
          }
          svg.appendChild(newCircle)
        } else if (tagName === 'ellipse') {
          const newEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse')
          const cx = parseFloat(target.getAttribute('cx')) + 20
          const cy = parseFloat(target.getAttribute('cy')) + 20
          const rx = target.getAttribute('rx')
          const ry = target.getAttribute('ry')
          newEllipse.setAttribute('cx', cx)
          newEllipse.setAttribute('cy', cy)
          newEllipse.setAttribute('rx', rx)
          newEllipse.setAttribute('ry', ry)
          if (target.getAttribute('stroke')) {
            newEllipse.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newEllipse.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newEllipse.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newEllipse.setAttribute('fill', 'white')
          }
          svg.appendChild(newEllipse)
        } else if (tagName === 'polygon') {
          const newPolygon = document.createElementNS('http://www.w3.org/2000/svg', 'polygon')
          const points = target.getAttribute('points')
          if (points) {
            const newPoints = points
              .trim()
              .split(/\s+/)
              .map((pair) => {
                const [px, py] = pair.split(',').map(parseFloat)
                return `${px + 20},${py + 20}`
              })
              .join(' ')
            newPolygon.setAttribute('points', newPoints)
          }
          if (target.getAttribute('stroke')) {
            newPolygon.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newPolygon.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newPolygon.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newPolygon.setAttribute('fill', 'white')
          }
          svg.appendChild(newPolygon)
        } else if (tagName === 'path') {
          const newPath = document.createElementNS('http://www.w3.org/2000/svg', 'path')
          const d = target.getAttribute('d')
          if (d) {
            const tokenRegex = /([a-zA-Z])|(-?\d*\.?\d+(?:e[-+]?\d+)?)/g
            const tokens = d.match(tokenRegex) || []
            let result = ''
            let i = 0
            while (i < tokens.length) {
              const token = tokens[i]
              if (/[a-zA-Z]/.test(token)) {
                result += token
                i += 1
              } else {
                const x = parseFloat(token) + 20
                const yToken = tokens[i + 1]
                if (yToken === undefined || /[a-zA-Z]/.test(yToken)) {
                  result += x
                  i += 1
                } else {
                  const y = parseFloat(yToken) + 20
                  result += `${x} ${y}`
                  i += 2
                }
              }
              if (i < tokens.length) {
                result += ' '
              }
            }
            newPath.setAttribute('d', result.trim())
          }
          if (target.getAttribute('stroke')) {
            newPath.setAttribute('stroke', target.getAttribute('stroke'))
          }
          if (target.getAttribute('stroke-width')) {
            newPath.setAttribute('stroke-width', target.getAttribute('stroke-width'))
          }
          if (target.getAttribute('fill')) {
            newPath.setAttribute('fill', target.getAttribute('fill'))
          } else {
            newPath.setAttribute('fill', 'white')
          }
          svg.appendChild(newPath)
        }
      }
    }
  })
})
```
```scss
/absolute/path/to/index.scss
@use './common/config';
@use './common/Toolkit';
@use './common/Canvas';
```
