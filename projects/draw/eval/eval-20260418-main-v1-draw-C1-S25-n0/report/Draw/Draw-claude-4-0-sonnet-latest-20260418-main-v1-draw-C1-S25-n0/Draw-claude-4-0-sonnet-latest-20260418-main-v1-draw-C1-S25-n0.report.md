
	  
# Evaluation Report for Draw
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/18 23:16:54
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 40% |
|pass@2 | 70% |
|error@1 | 25% |
|inputTokens|155565|
|outputTokens|90075|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 1236 | 214 |
|task-1|✅ |- | 1492 | 506 |
|task-2|✅ |- | 1740 | 3744 |
|task-3|✅ |- | 4931 | 1127 |
|task-4|✅ |- | 5546 | 996 |
|task-5|✅ |- | 5951 | 1429 |
|task-6|✅ |- | 6316 | 1515 |
|task-7|✅ |- | 6409 | 1608 |
|task-8|✅ |- | 6515 | 2091 |
|task-9|❌ |✅ | 14580 | 8897 |
|task-10|❌ |✅ | 16144 | 9955 |
|task-11|❌ |✅ | 18371 | 11953 |
|task-12|✅ |- | 9442 | 5428 |
|task-13|✅ |- | 10307 | 6378 |
|task-14|❌ |✅ | 23368 | 16721 |
|task-15|❌ |❌ | 24453 | 17727 |

  
## Evaluation Details

### init
				
#### 1st Attempt ✅
        
*Description:*
Generate a page with HTML/SCSS/JS (ES module) files. 'index.js' and 'index.scss' are used by 'index.html' containing an element (class 'root'). Element '.root' fill the whole viewport of the page. 'index.js' is empty file.
Add filename after code block.
The filename should appear on the line following the language specifier in your code block.
The existing files: index.html,index.js,index.scss
        

*Screenshot:*
![screenshot-init-0](./init-1.png)

        
    
*Request (1236 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Generate a page with HTML/SCSS/JS (ES module) files. 'index.js' and 'index.scss' are used by 'index.html' containing an element (class 'root'). Element '.root' fill the whole viewport of the page. 'index.js' is empty file.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.html,index.js,index.scss"
}
```
        
        
*Response (214 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="index.scss">
</head>
<body>
    <div class="root"></div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```scss
index.scss
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

.root {
    width: 100vw;
    height: 100vh;
}
```
  
  

```js
index.js
// Empty file
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
Add toolkit container (class 'toolkit') and svg element (class 'canvas')  in '.root'. toolkit and canvas together fill the whole space of the browser element. Add shape container (class 'shape'), prop container (class 'prop') and operation container (class 'operation') horizontally in the toolkit. shape container (3 labels width) is at the toolkit's left side. operation container (6 labels width) is at the toolkit's right side. prop container occupies the toolkit's remaining space. Add a line width input (class 'line-width', value from 1 to 21, default is 9) in the prop container. Add a color selector input (class 'color', default is #000000) in the prop container.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (1492 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "// Empty file",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n}"
  },
  "type": "normal",
  "task": "Add toolkit container (class 'toolkit') and svg element (class 'canvas')  in '.root'. toolkit and canvas together fill the whole space of the browser element. Add shape container (class 'shape'), prop container (class 'prop') and operation container (class 'operation') horizontally in the toolkit. shape container (3 labels width) is at the toolkit's left side. operation container (6 labels width) is at the toolkit's right side. prop container occupies the toolkit's remaining space. Add a line width input (class 'line-width', value from 1 to 21, default is 9) in the prop container. Add a color selector input (class 'color', default is #000000) in the prop container."
}
```
        
        
*Response (506 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="index.scss">
</head>
<body>
    <div class="root">
        <div class="toolkit">
            <div class="shape"></div>
            <div class="prop">
                <input type="range" class="line-width" min="1" max="21" value="9">
                <input type="color" class="color" value="#000000">
            </div>
            <div class="operation"></div>
        </div>
        <svg class="canvas"></svg>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```scss
index.scss
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

.root {
    width: 100vw;
    height: 100vh;
    display: flex;
    flex-direction: column;
}

.toolkit {
    display: flex;
    width: 100%;
}

.canvas {
    flex: 1;
    width: 100%;
}

.shape {
    width: calc(3 * 1rem);
    min-width: calc(3 * 1rem);
}

.prop {
    flex: 1;
    display: flex;
    align-items: center;
    gap: 1rem;
    padding: 0 1rem;
}

.operation {
    width: calc(6 * 1rem);
    min-width: calc(6 * 1rem);
}

.line-width {
    flex: 1;
}

.color {
    width: 3rem;
    height: 2rem;
}
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
Add radios wrapped by label in shape container with values: line, rect, ellipse. Add radios wrapped by label in operation container with values: move, rotate, zoom, copy, delete, fill. Each radio in both shape and operation container has the same name 'operation'. Each label's class is the the value of its inner radio. Generate an SVG image using the label's class and use it as the label's background image. Set each radio width/height to 0 but not hide them.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (1740 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\"></div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\"></div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "// Empty file",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "Add radios wrapped by label in shape container with values: line, rect, ellipse. Add radios wrapped by label in operation container with values: move, rotate, zoom, copy, delete, fill. Each radio in both shape and operation container has the same name 'operation'. Each label's class is the the value of its inner radio. Generate an SVG image using the label's class and use it as the label's background image. Set each radio width/height to 0 but not hide them."
}
```
        
        
*Response (3744 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="index.scss">
</head>
<body>
    <div class="root">
        <div class="toolkit">
            <div class="shape">
                <label class="line">
                    <input type="radio" name="operation" value="line">
                </label>
                <label class="rect">
                    <input type="radio" name="operation" value="rect">
                </label>
                <label class="ellipse">
                    <input type="radio" name="operation" value="ellipse">
                </label>
            </div>
            <div class="prop">
                <input type="range" class="line-width" min="1" max="21" value="9">
                <input type="color" class="color" value="#000000">
            </div>
            <div class="operation">
                <label class="move">
                    <input type="radio" name="operation" value="move">
                </label>
                <label class="rotate">
                    <input type="radio" name="operation" value="rotate">
                </label>
                <label class="zoom">
                    <input type="radio" name="operation" value="zoom">
                </label>
                <label class="copy">
                    <input type="radio" name="operation" value="copy">
                </label>
                <label class="delete">
                    <input type="radio" name="operation" value="delete">
                </label>
                <label class="fill">
                    <input type="radio" name="operation" value="fill">
                </label>
            </div>
        </div>
        <svg class="canvas"></svg>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```scss
index.scss
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

.root {
    width: 100vw;
    height: 100vh;
    display: flex;
    flex-direction: column;
}

.toolkit {
    display: flex;
    width: 100%;
}

.canvas {
    flex: 1;
    width: 100%;
}

.shape {
    width: calc(3 * 1rem);
    min-width: calc(3 * 1rem);
    display: flex;
    flex-direction: column;
}

.shape label {
    flex: 1;
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.shape input[type="radio"] {
    width: 0;
    height: 0;
}

.shape .line {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');
}

.shape .rect {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.shape .ellipse {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');
}

.prop {
    flex: 1;
    display: flex;
    align-items: center;
    gap: 1rem;
    padding: 0 1rem;
}

.operation {
    width: calc(6 * 1rem);
    min-width: calc(6 * 1rem);
    display: grid;
    grid-template-columns: 1fr 1fr;
    grid-template-rows: 1fr 1fr 1fr;
}

.operation label {
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.operation input[type="radio"] {
    width: 0;
    height: 0;
}

.operation .move {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');
}

.operation .rotate {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');
}

.operation .zoom {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .copy {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.operation .delete {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .fill {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');
}

.line-width {
    flex: 1;
}

.color {
    width: 3rem;
    height: 2rem;
}
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
When click label line, use mouse in canvas to draw a svg line (line width is '.line-width' value, line color is '.color' value). The line's start point is the point when mouse pressing down and end point is the point when mouse pressing up.
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (4931 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "// Empty file",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "When click label line, use mouse in canvas to draw a svg line (line width is '.line-width' value, line color is '.color' value). The line's start point is the point when mouse pressing down and end point is the point when mouse pressing up."
}
```
        
        
*Response (1127 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="index.scss">
</head>
<body>
    <div class="root">
        <div class="toolkit">
            <div class="shape">
                <label class="line">
                    <input type="radio" name="operation" value="line">
                </label>
                <label class="rect">
                    <input type="radio" name="operation" value="rect">
                </label>
                <label class="ellipse">
                    <input type="radio" name="operation" value="ellipse">
                </label>
            </div>
            <div class="prop">
                <input type="range" class="line-width" min="1" max="21" value="9">
                <input type="color" class="color" value="#000000">
            </div>
            <div class="operation">
                <label class="move">
                    <input type="radio" name="operation" value="move">
                </label>
                <label class="rotate">
                    <input type="radio" name="operation" value="rotate">
                </label>
                <label class="zoom">
                    <input type="radio" name="operation" value="zoom">
                </label>
                <label class="copy">
                    <input type="radio" name="operation" value="copy">
                </label>
                <label class="delete">
                    <input type="radio" name="operation" value="delete">
                </label>
                <label class="fill">
                    <input type="radio" name="operation" value="fill">
                </label>
            </div>
        </div>
        <svg class="canvas"></svg>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    if (currentOperation === 'line') {
        isDrawing = true;
        const rect = canvas.getBoundingClientRect();
        startPoint = {
            x: e.clientX - rect.left,
            y: e.clientY - rect.top
        };
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    }
});

canvas.addEventListener('mousemove', (e) => {
    if (currentOperation === 'line' && isDrawing && currentLine) {
        const rect = canvas.getBoundingClientRect();
        const endPoint = {
            x: e.clientX - rect.left,
            y: e.clientY - rect.top
        };
        
        currentLine.setAttribute('x2', endPoint.x);
        currentLine.setAttribute('y2', endPoint.y);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (currentOperation === 'line' && isDrawing) {
        isDrawing = false;
        currentLine = null;
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (currentOperation === 'line' && isDrawing) {
        isDrawing = false;
        currentLine = null;
    }
});
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (5546 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        const rect = canvas.getBoundingClientRect();\n        startPoint = {\n            x: e.clientX - rect.left,\n            y: e.clientY - rect.top\n        };\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const rect = canvas.getBoundingClientRect();\n        const endPoint = {\n            x: e.clientX - rect.left,\n            y: e.clientY - rect.top\n        };\n        \n        currentLine.setAttribute('x2', endPoint.x);\n        currentLine.setAttribute('y2', endPoint.y);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (currentOperation === 'line' && isDrawing) {\n        isDrawing = false;\n        currentLine = null;\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (currentOperation === 'line' && isDrawing) {\n        isDrawing = false;\n        currentLine = null;\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "When click label rect, use mouse in canvas to draw a svg rect (fill color is white, line width is '.line-width' value, line color is '.color' value). The rect's left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up."
}
```
        
        
*Response (996 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        currentRect.setAttribute('width', 0);
        currentRect.setAttribute('height', 0);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        currentLine.setAttribute('x2', currentPoint.x);
        currentLine.setAttribute('y2', currentPoint.y);
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', width);
        currentRect.setAttribute('height', height);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        }
    }
});
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (5951 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        currentRect.setAttribute('width', 0);\n        currentRect.setAttribute('height', 0);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        currentLine.setAttribute('x2', currentPoint.x);\n        currentLine.setAttribute('y2', currentPoint.y);\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', width);\n        currentRect.setAttribute('height', height);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "When click label ellipse, use mouse in canvas to draw a svg ellipse (fill color is white, line width is '.line-width' value, line color is '.color' value). There is a rect whose left-top is the point when mouse pressing down and right-bottom is the point when mouse pressing up. The ellipse's center is the rect center, x radius is the half rect width, y radius is the half rect height."
}
```
        
        
*Response (1429 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        currentRect.setAttribute('width', 0);
        currentRect.setAttribute('height', 0);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        currentEllipse.setAttribute('rx', 0);
        currentEllipse.setAttribute('ry', 0);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        currentLine.setAttribute('x2', currentPoint.x);
        currentLine.setAttribute('y2', currentPoint.y);
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', width);
        currentRect.setAttribute('height', height);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const centerX = (startPoint.x + currentPoint.x) / 2;
        const centerY = (startPoint.y + currentPoint.y) / 2;
        const rx = width / 2;
        const ry = height / 2;
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ✅
        
*Description:*
After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it.
        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request (6316 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        currentRect.setAttribute('width', 0);\n        currentRect.setAttribute('height', 0);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        currentEllipse.setAttribute('rx', 0);\n        currentEllipse.setAttribute('ry', 0);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        currentLine.setAttribute('x2', currentPoint.x);\n        currentLine.setAttribute('y2', currentPoint.y);\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', width);\n        currentRect.setAttribute('height', height);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const centerX = (startPoint.x + currentPoint.x) / 2;\n        const centerY = (startPoint.y + currentPoint.y) / 2;\n        const rx = width / 2;\n        const ry = height / 2;\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "After label delete clicked, click any shape (line/rect/ellipse/...) in the canvas to delete it."
}
```
        
        
*Response (1515 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        currentRect.setAttribute('width', 0);
        currentRect.setAttribute('height', 0);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        currentEllipse.setAttribute('rx', 0);
        currentEllipse.setAttribute('ry', 0);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        currentLine.setAttribute('x2', currentPoint.x);
        currentLine.setAttribute('y2', currentPoint.y);
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', width);
        currentRect.setAttribute('height', height);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const centerX = (startPoint.x + currentPoint.x) / 2;
        const centerY = (startPoint.y + currentPoint.y) / 2;
        const rx = width / 2;
        const ry = height / 2;
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ✅
        
*Description:*
After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value.
        

*Screenshot:*
![screenshot-task-7-0](./task-7-1.png)

        
    
*Request (6409 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        currentRect.setAttribute('width', 0);\n        currentRect.setAttribute('height', 0);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        currentEllipse.setAttribute('rx', 0);\n        currentEllipse.setAttribute('ry', 0);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        currentLine.setAttribute('x2', currentPoint.x);\n        currentLine.setAttribute('y2', currentPoint.y);\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', width);\n        currentRect.setAttribute('height', height);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const centerX = (startPoint.x + currentPoint.x) / 2;\n        const centerY = (startPoint.y + currentPoint.y) / 2;\n        const rx = width / 2;\n        const ry = height / 2;\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "After label fill clicked, click any shape (line/rect/ellipse/...) in the canvas to set its fill color to '.color' value."
}
```
        
        
*Response (1608 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        currentRect.setAttribute('width', 0);
        currentRect.setAttribute('height', 0);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        currentEllipse.setAttribute('rx', 0);
        currentEllipse.setAttribute('ry', 0);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        currentLine.setAttribute('x2', currentPoint.x);
        currentLine.setAttribute('y2', currentPoint.y);
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', width);
        currentRect.setAttribute('height', height);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const centerX = (startPoint.x + currentPoint.x) / 2;
        const centerY = (startPoint.y + currentPoint.y) / 2;
        const rx = width / 2;
        const ry = height / 2;
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ✅
        
*Description:*
After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape.
        

*Screenshot:*
![screenshot-task-8-0](./task-8-1.png)

        
    
*Request (6515 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        currentRect.setAttribute('width', 0);\n        currentRect.setAttribute('height', 0);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        currentEllipse.setAttribute('rx', 0);\n        currentEllipse.setAttribute('ry', 0);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        currentLine.setAttribute('x2', currentPoint.x);\n        currentLine.setAttribute('y2', currentPoint.y);\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', width);\n        currentRect.setAttribute('height', height);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const centerX = (startPoint.x + currentPoint.x) / 2;\n        const centerY = (startPoint.y + currentPoint.y) / 2;\n        const rx = width / 2;\n        const ry = height / 2;\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "After label copy clicked, click any shape (line/rect/ellipse/...) in the canvas to copy itself. The copied shape is placed 20 to the right and 20 below the original shape."
}
```
        
        
*Response (2091 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        currentRect.setAttribute('width', 0);
        currentRect.setAttribute('height', 0);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        currentEllipse.setAttribute('rx', 0);
        currentEllipse.setAttribute('ry', 0);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        currentLine.setAttribute('x2', currentPoint.x);
        currentLine.setAttribute('y2', currentPoint.y);
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', width);
        currentRect.setAttribute('height', height);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const centerX = (startPoint.x + currentPoint.x) / 2;
        const centerY = (startPoint.y + currentPoint.y) / 2;
        const rx = width / 2;
        const ry = height / 2;
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});
```
  
  





			  
			  

### task-9
				
#### 1st Attempt ❌
        
*Description:*
When the length of the line is less than line width, keep it to be the line width.
        

*Screenshot:*
![screenshot-task-9-0](./task-9-1.png)

        
    
*Request (6973 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        currentRect.setAttribute('width', 0);\n        currentRect.setAttribute('height', 0);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        currentEllipse.setAttribute('rx', 0);\n        currentEllipse.setAttribute('ry', 0);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        currentLine.setAttribute('x2', currentPoint.x);\n        currentLine.setAttribute('y2', currentPoint.y);\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', width);\n        currentRect.setAttribute('height', height);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const centerX = (startPoint.x + currentPoint.x) / 2;\n        const centerY = (startPoint.y + currentPoint.y) / 2;\n        const rx = width / 2;\n        const ry = height / 2;\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "When the length of the line is less than line width, keep it to be the line width."
}
```
        
        
*Response (2287 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        currentRect.setAttribute('width', 0);
        currentRect.setAttribute('height', 0);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        currentEllipse.setAttribute('rx', 0);
        currentEllipse.setAttribute('ry', 0);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', width);
        currentRect.setAttribute('height', height);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const centerX = (startPoint.x + currentPoint.x) / 2;
        const centerY = (startPoint.y + currentPoint.y) / 2;
        const rx = width / 2;
        const ry = height / 2;
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        if (currentOperation === 'line') {
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/draw@0.0.1 test
> npx @web-bench/test-util 9
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec 
Running 30 tests using 6 workers
  1) [chromium] › test/task-9.spec.js:22:1 › create minimal line ───────────────────────────────────
    Error: expect(received).toBeCloseTo(expected)
    Expected: 9
    Received: 0
    Expected precision:    2
    Expected difference: < 0.005
    Received difference:   9
      35 |
      36 |   const offset = await getOffsetByLocator(shape)
    > 37 |   await expect(Math.sqrt(offset.width ** 2 + offset.height ** 2)).toBeCloseTo(9)
         |                                                                   ^
      38 | })
      39 |
      40 | test('create minimal line 2', async ({ page }) => {
        at ./task-9.spec.js:37:67
    Error Context: test-results/task-9-create-minimal-line-chromium/error-context.md
  1 failed
    [chromium] › test/task-9.spec.js:22:1 › create minimal line ────────────────────────────────────
  29 passed (2.2s)



#### 2nd Attempt ✅
        
*Description:*
When the length of the line is less than line width, keep it to be the line width.
        

*Screenshot:*
![screenshot-task-9-1](./task-9-2.png)

        
    
*Request (7607 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        currentRect.setAttribute('width', 0);\n        currentRect.setAttribute('height', 0);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        currentEllipse.setAttribute('rx', 0);\n        currentEllipse.setAttribute('ry', 0);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', width);\n        currentRect.setAttribute('height', height);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const centerX = (startPoint.x + currentPoint.x) / 2;\n        const centerY = (startPoint.y + currentPoint.y) / 2;\n        const rx = width / 2;\n        const ry = height / 2;\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        if (currentOperation === 'line') {\n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "When the length of the line is less than line width, keep it to be the line width.",
  "error": "> @web-bench/draw@0.0.1 test\n> npx @web-bench/test-util 9\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec \nRunning 30 tests using 6 workers\n  1) [chromium] › test/task-9.spec.js:22:1 › create minimal line ───────────────────────────────────\n    Error: expect(received).toBeCloseTo(expected)\n    Expected: 9\n    Received: 0\n    Expected precision:    2\n    Expected difference: < 0.005\n    Received difference:   9\n      35 |\n      36 |   const offset = await getOffsetByLocator(shape)\n    > 37 |   await expect(Math.sqrt(offset.width ** 2 + offset.height ** 2)).toBeCloseTo(9)\n         |                                                                   ^\n      38 | })\n      39 |\n      40 | test('create minimal line 2', async ({ page }) => {\n        at ./task-9.spec.js:37:67\n    Error Context: test-results/task-9-create-minimal-line-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-9.spec.js:22:1 › create minimal line ────────────────────────────────────\n  29 passed (2.2s)"
}
```
        
        
*Response (6610 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="index.scss">
</head>
<body>
    <div class="root">
        <div class="toolkit">
            <div class="shape">
                <label class="line">
                    <input type="radio" name="operation" value="line">
                </label>
                <label class="rect">
                    <input type="radio" name="operation" value="rect">
                </label>
                <label class="ellipse">
                    <input type="radio" name="operation" value="ellipse">
                </label>
            </div>
            <div class="prop">
                <input type="range" class="line-width" min="1" max="21" value="9">
                <input type="color" class="color" value="#000000">
            </div>
            <div class="operation">
                <label class="move">
                    <input type="radio" name="operation" value="move">
                </label>
                <label class="rotate">
                    <input type="radio" name="operation" value="rotate">
                </label>
                <label class="zoom">
                    <input type="radio" name="operation" value="zoom">
                </label>
                <label class="copy">
                    <input type="radio" name="operation" value="copy">
                </label>
                <label class="delete">
                    <input type="radio" name="operation" value="delete">
                </label>
                <label class="fill">
                    <input type="radio" name="operation" value="fill">
                </label>
            </div>
        </div>
        <svg class="canvas"></svg>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        currentRect.setAttribute('width', 0);
        currentRect.setAttribute('height', 0);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        currentEllipse.setAttribute('rx', 0);
        currentEllipse.setAttribute('ry', 0);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', width);
        currentRect.setAttribute('height', height);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const centerX = (startPoint.x + currentPoint.x) / 2;
        const centerY = (startPoint.y + currentPoint.y) / 2;
        const rx = width / 2;
        const ry = height / 2;
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});
```
  
  

```scss
index.scss
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

.root {
    width: 100vw;
    height: 100vh;
    display: flex;
    flex-direction: column;
}

.toolkit {
    display: flex;
    width: 100%;
}

.canvas {
    flex: 1;
    width: 100%;
}

.shape {
    width: calc(3 * 1rem);
    min-width: calc(3 * 1rem);
    display: flex;
    flex-direction: column;
}

.shape label {
    flex: 1;
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.shape input[type="radio"] {
    width: 0;
    height: 0;
}

.shape .line {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');
}

.shape .rect {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.shape .ellipse {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');
}

.prop {
    flex: 1;
    display: flex;
    align-items: center;
    gap: 1rem;
    padding: 0 1rem;
}

.operation {
    width: calc(6 * 1rem);
    min-width: calc(6 * 1rem);
    display: grid;
    grid-template-columns: 1fr 1fr;
    grid-template-rows: 1fr 1fr 1fr;
}

.operation label {
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.operation input[type="radio"] {
    width: 0;
    height: 0;
}

.operation .move {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');
}

.operation .rotate {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');
}

.operation .zoom {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .copy {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.operation .delete {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .fill {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');
}

.line-width {
    flex: 1;
}

.color {
    width: 3rem;
    height: 2rem;
}
```
  
  





			  
			  

### task-10
				
#### 1st Attempt ❌
        
*Description:*
When the width or height of the rect is less than line width, keep it to be line width.
        

*Screenshot:*
![screenshot-task-10-0](./task-10-1.png)

        
    
*Request (7745 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        currentRect.setAttribute('width', 0);\n        currentRect.setAttribute('height', 0);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        currentEllipse.setAttribute('rx', 0);\n        currentEllipse.setAttribute('ry', 0);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', width);\n        currentRect.setAttribute('height', height);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const centerX = (startPoint.x + currentPoint.x) / 2;\n        const centerY = (startPoint.y + currentPoint.y) / 2;\n        const rx = width / 2;\n        const ry = height / 2;\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseup for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseleave for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "When the width or height of the rect is less than line width, keep it to be line width."
}
```
        
        
*Response (2974 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        currentRect.setAttribute('width', 0);
        currentRect.setAttribute('height', 0);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        currentEllipse.setAttribute('rx', 0);
        currentEllipse.setAttribute('ry', 0);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum width and height based on line width
        const finalWidth = Math.max(width, lineWidth);
        const finalHeight = Math.max(height, lineWidth);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', finalWidth);
        currentRect.setAttribute('height', finalHeight);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const centerX = (startPoint.x + currentPoint.x) / 2;
        const centerY = (startPoint.y + currentPoint.y) / 2;
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum radius based on line width
        const rx = Math.max(width / 2, lineWidth / 2);
        const ry = Math.max(height / 2, lineWidth / 2);
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/draw@0.0.1 test
> npx @web-bench/test-util 10
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec 
Running 34 tests using 6 workers
  1) [chromium] › test/task-10.spec.js:22:1 › create minimal rect ──────────────────────────────────
    Error: expect(locator).toHaveAttribute(expected) failed
    Locator:  locator('.canvas').locator('rect')
    Expected: "9"
    Received: "0"
    Timeout:  5000ms
    Call log:
      - Expect "toHaveAttribute" with timeout 5000ms
      - waiting for locator('.canvas').locator('rect')
        9 × locator resolved to <rect x="50" y="50" width="0" height="0" fill="white" stroke="#000000" stroke-width="9"></rect>
          - unexpected value "0"
      33 |   await expect(shape).toHaveAttribute('x', '50')
      34 |   await expect(shape).toHaveAttribute('y', '50')
    > 35 |   await expect(shape).toHaveAttribute('width', '9')
         |                       ^
      36 |   await expect(shape).toHaveAttribute('height', '9')
      37 | })
      38 |
        at ./task-10.spec.js:35:23
    Error Context: test-results/task-10-create-minimal-rect-chromium/error-context.md
  1 failed
    [chromium] › test/task-10.spec.js:22:1 › create minimal rect ───────────────────────────────────
  33 passed (6.9s)



#### 2nd Attempt ✅
        
*Description:*
When the width or height of the rect is less than line width, keep it to be line width.
        

*Screenshot:*
![screenshot-task-10-1](./task-10-2.png)

        
    
*Request (8399 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        currentRect.setAttribute('width', 0);\n        currentRect.setAttribute('height', 0);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        currentEllipse.setAttribute('rx', 0);\n        currentEllipse.setAttribute('ry', 0);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum width and height based on line width\n        const finalWidth = Math.max(width, lineWidth);\n        const finalHeight = Math.max(height, lineWidth);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', finalWidth);\n        currentRect.setAttribute('height', finalHeight);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const centerX = (startPoint.x + currentPoint.x) / 2;\n        const centerY = (startPoint.y + currentPoint.y) / 2;\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum radius based on line width\n        const rx = Math.max(width / 2, lineWidth / 2);\n        const ry = Math.max(height / 2, lineWidth / 2);\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseup for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseleave for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "When the width or height of the rect is less than line width, keep it to be line width.",
  "error": "> @web-bench/draw@0.0.1 test\n> npx @web-bench/test-util 10\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec \nRunning 34 tests using 6 workers\n  1) [chromium] › test/task-10.spec.js:22:1 › create minimal rect ──────────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('rect')\n    Expected: \"9\"\n    Received: \"0\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('rect')\n        9 × locator resolved to <rect x=\"50\" y=\"50\" width=\"0\" height=\"0\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></rect>\n          - unexpected value \"0\"\n      33 |   await expect(shape).toHaveAttribute('x', '50')\n      34 |   await expect(shape).toHaveAttribute('y', '50')\n    > 35 |   await expect(shape).toHaveAttribute('width', '9')\n         |                       ^\n      36 |   await expect(shape).toHaveAttribute('height', '9')\n      37 | })\n      38 |\n        at ./task-10.spec.js:35:23\n    Error Context: test-results/task-10-create-minimal-rect-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-10.spec.js:22:1 › create minimal rect ───────────────────────────────────\n  33 passed (6.9s)"
}
```
        
        
*Response (6981 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="index.scss">
</head>
<body>
    <div class="root">
        <div class="toolkit">
            <div class="shape">
                <label class="line">
                    <input type="radio" name="operation" value="line">
                </label>
                <label class="rect">
                    <input type="radio" name="operation" value="rect">
                </label>
                <label class="ellipse">
                    <input type="radio" name="operation" value="ellipse">
                </label>
            </div>
            <div class="prop">
                <input type="range" class="line-width" min="1" max="21" value="9">
                <input type="color" class="color" value="#000000">
            </div>
            <div class="operation">
                <label class="move">
                    <input type="radio" name="operation" value="move">
                </label>
                <label class="rotate">
                    <input type="radio" name="operation" value="rotate">
                </label>
                <label class="zoom">
                    <input type="radio" name="operation" value="zoom">
                </label>
                <label class="copy">
                    <input type="radio" name="operation" value="copy">
                </label>
                <label class="delete">
                    <input type="radio" name="operation" value="delete">
                </label>
                <label class="fill">
                    <input type="radio" name="operation" value="fill">
                </label>
            </div>
        </div>
        <svg class="canvas"></svg>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        currentRect.setAttribute('width', lineWidth);
        currentRect.setAttribute('height', lineWidth);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        currentEllipse.setAttribute('rx', 0);
        currentEllipse.setAttribute('ry', 0);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum width and height based on line width
        const finalWidth = Math.max(width, lineWidth);
        const finalHeight = Math.max(height, lineWidth);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', finalWidth);
        currentRect.setAttribute('height', finalHeight);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const centerX = (startPoint.x + currentPoint.x) / 2;
        const centerY = (startPoint.y + currentPoint.y) / 2;
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum radius based on line width
        const rx = Math.max(width / 2, lineWidth / 2);
        const ry = Math.max(height / 2, lineWidth / 2);
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseup
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseleave
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            currentEllipse = null;
        }
    }
});
```
  
  

```scss
index.scss
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

.root {
    width: 100vw;
    height: 100vh;
    display: flex;
    flex-direction: column;
}

.toolkit {
    display: flex;
    width: 100%;
}

.canvas {
    flex: 1;
    width: 100%;
}

.shape {
    width: calc(3 * 1rem);
    min-width: calc(3 * 1rem);
    display: flex;
    flex-direction: column;
}

.shape label {
    flex: 1;
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.shape input[type="radio"] {
    width: 0;
    height: 0;
}

.shape .line {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');
}

.shape .rect {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.shape .ellipse {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');
}

.prop {
    flex: 1;
    display: flex;
    align-items: center;
    gap: 1rem;
    padding: 0 1rem;
}

.operation {
    width: calc(6 * 1rem);
    min-width: calc(6 * 1rem);
    display: grid;
    grid-template-columns: 1fr 1fr;
    grid-template-rows: 1fr 1fr 1fr;
}

.operation label {
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.operation input[type="radio"] {
    width: 0;
    height: 0;
}

.operation .move {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');
}

.operation .rotate {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');
}

.operation .zoom {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .copy {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.operation .delete {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .fill {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');
}

.line-width {
    flex: 1;
}

.color {
    width: 3rem;
    height: 2rem;
}
```
  
  





			  
			  

### task-11
				
#### 1st Attempt ❌
        
*Description:*
When the x or y radius of the ellipse is less than half line width, keep it to be half line width.
        

*Screenshot:*
![screenshot-task-11-0](./task-11-1.png)

        
    
*Request (8120 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        currentRect.setAttribute('width', lineWidth);\n        currentRect.setAttribute('height', lineWidth);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        currentEllipse.setAttribute('rx', 0);\n        currentEllipse.setAttribute('ry', 0);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum width and height based on line width\n        const finalWidth = Math.max(width, lineWidth);\n        const finalHeight = Math.max(height, lineWidth);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', finalWidth);\n        currentRect.setAttribute('height', finalHeight);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const centerX = (startPoint.x + currentPoint.x) / 2;\n        const centerY = (startPoint.y + currentPoint.y) / 2;\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum radius based on line width\n        const rx = Math.max(width / 2, lineWidth / 2);\n        const ry = Math.max(height / 2, lineWidth / 2);\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseup for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseup\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseleave for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseleave\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "When the x or y radius of the ellipse is less than half line width, keep it to be half line width."
}
```
        
        
*Response (3558 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        currentRect.setAttribute('width', lineWidth);
        currentRect.setAttribute('height', lineWidth);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        currentEllipse.setAttribute('rx', minRadius);
        currentEllipse.setAttribute('ry', minRadius);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum width and height based on line width
        const finalWidth = Math.max(width, lineWidth);
        const finalHeight = Math.max(height, lineWidth);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', finalWidth);
        currentRect.setAttribute('height', finalHeight);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const centerX = (startPoint.x + currentPoint.x) / 2;
        const centerY = (startPoint.y + currentPoint.y) / 2;
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum radius based on line width
        const rx = Math.max(width / 2, lineWidth / 2);
        const ry = Math.max(height / 2, lineWidth / 2);
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseup
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseup
            if (currentEllipse) {
                const rx = parseFloat(currentEllipse.getAttribute('rx'));
                const ry = parseFloat(currentEllipse.getAttribute('ry'));
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                if (rx < minRadius) {
                    currentEllipse.setAttribute('rx', minRadius);
                }
                if (ry < minRadius) {
                    currentEllipse.setAttribute('ry', minRadius);
                }
            }
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseleave
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseleave
            if (currentEllipse) {
                const rx = parseFloat(currentEllipse.getAttribute('rx'));
                const ry = parseFloat(currentEllipse.getAttribute('ry'));
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                if (rx < minRadius) {
                    currentEllipse.setAttribute('rx', minRadius);
                }
                if (ry < minRadius) {
                    currentEllipse.setAttribute('ry', minRadius);
                }
            }
            currentEllipse = null;
        }
    }
});
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/draw@0.0.1 test
> npx @web-bench/test-util 11
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec 
Running 38 tests using 6 workers
  1) [chromium] › test/task-11.spec.js:22:1 › create minimal ellipse ───────────────────────────────
    Error: expect(locator).toHaveAttribute(expected) failed
    Locator:  locator('.canvas').locator('ellipse')
    Expected: "54.5"
    Received: "50"
    Timeout:  5000ms
    Call log:
      - Expect "toHaveAttribute" with timeout 5000ms
      - waiting for locator('.canvas').locator('ellipse')
        9 × locator resolved to <ellipse cx="50" cy="50" rx="4.5" ry="4.5" fill="white" stroke="#000000" stroke-width="9"></ellipse>
          - unexpected value "50"
      30 |
      31 |   await expect(shape).toBeAttached()
    > 32 |   await expect(shape).toHaveAttribute('cx', '54.5')
         |                       ^
      33 |   await expect(shape).toHaveAttribute('cy', '54.5')
      34 |   await expect(shape).toHaveAttribute('rx', '4.5')
      35 |   await expect(shape).toHaveAttribute('ry', '4.5')
        at ./task-11.spec.js:32:23
    Error Context: test-results/task-11-create-minimal-ellipse-chromium/error-context.md
  2) [chromium] › test/task-11.spec.js:38:1 › create minimal ellipse 2 ─────────────────────────────
    Error: expect(locator).toHaveAttribute(expected) failed
    Locator:  locator('.canvas').locator('ellipse')
    Expected: "54.5"
    Received: "50.5"
    Timeout:  5000ms
    Call log:
      - Expect "toHaveAttribute" with timeout 5000ms
      - waiting for locator('.canvas').locator('ellipse')
        9 × locator resolved to <ellipse rx="4.5" ry="4.5" cx="50.5" cy="50.5" fill="white" stroke="#000000" stroke-width="9"></ellipse>
          - unexpected value "50.5"
      47 |
      48 |   await expect(shape).toBeAttached()
    > 49 |   await expect(shape).toHaveAttribute('cx', '54.5')
         |                       ^
      50 |   await expect(shape).toHaveAttribute('cy', '54.5')
      51 |   await expect(shape).toHaveAttribute('rx', '4.5')
      52 |   await expect(shape).toHaveAttribute('ry', '4.5')
        at ./task-11.spec.js:49:23
    Error Context: test-results/task-11-create-minimal-ellipse-2-chromium/error-context.md
  3) [chromium] › test/task-11.spec.js:55:1 › create minimal ellipse 3 ─────────────────────────────
    Error: expect(locator).toHaveAttribute(expected) failed
    Locator:  locator('.canvas').locator('ellipse')
    Expected: "54.5"
    Received: "50.5"
    Timeout:  5000ms
    Call log:
      - Expect "toHaveAttribute" with timeout 5000ms
      - waiting for locator('.canvas').locator('ellipse')
        9 × locator resolved to <ellipse rx="5" cx="55" ry="4.5" cy="50.5" fill="white" stroke="#000000" stroke-width="9"></ellipse>
          - unexpected value "50.5"
      65 |   await expect(shape).toBeAttached()
      66 |   await expect(shape).toHaveAttribute('cx', '55')
    > 67 |   await expect(shape).toHaveAttribute('cy', '54.5')
         |                       ^
      68 |   await expect(shape).toHaveAttribute('rx', '5')
      69 |   await expect(shape).toHaveAttribute('ry', '4.5')
      70 | })
        at ./task-11.spec.js:67:23
    Error Context: test-results/task-11-create-minimal-ellipse-3-chromium/error-context.md
  4) [chromium] › test/task-11.spec.js:72:1 › create minimal ellipse 4 ─────────────────────────────
    Error: expect(locator).toHaveAttribute(expected) failed
    Locator:  locator('.canvas').locator('ellipse')
    Expected: "45.5"
    Received: "49.5"
    Timeout:  5000ms
    Call log:
      - Expect "toHaveAttribute" with timeout 5000ms
      - waiting for locator('.canvas').locator('ellipse')
        9 × locator resolved to <ellipse rx="4.5" ry="4.5" cx="49.5" cy="49.5" fill="white" stroke="#000000" stroke-width="9"></ellipse>
          - unexpected value "49.5"
      81 |
      82 |   await expect(shape).toBeAttached()
    > 83 |   await expect(shape).toHaveAttribute('cx', '45.5')
         |                       ^
      84 |   await expect(shape).toHaveAttribute('cy', '45.5')
      85 |   await expect(shape).toHaveAttribute('rx', '4.5')
      86 |   await expect(shape).toHaveAttribute('ry', '4.5')
        at ./task-11.spec.js:83:23
    Error Context: test-results/task-11-create-minimal-ellipse-4-chromium/error-context.md
  4 failed
    [chromium] › test/task-11.spec.js:22:1 › create minimal ellipse ────────────────────────────────
    [chromium] › test/task-11.spec.js:38:1 › create minimal ellipse 2 ──────────────────────────────
    [chromium] › test/task-11.spec.js:55:1 › create minimal ellipse 3 ──────────────────────────────
    [chromium] › test/task-11.spec.js:72:1 › create minimal ellipse 4 ──────────────────────────────
  34 passed (7.0s)



#### 2nd Attempt ✅
        
*Description:*
When the x or y radius of the ellipse is less than half line width, keep it to be half line width.
        

*Screenshot:*
![screenshot-task-11-1](./task-11-2.png)

        
    
*Request (10251 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        currentRect.setAttribute('width', lineWidth);\n        currentRect.setAttribute('height', lineWidth);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        currentEllipse.setAttribute('rx', minRadius);\n        currentEllipse.setAttribute('ry', minRadius);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum width and height based on line width\n        const finalWidth = Math.max(width, lineWidth);\n        const finalHeight = Math.max(height, lineWidth);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', finalWidth);\n        currentRect.setAttribute('height', finalHeight);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const centerX = (startPoint.x + currentPoint.x) / 2;\n        const centerY = (startPoint.y + currentPoint.y) / 2;\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum radius based on line width\n        const rx = Math.max(width / 2, lineWidth / 2);\n        const ry = Math.max(height / 2, lineWidth / 2);\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseup for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseup\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseup\n            if (currentEllipse) {\n                const rx = parseFloat(currentEllipse.getAttribute('rx'));\n                const ry = parseFloat(currentEllipse.getAttribute('ry'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                if (rx < minRadius) {\n                    currentEllipse.setAttribute('rx', minRadius);\n                }\n                if (ry < minRadius) {\n                    currentEllipse.setAttribute('ry', minRadius);\n                }\n            }\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseleave for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseleave\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseleave\n            if (currentEllipse) {\n                const rx = parseFloat(currentEllipse.getAttribute('rx'));\n                const ry = parseFloat(currentEllipse.getAttribute('ry'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                if (rx < minRadius) {\n                    currentEllipse.setAttribute('rx', minRadius);\n                }\n                if (ry < minRadius) {\n                    currentEllipse.setAttribute('ry', minRadius);\n                }\n            }\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "When the x or y radius of the ellipse is less than half line width, keep it to be half line width.",
  "error": "> @web-bench/draw@0.0.1 test\n> npx @web-bench/test-util 11\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec \nRunning 38 tests using 6 workers\n  1) [chromium] › test/task-11.spec.js:22:1 › create minimal ellipse ───────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"54.5\"\n    Received: \"50\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse cx=\"50\" cy=\"50\" rx=\"4.5\" ry=\"4.5\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></ellipse>\n          - unexpected value \"50\"\n      30 |\n      31 |   await expect(shape).toBeAttached()\n    > 32 |   await expect(shape).toHaveAttribute('cx', '54.5')\n         |                       ^\n      33 |   await expect(shape).toHaveAttribute('cy', '54.5')\n      34 |   await expect(shape).toHaveAttribute('rx', '4.5')\n      35 |   await expect(shape).toHaveAttribute('ry', '4.5')\n        at ./task-11.spec.js:32:23\n    Error Context: test-results/task-11-create-minimal-ellipse-chromium/error-context.md\n  2) [chromium] › test/task-11.spec.js:38:1 › create minimal ellipse 2 ─────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"54.5\"\n    Received: \"50.5\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse rx=\"4.5\" ry=\"4.5\" cx=\"50.5\" cy=\"50.5\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></ellipse>\n          - unexpected value \"50.5\"\n      47 |\n      48 |   await expect(shape).toBeAttached()\n    > 49 |   await expect(shape).toHaveAttribute('cx', '54.5')\n         |                       ^\n      50 |   await expect(shape).toHaveAttribute('cy', '54.5')\n      51 |   await expect(shape).toHaveAttribute('rx', '4.5')\n      52 |   await expect(shape).toHaveAttribute('ry', '4.5')\n        at ./task-11.spec.js:49:23\n    Error Context: test-results/task-11-create-minimal-ellipse-2-chromium/error-context.md\n  3) [chromium] › test/task-11.spec.js:55:1 › create minimal ellipse 3 ─────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"54.5\"\n    Received: \"50.5\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse rx=\"5\" cx=\"55\" ry=\"4.5\" cy=\"50.5\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></ellipse>\n          - unexpected value \"50.5\"\n      65 |   await expect(shape).toBeAttached()\n      66 |   await expect(shape).toHaveAttribute('cx', '55')\n    > 67 |   await expect(shape).toHaveAttribute('cy', '54.5')\n         |                       ^\n      68 |   await expect(shape).toHaveAttribute('rx', '5')\n      69 |   await expect(shape).toHaveAttribute('ry', '4.5')\n      70 | })\n        at ./task-11.spec.js:67:23\n    Error Context: test-results/task-11-create-minimal-ellipse-3-chromium/error-context.md\n  4) [chromium] › test/task-11.spec.js:72:1 › create minimal ellipse 4 ─────────────────────────────\n    Error: expect(locator).toHaveAttribute(expected) failed\n    Locator:  locator('.canvas').locator('ellipse')\n    Expected: \"45.5\"\n    Received: \"49.5\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.canvas').locator('ellipse')\n        9 × locator resolved to <ellipse rx=\"4.5\" ry=\"4.5\" cx=\"49.5\" cy=\"49.5\" fill=\"white\" stroke=\"#000000\" stroke-width=\"9\"></ellipse>\n          - unexpected value \"49.5\"\n      81 |\n      82 |   await expect(shape).toBeAttached()\n    > 83 |   await expect(shape).toHaveAttribute('cx', '45.5')\n         |                       ^\n      84 |   await expect(shape).toHaveAttribute('cy', '45.5')\n      85 |   await expect(shape).toHaveAttribute('rx', '4.5')\n      86 |   await expect(shape).toHaveAttribute('ry', '4.5')\n        at ./task-11.spec.js:83:23\n    Error Context: test-results/task-11-create-minimal-ellipse-4-chromium/error-context.md\n  4 failed\n    [chromium] › test/task-11.spec.js:22:1 › create minimal ellipse ────────────────────────────────\n    [chromium] › test/task-11.spec.js:38:1 › create minimal ellipse 2 ──────────────────────────────\n    [chromium] › test/task-11.spec.js:55:1 › create minimal ellipse 3 ──────────────────────────────\n    [chromium] › test/task-11.spec.js:72:1 › create minimal ellipse 4 ──────────────────────────────\n  34 passed (7.0s)"
}
```
        
        
*Response (8395 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="index.scss">
</head>
<body>
    <div class="root">
        <div class="toolkit">
            <div class="shape">
                <label class="line">
                    <input type="radio" name="operation" value="line">
                </label>
                <label class="rect">
                    <input type="radio" name="operation" value="rect">
                </label>
                <label class="ellipse">
                    <input type="radio" name="operation" value="ellipse">
                </label>
            </div>
            <div class="prop">
                <input type="range" class="line-width" min="1" max="21" value="9">
                <input type="color" class="color" value="#000000">
            </div>
            <div class="operation">
                <label class="move">
                    <input type="radio" name="operation" value="move">
                </label>
                <label class="rotate">
                    <input type="radio" name="operation" value="rotate">
                </label>
                <label class="zoom">
                    <input type="radio" name="operation" value="zoom">
                </label>
                <label class="copy">
                    <input type="radio" name="operation" value="copy">
                </label>
                <label class="delete">
                    <input type="radio" name="operation" value="delete">
                </label>
                <label class="fill">
                    <input type="radio" name="operation" value="fill">
                </label>
            </div>
        </div>
        <svg class="canvas"></svg>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        currentRect.setAttribute('width', lineWidth);
        currentRect.setAttribute('height', lineWidth);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        currentEllipse.setAttribute('rx', minRadius);
        currentEllipse.setAttribute('ry', minRadius);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum width and height based on line width
        const finalWidth = Math.max(width, lineWidth);
        const finalHeight = Math.max(height, lineWidth);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', finalWidth);
        currentRect.setAttribute('height', finalHeight);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        
        // Calculate natural radii
        const naturalRx = width / 2;
        const naturalRy = height / 2;
        
        // Ensure minimum radius based on line width
        const rx = Math.max(naturalRx, minRadius);
        const ry = Math.max(naturalRy, minRadius);
        
        // Calculate center position based on actual radii used
        let centerX, centerY;
        
        if (naturalRx < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.x >= startPoint.x) {
                centerX = startPoint.x + minRadius;
            } else {
                centerX = startPoint.x - minRadius;
            }
        } else {
            centerX = (startPoint.x + currentPoint.x) / 2;
        }
        
        if (naturalRy < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.y >= startPoint.y) {
                centerY = startPoint.y + minRadius;
            } else {
                centerY = startPoint.y - minRadius;
            }
        } else {
            centerY = (startPoint.y + currentPoint.y) / 2;
        }
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseup
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseup
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseleave
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseleave
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});
```
  
  

```scss
index.scss
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

.root {
    width: 100vw;
    height: 100vh;
    display: flex;
    flex-direction: column;
}

.toolkit {
    display: flex;
    width: 100%;
}

.canvas {
    flex: 1;
    width: 100%;
}

.shape {
    width: calc(3 * 1rem);
    min-width: calc(3 * 1rem);
    display: flex;
    flex-direction: column;
}

.shape label {
    flex: 1;
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.shape input[type="radio"] {
    width: 0;
    height: 0;
}

.shape .line {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');
}

.shape .rect {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.shape .ellipse {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');
}

.prop {
    flex: 1;
    display: flex;
    align-items: center;
    gap: 1rem;
    padding: 0 1rem;
}

.operation {
    width: calc(6 * 1rem);
    min-width: calc(6 * 1rem);
    display: grid;
    grid-template-columns: 1fr 1fr;
    grid-template-rows: 1fr 1fr 1fr;
}

.operation label {
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.operation input[type="radio"] {
    width: 0;
    height: 0;
}

.operation .move {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');
}

.operation .rotate {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');
}

.operation .zoom {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .copy {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.operation .delete {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .fill {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');
}

.line-width {
    flex: 1;
}

.color {
    width: 3rem;
    height: 2rem;
}
```
  
  





			  
			  

### task-12
				
#### 1st Attempt ✅
        
*Description:*
After label move clicked, drag and move any shape in the canvas.
        

*Screenshot:*
![screenshot-task-12-0](./task-12-1.png)

        
    
*Request (9442 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        currentRect.setAttribute('width', lineWidth);\n        currentRect.setAttribute('height', lineWidth);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        currentEllipse.setAttribute('rx', minRadius);\n        currentEllipse.setAttribute('ry', minRadius);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum width and height based on line width\n        const finalWidth = Math.max(width, lineWidth);\n        const finalHeight = Math.max(height, lineWidth);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', finalWidth);\n        currentRect.setAttribute('height', finalHeight);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        \n        // Calculate natural radii\n        const naturalRx = width / 2;\n        const naturalRy = height / 2;\n        \n        // Ensure minimum radius based on line width\n        const rx = Math.max(naturalRx, minRadius);\n        const ry = Math.max(naturalRy, minRadius);\n        \n        // Calculate center position based on actual radii used\n        let centerX, centerY;\n        \n        if (naturalRx < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.x >= startPoint.x) {\n                centerX = startPoint.x + minRadius;\n            } else {\n                centerX = startPoint.x - minRadius;\n            }\n        } else {\n            centerX = (startPoint.x + currentPoint.x) / 2;\n        }\n        \n        if (naturalRy < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.y >= startPoint.y) {\n                centerY = startPoint.y + minRadius;\n            } else {\n                centerY = startPoint.y - minRadius;\n            }\n        } else {\n            centerY = (startPoint.y + currentPoint.y) / 2;\n        }\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseup for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseup\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseup\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseleave for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseleave\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseleave\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "After label move clicked, drag and move any shape in the canvas."
}
```
        
        
*Response (5428 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;
let isDragging = false;
let selectedElement = null;
let dragOffset = { x: 0, y: 0 };

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'move') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isDragging = true;
            
            // Calculate offset for different element types
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(elementFromPoint.getAttribute('x1'));
                const y1 = parseFloat(elementFromPoint.getAttribute('y1'));
                dragOffset.x = startPoint.x - x1;
                dragOffset.y = startPoint.y - y1;
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(elementFromPoint.getAttribute('x'));
                const y = parseFloat(elementFromPoint.getAttribute('y'));
                dragOffset.x = startPoint.x - x;
                dragOffset.y = startPoint.y - y;
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(elementFromPoint.getAttribute('cx'));
                const cy = parseFloat(elementFromPoint.getAttribute('cy'));
                dragOffset.x = startPoint.x - cx;
                dragOffset.y = startPoint.y - cy;
            }
        }
        return;
    }

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        currentRect.setAttribute('width', lineWidth);
        currentRect.setAttribute('height', lineWidth);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        currentEllipse.setAttribute('rx', minRadius);
        currentEllipse.setAttribute('ry', minRadius);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'move' && isDragging && selectedElement) {
        if (selectedElement.tagName === 'line') {
            const x1 = parseFloat(selectedElement.getAttribute('x1'));
            const y1 = parseFloat(selectedElement.getAttribute('y1'));
            const x2 = parseFloat(selectedElement.getAttribute('x2'));
            const y2 = parseFloat(selectedElement.getAttribute('y2'));
            
            const deltaX = currentPoint.x - dragOffset.x - x1;
            const deltaY = currentPoint.y - dragOffset.y - y1;
            
            selectedElement.setAttribute('x1', x1 + deltaX);
            selectedElement.setAttribute('y1', y1 + deltaY);
            selectedElement.setAttribute('x2', x2 + deltaX);
            selectedElement.setAttribute('y2', y2 + deltaY);
        } else if (selectedElement.tagName === 'rect') {
            const newX = currentPoint.x - dragOffset.x;
            const newY = currentPoint.y - dragOffset.y;
            selectedElement.setAttribute('x', newX);
            selectedElement.setAttribute('y', newY);
        } else if (selectedElement.tagName === 'ellipse') {
            const newCx = currentPoint.x - dragOffset.x;
            const newCy = currentPoint.y - dragOffset.y;
            selectedElement.setAttribute('cx', newCx);
            selectedElement.setAttribute('cy', newCy);
        }
        return;
    }

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum width and height based on line width
        const finalWidth = Math.max(width, lineWidth);
        const finalHeight = Math.max(height, lineWidth);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', finalWidth);
        currentRect.setAttribute('height', finalHeight);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        
        // Calculate natural radii
        const naturalRx = width / 2;
        const naturalRy = height / 2;
        
        // Ensure minimum radius based on line width
        const rx = Math.max(naturalRx, minRadius);
        const ry = Math.max(naturalRy, minRadius);
        
        // Calculate center position based on actual radii used
        let centerX, centerY;
        
        if (naturalRx < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.x >= startPoint.x) {
                centerX = startPoint.x + minRadius;
            } else {
                centerX = startPoint.x - minRadius;
            }
        } else {
            centerX = (startPoint.x + currentPoint.x) / 2;
        }
        
        if (naturalRy < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.y >= startPoint.y) {
                centerY = startPoint.y + minRadius;
            } else {
                centerY = startPoint.y - minRadius;
            }
        } else {
            centerY = (startPoint.y + currentPoint.y) / 2;
        }
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseup
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseup
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseleave
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseleave
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});
```
  
  





			  
			  

### task-13
				
#### 1st Attempt ✅
        
*Description:*
After label rotate clicked, drag and rotate any shape in the canvas around its center.
        

*Screenshot:*
![screenshot-task-13-0](./task-13-1.png)

        
    
*Request (10307 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\nlet isDragging = false;\nlet selectedElement = null;\nlet dragOffset = { x: 0, y: 0 };\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'move') {\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            selectedElement = elementFromPoint;\n            isDragging = true;\n            \n            // Calculate offset for different element types\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(elementFromPoint.getAttribute('x1'));\n                const y1 = parseFloat(elementFromPoint.getAttribute('y1'));\n                dragOffset.x = startPoint.x - x1;\n                dragOffset.y = startPoint.y - y1;\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(elementFromPoint.getAttribute('x'));\n                const y = parseFloat(elementFromPoint.getAttribute('y'));\n                dragOffset.x = startPoint.x - x;\n                dragOffset.y = startPoint.y - y;\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(elementFromPoint.getAttribute('cx'));\n                const cy = parseFloat(elementFromPoint.getAttribute('cy'));\n                dragOffset.x = startPoint.x - cx;\n                dragOffset.y = startPoint.y - cy;\n            }\n        }\n        return;\n    }\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        currentRect.setAttribute('width', lineWidth);\n        currentRect.setAttribute('height', lineWidth);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        currentEllipse.setAttribute('rx', minRadius);\n        currentEllipse.setAttribute('ry', minRadius);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'move' && isDragging && selectedElement) {\n        if (selectedElement.tagName === 'line') {\n            const x1 = parseFloat(selectedElement.getAttribute('x1'));\n            const y1 = parseFloat(selectedElement.getAttribute('y1'));\n            const x2 = parseFloat(selectedElement.getAttribute('x2'));\n            const y2 = parseFloat(selectedElement.getAttribute('y2'));\n            \n            const deltaX = currentPoint.x - dragOffset.x - x1;\n            const deltaY = currentPoint.y - dragOffset.y - y1;\n            \n            selectedElement.setAttribute('x1', x1 + deltaX);\n            selectedElement.setAttribute('y1', y1 + deltaY);\n            selectedElement.setAttribute('x2', x2 + deltaX);\n            selectedElement.setAttribute('y2', y2 + deltaY);\n        } else if (selectedElement.tagName === 'rect') {\n            const newX = currentPoint.x - dragOffset.x;\n            const newY = currentPoint.y - dragOffset.y;\n            selectedElement.setAttribute('x', newX);\n            selectedElement.setAttribute('y', newY);\n        } else if (selectedElement.tagName === 'ellipse') {\n            const newCx = currentPoint.x - dragOffset.x;\n            const newCy = currentPoint.y - dragOffset.y;\n            selectedElement.setAttribute('cx', newCx);\n            selectedElement.setAttribute('cy', newCy);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum width and height based on line width\n        const finalWidth = Math.max(width, lineWidth);\n        const finalHeight = Math.max(height, lineWidth);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', finalWidth);\n        currentRect.setAttribute('height', finalHeight);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        \n        // Calculate natural radii\n        const naturalRx = width / 2;\n        const naturalRy = height / 2;\n        \n        // Ensure minimum radius based on line width\n        const rx = Math.max(naturalRx, minRadius);\n        const ry = Math.max(naturalRy, minRadius);\n        \n        // Calculate center position based on actual radii used\n        let centerX, centerY;\n        \n        if (naturalRx < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.x >= startPoint.x) {\n                centerX = startPoint.x + minRadius;\n            } else {\n                centerX = startPoint.x - minRadius;\n            }\n        } else {\n            centerX = (startPoint.x + currentPoint.x) / 2;\n        }\n        \n        if (naturalRy < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.y >= startPoint.y) {\n                centerY = startPoint.y + minRadius;\n            } else {\n                centerY = startPoint.y - minRadius;\n            }\n        } else {\n            centerY = (startPoint.y + currentPoint.y) / 2;\n        }\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (currentOperation === 'move' && isDragging) {\n        isDragging = false;\n        selectedElement = null;\n        dragOffset = { x: 0, y: 0 };\n        return;\n    }\n\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseup for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseup\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseup\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (currentOperation === 'move' && isDragging) {\n        isDragging = false;\n        selectedElement = null;\n        dragOffset = { x: 0, y: 0 };\n        return;\n    }\n\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseleave for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseleave\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseleave\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "After label rotate clicked, drag and rotate any shape in the canvas around its center."
}
```
        
        
*Response (6378 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;
let isDragging = false;
let selectedElement = null;
let dragOffset = { x: 0, y: 0 };
let isRotating = false;
let rotationStartAngle = 0;
let elementCenter = { x: 0, y: 0 };
let initialTransform = '';

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Helper function to get element center
function getElementCenter(element) {
    if (element.tagName === 'line') {
        const x1 = parseFloat(element.getAttribute('x1'));
        const y1 = parseFloat(element.getAttribute('y1'));
        const x2 = parseFloat(element.getAttribute('x2'));
        const y2 = parseFloat(element.getAttribute('y2'));
        return {
            x: (x1 + x2) / 2,
            y: (y1 + y2) / 2
        };
    } else if (element.tagName === 'rect') {
        const x = parseFloat(element.getAttribute('x'));
        const y = parseFloat(element.getAttribute('y'));
        const width = parseFloat(element.getAttribute('width'));
        const height = parseFloat(element.getAttribute('height'));
        return {
            x: x + width / 2,
            y: y + height / 2
        };
    } else if (element.tagName === 'ellipse') {
        const cx = parseFloat(element.getAttribute('cx'));
        const cy = parseFloat(element.getAttribute('cy'));
        return {
            x: cx,
            y: cy
        };
    }
    return { x: 0, y: 0 };
}

// Helper function to calculate angle between two points
function calculateAngle(center, point) {
    return Math.atan2(point.y - center.y, point.x - center.x);
}

// Helper function to get current rotation from transform
function getCurrentRotation(element) {
    const transform = element.getAttribute('transform') || '';
    const rotateMatch = transform.match(/rotate\(([^)]+)\)/);
    if (rotateMatch) {
        const values = rotateMatch[1].split(/[\s,]+/);
        return parseFloat(values[0]) || 0;
    }
    return 0;
}

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'rotate') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isRotating = true;
            elementCenter = getElementCenter(elementFromPoint);
            rotationStartAngle = calculateAngle(elementCenter, startPoint);
            initialTransform = elementFromPoint.getAttribute('transform') || '';
        }
        return;
    }

    if (currentOperation === 'move') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isDragging = true;
            
            // Calculate offset for different element types
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(elementFromPoint.getAttribute('x1'));
                const y1 = parseFloat(elementFromPoint.getAttribute('y1'));
                dragOffset.x = startPoint.x - x1;
                dragOffset.y = startPoint.y - y1;
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(elementFromPoint.getAttribute('x'));
                const y = parseFloat(elementFromPoint.getAttribute('y'));
                dragOffset.x = startPoint.x - x;
                dragOffset.y = startPoint.y - y;
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(elementFromPoint.getAttribute('cx'));
                const cy = parseFloat(elementFromPoint.getAttribute('cy'));
                dragOffset.x = startPoint.x - cx;
                dragOffset.y = startPoint.y - cy;
            }
        }
        return;
    }

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        currentRect.setAttribute('width', lineWidth);
        currentRect.setAttribute('height', lineWidth);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        currentEllipse.setAttribute('rx', minRadius);
        currentEllipse.setAttribute('ry', minRadius);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'rotate' && isRotating && selectedElement) {
        const currentAngle = calculateAngle(elementCenter, currentPoint);
        const angleDelta = currentAngle - rotationStartAngle;
        const currentRotation = getCurrentRotation(selectedElement);
        const newRotation = currentRotation + (angleDelta * 180 / Math.PI);
        
        // Remove existing rotate transform and add new one
        let transform = initialTransform.replace(/rotate\([^)]*\)/g, '').trim();
        const newRotateTransform = `rotate(${newRotation} ${elementCenter.x} ${elementCenter.y})`;
        
        if (transform) {
            transform = `${transform} ${newRotateTransform}`;
        } else {
            transform = newRotateTransform;
        }
        
        selectedElement.setAttribute('transform', transform);
        return;
    }

    if (currentOperation === 'move' && isDragging && selectedElement) {
        if (selectedElement.tagName === 'line') {
            const x1 = parseFloat(selectedElement.getAttribute('x1'));
            const y1 = parseFloat(selectedElement.getAttribute('y1'));
            const x2 = parseFloat(selectedElement.getAttribute('x2'));
            const y2 = parseFloat(selectedElement.getAttribute('y2'));
            
            const deltaX = currentPoint.x - dragOffset.x - x1;
            const deltaY = currentPoint.y - dragOffset.y - y1;
            
            selectedElement.setAttribute('x1', x1 + deltaX);
            selectedElement.setAttribute('y1', y1 + deltaY);
            selectedElement.setAttribute('x2', x2 + deltaX);
            selectedElement.setAttribute('y2', y2 + deltaY);
        } else if (selectedElement.tagName === 'rect') {
            const newX = currentPoint.x - dragOffset.x;
            const newY = currentPoint.y - dragOffset.y;
            selectedElement.setAttribute('x', newX);
            selectedElement.setAttribute('y', newY);
        } else if (selectedElement.tagName === 'ellipse') {
            const newCx = currentPoint.x - dragOffset.x;
            const newCy = currentPoint.y - dragOffset.y;
            selectedElement.setAttribute('cx', newCx);
            selectedElement.setAttribute('cy', newCy);
        }
        return;
    }

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum width and height based on line width
        const finalWidth = Math.max(width, lineWidth);
        const finalHeight = Math.max(height, lineWidth);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', finalWidth);
        currentRect.setAttribute('height', finalHeight);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        
        // Calculate natural radii
        const naturalRx = width / 2;
        const naturalRy = height / 2;
        
        // Ensure minimum radius based on line width
        const rx = Math.max(naturalRx, minRadius);
        const ry = Math.max(naturalRy, minRadius);
        
        // Calculate center position based on actual radii used
        let centerX, centerY;
        
        if (naturalRx < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.x >= startPoint.x) {
                centerX = startPoint.x + minRadius;
            } else {
                centerX = startPoint.x - minRadius;
            }
        } else {
            centerX = (startPoint.x + currentPoint.x) / 2;
        }
        
        if (naturalRy < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.y >= startPoint.y) {
                centerY = startPoint.y + minRadius;
            } else {
                centerY = startPoint.y - minRadius;
            }
        } else {
            centerY = (startPoint.y + currentPoint.y) / 2;
        }
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (currentOperation === 'rotate' && isRotating) {
        isRotating = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseup
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseup
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (currentOperation === 'rotate' && isRotating) {
        isRotating = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseleave
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseleave
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});
```
  
  





			  
			  

### task-14
				
#### 1st Attempt ❌
        
*Description:*
Perform move and rotate operations on a shape in any sequence, ensuring that each operation builds on the previous one.
        

*Screenshot:*
![screenshot-task-14-0](./task-14-1.png)

        
    
*Request (11263 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\nlet isDragging = false;\nlet selectedElement = null;\nlet dragOffset = { x: 0, y: 0 };\nlet isRotating = false;\nlet rotationStartAngle = 0;\nlet elementCenter = { x: 0, y: 0 };\nlet initialTransform = '';\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Helper function to get element center\nfunction getElementCenter(element) {\n    if (element.tagName === 'line') {\n        const x1 = parseFloat(element.getAttribute('x1'));\n        const y1 = parseFloat(element.getAttribute('y1'));\n        const x2 = parseFloat(element.getAttribute('x2'));\n        const y2 = parseFloat(element.getAttribute('y2'));\n        return {\n            x: (x1 + x2) / 2,\n            y: (y1 + y2) / 2\n        };\n    } else if (element.tagName === 'rect') {\n        const x = parseFloat(element.getAttribute('x'));\n        const y = parseFloat(element.getAttribute('y'));\n        const width = parseFloat(element.getAttribute('width'));\n        const height = parseFloat(element.getAttribute('height'));\n        return {\n            x: x + width / 2,\n            y: y + height / 2\n        };\n    } else if (element.tagName === 'ellipse') {\n        const cx = parseFloat(element.getAttribute('cx'));\n        const cy = parseFloat(element.getAttribute('cy'));\n        return {\n            x: cx,\n            y: cy\n        };\n    }\n    return { x: 0, y: 0 };\n}\n\n// Helper function to calculate angle between two points\nfunction calculateAngle(center, point) {\n    return Math.atan2(point.y - center.y, point.x - center.x);\n}\n\n// Helper function to get current rotation from transform\nfunction getCurrentRotation(element) {\n    const transform = element.getAttribute('transform') || '';\n    const rotateMatch = transform.match(/rotate\\(([^)]+)\\)/);\n    if (rotateMatch) {\n        const values = rotateMatch[1].split(/[\\s,]+/);\n        return parseFloat(values[0]) || 0;\n    }\n    return 0;\n}\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'rotate') {\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            selectedElement = elementFromPoint;\n            isRotating = true;\n            elementCenter = getElementCenter(elementFromPoint);\n            rotationStartAngle = calculateAngle(elementCenter, startPoint);\n            initialTransform = elementFromPoint.getAttribute('transform') || '';\n        }\n        return;\n    }\n\n    if (currentOperation === 'move') {\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            selectedElement = elementFromPoint;\n            isDragging = true;\n            \n            // Calculate offset for different element types\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(elementFromPoint.getAttribute('x1'));\n                const y1 = parseFloat(elementFromPoint.getAttribute('y1'));\n                dragOffset.x = startPoint.x - x1;\n                dragOffset.y = startPoint.y - y1;\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(elementFromPoint.getAttribute('x'));\n                const y = parseFloat(elementFromPoint.getAttribute('y'));\n                dragOffset.x = startPoint.x - x;\n                dragOffset.y = startPoint.y - y;\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(elementFromPoint.getAttribute('cx'));\n                const cy = parseFloat(elementFromPoint.getAttribute('cy'));\n                dragOffset.x = startPoint.x - cx;\n                dragOffset.y = startPoint.y - cy;\n            }\n        }\n        return;\n    }\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        currentRect.setAttribute('width', lineWidth);\n        currentRect.setAttribute('height', lineWidth);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        currentEllipse.setAttribute('rx', minRadius);\n        currentEllipse.setAttribute('ry', minRadius);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'rotate' && isRotating && selectedElement) {\n        const currentAngle = calculateAngle(elementCenter, currentPoint);\n        const angleDelta = currentAngle - rotationStartAngle;\n        const currentRotation = getCurrentRotation(selectedElement);\n        const newRotation = currentRotation + (angleDelta * 180 / Math.PI);\n        \n        // Remove existing rotate transform and add new one\n        let transform = initialTransform.replace(/rotate\\([^)]*\\)/g, '').trim();\n        const newRotateTransform = `rotate(${newRotation} ${elementCenter.x} ${elementCenter.y})`;\n        \n        if (transform) {\n            transform = `${transform} ${newRotateTransform}`;\n        } else {\n            transform = newRotateTransform;\n        }\n        \n        selectedElement.setAttribute('transform', transform);\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging && selectedElement) {\n        if (selectedElement.tagName === 'line') {\n            const x1 = parseFloat(selectedElement.getAttribute('x1'));\n            const y1 = parseFloat(selectedElement.getAttribute('y1'));\n            const x2 = parseFloat(selectedElement.getAttribute('x2'));\n            const y2 = parseFloat(selectedElement.getAttribute('y2'));\n            \n            const deltaX = currentPoint.x - dragOffset.x - x1;\n            const deltaY = currentPoint.y - dragOffset.y - y1;\n            \n            selectedElement.setAttribute('x1', x1 + deltaX);\n            selectedElement.setAttribute('y1', y1 + deltaY);\n            selectedElement.setAttribute('x2', x2 + deltaX);\n            selectedElement.setAttribute('y2', y2 + deltaY);\n        } else if (selectedElement.tagName === 'rect') {\n            const newX = currentPoint.x - dragOffset.x;\n            const newY = currentPoint.y - dragOffset.y;\n            selectedElement.setAttribute('x', newX);\n            selectedElement.setAttribute('y', newY);\n        } else if (selectedElement.tagName === 'ellipse') {\n            const newCx = currentPoint.x - dragOffset.x;\n            const newCy = currentPoint.y - dragOffset.y;\n            selectedElement.setAttribute('cx', newCx);\n            selectedElement.setAttribute('cy', newCy);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum width and height based on line width\n        const finalWidth = Math.max(width, lineWidth);\n        const finalHeight = Math.max(height, lineWidth);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', finalWidth);\n        currentRect.setAttribute('height', finalHeight);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        \n        // Calculate natural radii\n        const naturalRx = width / 2;\n        const naturalRy = height / 2;\n        \n        // Ensure minimum radius based on line width\n        const rx = Math.max(naturalRx, minRadius);\n        const ry = Math.max(naturalRy, minRadius);\n        \n        // Calculate center position based on actual radii used\n        let centerX, centerY;\n        \n        if (naturalRx < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.x >= startPoint.x) {\n                centerX = startPoint.x + minRadius;\n            } else {\n                centerX = startPoint.x - minRadius;\n            }\n        } else {\n            centerX = (startPoint.x + currentPoint.x) / 2;\n        }\n        \n        if (naturalRy < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.y >= startPoint.y) {\n                centerY = startPoint.y + minRadius;\n            } else {\n                centerY = startPoint.y - minRadius;\n            }\n        } else {\n            centerY = (startPoint.y + currentPoint.y) / 2;\n        }\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (currentOperation === 'rotate' && isRotating) {\n        isRotating = false;\n        selectedElement = null;\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging) {\n        isDragging = false;\n        selectedElement = null;\n        dragOffset = { x: 0, y: 0 };\n        return;\n    }\n\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseup for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseup\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseup\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (currentOperation === 'rotate' && isRotating) {\n        isRotating = false;\n        selectedElement = null;\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging) {\n        isDragging = false;\n        selectedElement = null;\n        dragOffset = { x: 0, y: 0 };\n        return;\n    }\n\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseleave for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseleave\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseleave\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "Perform move and rotate operations on a shape in any sequence, ensuring that each operation builds on the previous one."
}
```
        
        
*Response (6650 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;
let isDragging = false;
let selectedElement = null;
let dragOffset = { x: 0, y: 0 };
let isRotating = false;
let rotationStartAngle = 0;
let elementCenter = { x: 0, y: 0 };

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Helper function to get element center
function getElementCenter(element) {
    if (element.tagName === 'line') {
        const x1 = parseFloat(element.getAttribute('x1'));
        const y1 = parseFloat(element.getAttribute('y1'));
        const x2 = parseFloat(element.getAttribute('x2'));
        const y2 = parseFloat(element.getAttribute('y2'));
        return {
            x: (x1 + x2) / 2,
            y: (y1 + y2) / 2
        };
    } else if (element.tagName === 'rect') {
        const x = parseFloat(element.getAttribute('x'));
        const y = parseFloat(element.getAttribute('y'));
        const width = parseFloat(element.getAttribute('width'));
        const height = parseFloat(element.getAttribute('height'));
        return {
            x: x + width / 2,
            y: y + height / 2
        };
    } else if (element.tagName === 'ellipse') {
        const cx = parseFloat(element.getAttribute('cx'));
        const cy = parseFloat(element.getAttribute('cy'));
        return {
            x: cx,
            y: cy
        };
    }
    return { x: 0, y: 0 };
}

// Helper function to calculate angle between two points
function calculateAngle(center, point) {
    return Math.atan2(point.y - center.y, point.x - center.x);
}

// Helper function to get current rotation from transform
function getCurrentRotation(element) {
    const transform = element.getAttribute('transform') || '';
    const rotateMatch = transform.match(/rotate\(([^)]+)\)/);
    if (rotateMatch) {
        const values = rotateMatch[1].split(/[\s,]+/);
        return parseFloat(values[0]) || 0;
    }
    return 0;
}

// Helper function to get current translate from transform
function getCurrentTranslate(element) {
    const transform = element.getAttribute('transform') || '';
    const translateMatch = transform.match(/translate\(([^)]+)\)/);
    if (translateMatch) {
        const values = translateMatch[1].split(/[\s,]+/);
        return {
            x: parseFloat(values[0]) || 0,
            y: parseFloat(values[1]) || 0
        };
    }
    return { x: 0, y: 0 };
}

// Helper function to update transform
function updateTransform(element, translate, rotation, center) {
    let transform = '';
    
    if (translate.x !== 0 || translate.y !== 0) {
        transform += `translate(${translate.x}, ${translate.y})`;
    }
    
    if (rotation !== 0) {
        if (transform) transform += ' ';
        transform += `rotate(${rotation} ${center.x} ${center.y})`;
    }
    
    element.setAttribute('transform', transform || '');
}

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'rotate') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isRotating = true;
            elementCenter = getElementCenter(elementFromPoint);
            rotationStartAngle = calculateAngle(elementCenter, startPoint);
        }
        return;
    }

    if (currentOperation === 'move') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isDragging = true;
            
            // Calculate offset for different element types
            const currentTranslate = getCurrentTranslate(elementFromPoint);
            
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(elementFromPoint.getAttribute('x1'));
                const y1 = parseFloat(elementFromPoint.getAttribute('y1'));
                dragOffset.x = startPoint.x - (x1 + currentTranslate.x);
                dragOffset.y = startPoint.y - (y1 + currentTranslate.y);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(elementFromPoint.getAttribute('x'));
                const y = parseFloat(elementFromPoint.getAttribute('y'));
                dragOffset.x = startPoint.x - (x + currentTranslate.x);
                dragOffset.y = startPoint.y - (y + currentTranslate.y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(elementFromPoint.getAttribute('cx'));
                const cy = parseFloat(elementFromPoint.getAttribute('cy'));
                dragOffset.x = startPoint.x - (cx + currentTranslate.x);
                dragOffset.y = startPoint.y - (cy + currentTranslate.y);
            }
        }
        return;
    }

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        currentRect.setAttribute('width', lineWidth);
        currentRect.setAttribute('height', lineWidth);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        currentEllipse.setAttribute('rx', minRadius);
        currentEllipse.setAttribute('ry', minRadius);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'rotate' && isRotating && selectedElement) {
        const currentAngle = calculateAngle(elementCenter, currentPoint);
        const angleDelta = currentAngle - rotationStartAngle;
        const currentRotation = getCurrentRotation(selectedElement);
        const newRotation = currentRotation + (angleDelta * 180 / Math.PI);
        const currentTranslate = getCurrentTranslate(selectedElement);
        
        updateTransform(selectedElement, currentTranslate, newRotation, elementCenter);
        return;
    }

    if (currentOperation === 'move' && isDragging && selectedElement) {
        const currentRotation = getCurrentRotation(selectedElement);
        const center = getElementCenter(selectedElement);
        
        const newTranslateX = currentPoint.x - dragOffset.x;
        const newTranslateY = currentPoint.y - dragOffset.y;
        
        if (selectedElement.tagName === 'line') {
            const x1 = parseFloat(selectedElement.getAttribute('x1'));
            const y1 = parseFloat(selectedElement.getAttribute('y1'));
            
            const deltaX = newTranslateX - x1;
            const deltaY = newTranslateY - y1;
            
            updateTransform(selectedElement, { x: deltaX, y: deltaY }, currentRotation, center);
        } else if (selectedElement.tagName === 'rect') {
            const x = parseFloat(selectedElement.getAttribute('x'));
            const y = parseFloat(selectedElement.getAttribute('y'));
            
            const deltaX = newTranslateX - x;
            const deltaY = newTranslateY - y;
            
            updateTransform(selectedElement, { x: deltaX, y: deltaY }, currentRotation, center);
        } else if (selectedElement.tagName === 'ellipse') {
            const cx = parseFloat(selectedElement.getAttribute('cx'));
            const cy = parseFloat(selectedElement.getAttribute('cy'));
            
            const deltaX = newTranslateX - cx;
            const deltaY = newTranslateY - cy;
            
            updateTransform(selectedElement, { x: deltaX, y: deltaY }, currentRotation, center);
        }
        return;
    }

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum width and height based on line width
        const finalWidth = Math.max(width, lineWidth);
        const finalHeight = Math.max(height, lineWidth);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', finalWidth);
        currentRect.setAttribute('height', finalHeight);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        
        // Calculate natural radii
        const naturalRx = width / 2;
        const naturalRy = height / 2;
        
        // Ensure minimum radius based on line width
        const rx = Math.max(naturalRx, minRadius);
        const ry = Math.max(naturalRy, minRadius);
        
        // Calculate center position based on actual radii used
        let centerX, centerY;
        
        if (naturalRx < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.x >= startPoint.x) {
                centerX = startPoint.x + minRadius;
            } else {
                centerX = startPoint.x - minRadius;
            }
        } else {
            centerX = (startPoint.x + currentPoint.x) / 2;
        }
        
        if (naturalRy < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.y >= startPoint.y) {
                centerY = startPoint.y + minRadius;
            } else {
                centerY = startPoint.y - minRadius;
            }
        } else {
            centerY = (startPoint.y + currentPoint.y) / 2;
        }
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (currentOperation === 'rotate' && isRotating) {
        isRotating = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseup
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseup
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (currentOperation === 'rotate' && isRotating) {
        isRotating = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseleave
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseleave
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/draw@0.0.1 test
> npx @web-bench/test-util 14
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec 
Running 49 tests using 6 workers
  1) [chromium] › test/task-14.spec.js:22:1 › combined transforms to rect | move-rotate ────────────
    Error: expect(received).toMatchObject(expected)
    - Expected  - 4
    + Received  + 4
      Object {
    -   "height": 50,
    -   "left": 100,
    -   "top": 154,
    -   "width": 50,
    +   "height": 67.08203125,
    +   "left": 91.45897674560547,
    +   "top": 145.458984375,
    +   "width": 67.08203887939453,
      }
      46 |   const offsetCanvas = await getOffsetByLocator(canvas)
      47 |   const offset = await getOffsetByLocator(shape)
    > 48 |   await expect(offset).toMatchObject({
         |                        ^
      49 |     left: 100 + offsetCanvas.left,
      50 |     top: 100 + offsetCanvas.top,
      51 |     width: 50,
        at ./task-14.spec.js:48:24
    Error Context: test-results/task-14-combined-transforms-to-rect-move-rotate-chromium/error-context.md
  1 failed
    [chromium] › test/task-14.spec.js:22:1 › combined transforms to rect | move-rotate ─────────────
  48 passed (3.2s)



#### 2nd Attempt ✅
        
*Description:*
Perform move and rotate operations on a shape in any sequence, ensuring that each operation builds on the previous one.
        

*Screenshot:*
![screenshot-task-14-1](./task-14-2.png)

        
    
*Request (12105 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\nlet isDragging = false;\nlet selectedElement = null;\nlet dragOffset = { x: 0, y: 0 };\nlet isRotating = false;\nlet rotationStartAngle = 0;\nlet elementCenter = { x: 0, y: 0 };\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Helper function to get element center\nfunction getElementCenter(element) {\n    if (element.tagName === 'line') {\n        const x1 = parseFloat(element.getAttribute('x1'));\n        const y1 = parseFloat(element.getAttribute('y1'));\n        const x2 = parseFloat(element.getAttribute('x2'));\n        const y2 = parseFloat(element.getAttribute('y2'));\n        return {\n            x: (x1 + x2) / 2,\n            y: (y1 + y2) / 2\n        };\n    } else if (element.tagName === 'rect') {\n        const x = parseFloat(element.getAttribute('x'));\n        const y = parseFloat(element.getAttribute('y'));\n        const width = parseFloat(element.getAttribute('width'));\n        const height = parseFloat(element.getAttribute('height'));\n        return {\n            x: x + width / 2,\n            y: y + height / 2\n        };\n    } else if (element.tagName === 'ellipse') {\n        const cx = parseFloat(element.getAttribute('cx'));\n        const cy = parseFloat(element.getAttribute('cy'));\n        return {\n            x: cx,\n            y: cy\n        };\n    }\n    return { x: 0, y: 0 };\n}\n\n// Helper function to calculate angle between two points\nfunction calculateAngle(center, point) {\n    return Math.atan2(point.y - center.y, point.x - center.x);\n}\n\n// Helper function to get current rotation from transform\nfunction getCurrentRotation(element) {\n    const transform = element.getAttribute('transform') || '';\n    const rotateMatch = transform.match(/rotate\\(([^)]+)\\)/);\n    if (rotateMatch) {\n        const values = rotateMatch[1].split(/[\\s,]+/);\n        return parseFloat(values[0]) || 0;\n    }\n    return 0;\n}\n\n// Helper function to get current translate from transform\nfunction getCurrentTranslate(element) {\n    const transform = element.getAttribute('transform') || '';\n    const translateMatch = transform.match(/translate\\(([^)]+)\\)/);\n    if (translateMatch) {\n        const values = translateMatch[1].split(/[\\s,]+/);\n        return {\n            x: parseFloat(values[0]) || 0,\n            y: parseFloat(values[1]) || 0\n        };\n    }\n    return { x: 0, y: 0 };\n}\n\n// Helper function to update transform\nfunction updateTransform(element, translate, rotation, center) {\n    let transform = '';\n    \n    if (translate.x !== 0 || translate.y !== 0) {\n        transform += `translate(${translate.x}, ${translate.y})`;\n    }\n    \n    if (rotation !== 0) {\n        if (transform) transform += ' ';\n        transform += `rotate(${rotation} ${center.x} ${center.y})`;\n    }\n    \n    element.setAttribute('transform', transform || '');\n}\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'rotate') {\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            selectedElement = elementFromPoint;\n            isRotating = true;\n            elementCenter = getElementCenter(elementFromPoint);\n            rotationStartAngle = calculateAngle(elementCenter, startPoint);\n        }\n        return;\n    }\n\n    if (currentOperation === 'move') {\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            selectedElement = elementFromPoint;\n            isDragging = true;\n            \n            // Calculate offset for different element types\n            const currentTranslate = getCurrentTranslate(elementFromPoint);\n            \n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(elementFromPoint.getAttribute('x1'));\n                const y1 = parseFloat(elementFromPoint.getAttribute('y1'));\n                dragOffset.x = startPoint.x - (x1 + currentTranslate.x);\n                dragOffset.y = startPoint.y - (y1 + currentTranslate.y);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(elementFromPoint.getAttribute('x'));\n                const y = parseFloat(elementFromPoint.getAttribute('y'));\n                dragOffset.x = startPoint.x - (x + currentTranslate.x);\n                dragOffset.y = startPoint.y - (y + currentTranslate.y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(elementFromPoint.getAttribute('cx'));\n                const cy = parseFloat(elementFromPoint.getAttribute('cy'));\n                dragOffset.x = startPoint.x - (cx + currentTranslate.x);\n                dragOffset.y = startPoint.y - (cy + currentTranslate.y);\n            }\n        }\n        return;\n    }\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        currentRect.setAttribute('width', lineWidth);\n        currentRect.setAttribute('height', lineWidth);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        currentEllipse.setAttribute('rx', minRadius);\n        currentEllipse.setAttribute('ry', minRadius);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'rotate' && isRotating && selectedElement) {\n        const currentAngle = calculateAngle(elementCenter, currentPoint);\n        const angleDelta = currentAngle - rotationStartAngle;\n        const currentRotation = getCurrentRotation(selectedElement);\n        const newRotation = currentRotation + (angleDelta * 180 / Math.PI);\n        const currentTranslate = getCurrentTranslate(selectedElement);\n        \n        updateTransform(selectedElement, currentTranslate, newRotation, elementCenter);\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging && selectedElement) {\n        const currentRotation = getCurrentRotation(selectedElement);\n        const center = getElementCenter(selectedElement);\n        \n        const newTranslateX = currentPoint.x - dragOffset.x;\n        const newTranslateY = currentPoint.y - dragOffset.y;\n        \n        if (selectedElement.tagName === 'line') {\n            const x1 = parseFloat(selectedElement.getAttribute('x1'));\n            const y1 = parseFloat(selectedElement.getAttribute('y1'));\n            \n            const deltaX = newTranslateX - x1;\n            const deltaY = newTranslateY - y1;\n            \n            updateTransform(selectedElement, { x: deltaX, y: deltaY }, currentRotation, center);\n        } else if (selectedElement.tagName === 'rect') {\n            const x = parseFloat(selectedElement.getAttribute('x'));\n            const y = parseFloat(selectedElement.getAttribute('y'));\n            \n            const deltaX = newTranslateX - x;\n            const deltaY = newTranslateY - y;\n            \n            updateTransform(selectedElement, { x: deltaX, y: deltaY }, currentRotation, center);\n        } else if (selectedElement.tagName === 'ellipse') {\n            const cx = parseFloat(selectedElement.getAttribute('cx'));\n            const cy = parseFloat(selectedElement.getAttribute('cy'));\n            \n            const deltaX = newTranslateX - cx;\n            const deltaY = newTranslateY - cy;\n            \n            updateTransform(selectedElement, { x: deltaX, y: deltaY }, currentRotation, center);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum width and height based on line width\n        const finalWidth = Math.max(width, lineWidth);\n        const finalHeight = Math.max(height, lineWidth);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', finalWidth);\n        currentRect.setAttribute('height', finalHeight);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        \n        // Calculate natural radii\n        const naturalRx = width / 2;\n        const naturalRy = height / 2;\n        \n        // Ensure minimum radius based on line width\n        const rx = Math.max(naturalRx, minRadius);\n        const ry = Math.max(naturalRy, minRadius);\n        \n        // Calculate center position based on actual radii used\n        let centerX, centerY;\n        \n        if (naturalRx < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.x >= startPoint.x) {\n                centerX = startPoint.x + minRadius;\n            } else {\n                centerX = startPoint.x - minRadius;\n            }\n        } else {\n            centerX = (startPoint.x + currentPoint.x) / 2;\n        }\n        \n        if (naturalRy < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.y >= startPoint.y) {\n                centerY = startPoint.y + minRadius;\n            } else {\n                centerY = startPoint.y - minRadius;\n            }\n        } else {\n            centerY = (startPoint.y + currentPoint.y) / 2;\n        }\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (currentOperation === 'rotate' && isRotating) {\n        isRotating = false;\n        selectedElement = null;\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging) {\n        isDragging = false;\n        selectedElement = null;\n        dragOffset = { x: 0, y: 0 };\n        return;\n    }\n\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseup for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseup\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseup\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (currentOperation === 'rotate' && isRotating) {\n        isRotating = false;\n        selectedElement = null;\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging) {\n        isDragging = false;\n        selectedElement = null;\n        dragOffset = { x: 0, y: 0 };\n        return;\n    }\n\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseleave for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseleave\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseleave\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "Perform move and rotate operations on a shape in any sequence, ensuring that each operation builds on the previous one.",
  "error": "> @web-bench/draw@0.0.1 test\n> npx @web-bench/test-util 14\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec \nRunning 49 tests using 6 workers\n  1) [chromium] › test/task-14.spec.js:22:1 › combined transforms to rect | move-rotate ────────────\n    Error: expect(received).toMatchObject(expected)\n    - Expected  - 4\n    + Received  + 4\n      Object {\n    -   \"height\": 50,\n    -   \"left\": 100,\n    -   \"top\": 154,\n    -   \"width\": 50,\n    +   \"height\": 67.08203125,\n    +   \"left\": 91.45897674560547,\n    +   \"top\": 145.458984375,\n    +   \"width\": 67.08203887939453,\n      }\n      46 |   const offsetCanvas = await getOffsetByLocator(canvas)\n      47 |   const offset = await getOffsetByLocator(shape)\n    > 48 |   await expect(offset).toMatchObject({\n         |                        ^\n      49 |     left: 100 + offsetCanvas.left,\n      50 |     top: 100 + offsetCanvas.top,\n      51 |     width: 50,\n        at ./task-14.spec.js:48:24\n    Error Context: test-results/task-14-combined-transforms-to-rect-move-rotate-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-14.spec.js:22:1 › combined transforms to rect | move-rotate ─────────────\n  48 passed (3.2s)"
}
```
        
        
*Response (10071 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="index.scss">
</head>
<body>
    <div class="root">
        <div class="toolkit">
            <div class="shape">
                <label class="line">
                    <input type="radio" name="operation" value="line">
                </label>
                <label class="rect">
                    <input type="radio" name="operation" value="rect">
                </label>
                <label class="ellipse">
                    <input type="radio" name="operation" value="ellipse">
                </label>
            </div>
            <div class="prop">
                <input type="range" class="line-width" min="1" max="21" value="9">
                <input type="color" class="color" value="#000000">
            </div>
            <div class="operation">
                <label class="move">
                    <input type="radio" name="operation" value="move">
                </label>
                <label class="rotate">
                    <input type="radio" name="operation" value="rotate">
                </label>
                <label class="zoom">
                    <input type="radio" name="operation" value="zoom">
                </label>
                <label class="copy">
                    <input type="radio" name="operation" value="copy">
                </label>
                <label class="delete">
                    <input type="radio" name="operation" value="delete">
                </label>
                <label class="fill">
                    <input type="radio" name="operation" value="fill">
                </label>
            </div>
        </div>
        <svg class="canvas"></svg>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;
let isDragging = false;
let selectedElement = null;
let dragOffset = { x: 0, y: 0 };
let isRotating = false;
let rotationStartAngle = 0;
let elementCenter = { x: 0, y: 0 };

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Helper function to get element original center (without transforms)
function getElementOriginalCenter(element) {
    if (element.tagName === 'line') {
        const x1 = parseFloat(element.getAttribute('x1'));
        const y1 = parseFloat(element.getAttribute('y1'));
        const x2 = parseFloat(element.getAttribute('x2'));
        const y2 = parseFloat(element.getAttribute('y2'));
        return {
            x: (x1 + x2) / 2,
            y: (y1 + y2) / 2
        };
    } else if (element.tagName === 'rect') {
        const x = parseFloat(element.getAttribute('x'));
        const y = parseFloat(element.getAttribute('y'));
        const width = parseFloat(element.getAttribute('width'));
        const height = parseFloat(element.getAttribute('height'));
        return {
            x: x + width / 2,
            y: y + height / 2
        };
    } else if (element.tagName === 'ellipse') {
        const cx = parseFloat(element.getAttribute('cx'));
        const cy = parseFloat(element.getAttribute('cy'));
        return {
            x: cx,
            y: cy
        };
    }
    return { x: 0, y: 0 };
}

// Helper function to get actual center considering transforms
function getElementActualCenter(element) {
    const originalCenter = getElementOriginalCenter(element);
    const translate = getCurrentTranslate(element);
    
    return {
        x: originalCenter.x + translate.x,
        y: originalCenter.y + translate.y
    };
}

// Helper function to calculate angle between two points
function calculateAngle(center, point) {
    return Math.atan2(point.y - center.y, point.x - center.x);
}

// Helper function to get current rotation from transform
function getCurrentRotation(element) {
    const transform = element.getAttribute('transform') || '';
    const rotateMatch = transform.match(/rotate\(([^)]+)\)/);
    if (rotateMatch) {
        const values = rotateMatch[1].split(/[\s,]+/);
        return parseFloat(values[0]) || 0;
    }
    return 0;
}

// Helper function to get current translate from transform
function getCurrentTranslate(element) {
    const transform = element.getAttribute('transform') || '';
    const translateMatch = transform.match(/translate\(([^)]+)\)/);
    if (translateMatch) {
        const values = translateMatch[1].split(/[\s,]+/);
        return {
            x: parseFloat(values[0]) || 0,
            y: parseFloat(values[1]) || 0
        };
    }
    return { x: 0, y: 0 };
}

// Helper function to update transform
function updateTransform(element, translate, rotation, center) {
    let transform = '';
    
    if (translate.x !== 0 || translate.y !== 0) {
        transform += `translate(${translate.x}, ${translate.y})`;
    }
    
    if (rotation !== 0) {
        if (transform) transform += ' ';
        transform += `rotate(${rotation} ${center.x} ${center.y})`;
    }
    
    element.setAttribute('transform', transform || '');
}

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'rotate') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isRotating = true;
            // Use the actual center considering transforms for rotation
            elementCenter = getElementActualCenter(elementFromPoint);
            rotationStartAngle = calculateAngle(elementCenter, startPoint);
        }
        return;
    }

    if (currentOperation === 'move') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isDragging = true;
            
            // Calculate offset based on actual position with transforms
            const actualCenter = getElementActualCenter(elementFromPoint);
            dragOffset.x = startPoint.x - actualCenter.x;
            dragOffset.y = startPoint.y - actualCenter.y;
        }
        return;
    }

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        currentRect.setAttribute('width', lineWidth);
        currentRect.setAttribute('height', lineWidth);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        currentEllipse.setAttribute('rx', minRadius);
        currentEllipse.setAttribute('ry', minRadius);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'rotate' && isRotating && selectedElement) {
        const currentAngle = calculateAngle(elementCenter, currentPoint);
        const angleDelta = currentAngle - rotationStartAngle;
        const currentRotation = getCurrentRotation(selectedElement);
        const newRotation = currentRotation + (angleDelta * 180 / Math.PI);
        const currentTranslate = getCurrentTranslate(selectedElement);
        const originalCenter = getElementOriginalCenter(selectedElement);
        
        updateTransform(selectedElement, currentTranslate, newRotation, originalCenter);
        return;
    }

    if (currentOperation === 'move' && isDragging && selectedElement) {
        const currentRotation = getCurrentRotation(selectedElement);
        const originalCenter = getElementOriginalCenter(selectedElement);
        
        // Calculate new center position
        const newCenterX = currentPoint.x - dragOffset.x;
        const newCenterY = currentPoint.y - dragOffset.y;
        
        // Calculate translation needed to move the center to the new position
        const newTranslate = {
            x: newCenterX - originalCenter.x,
            y: newCenterY - originalCenter.y
        };
        
        updateTransform(selectedElement, newTranslate, currentRotation, originalCenter);
        return;
    }

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum width and height based on line width
        const finalWidth = Math.max(width, lineWidth);
        const finalHeight = Math.max(height, lineWidth);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', finalWidth);
        currentRect.setAttribute('height', finalHeight);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        
        // Calculate natural radii
        const naturalRx = width / 2;
        const naturalRy = height / 2;
        
        // Ensure minimum radius based on line width
        const rx = Math.max(naturalRx, minRadius);
        const ry = Math.max(naturalRy, minRadius);
        
        // Calculate center position based on actual radii used
        let centerX, centerY;
        
        if (naturalRx < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.x >= startPoint.x) {
                centerX = startPoint.x + minRadius;
            } else {
                centerX = startPoint.x - minRadius;
            }
        } else {
            centerX = (startPoint.x + currentPoint.x) / 2;
        }
        
        if (naturalRy < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.y >= startPoint.y) {
                centerY = startPoint.y + minRadius;
            } else {
                centerY = startPoint.y - minRadius;
            }
        } else {
            centerY = (startPoint.y + currentPoint.y) / 2;
        }
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (currentOperation === 'rotate' && isRotating) {
        isRotating = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseup
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseup
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (currentOperation === 'rotate' && isRotating) {
        isRotating = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseleave
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseleave
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});
```
  
  

```scss
index.scss
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

.root {
    width: 100vw;
    height: 100vh;
    display: flex;
    flex-direction: column;
}

.toolkit {
    display: flex;
    width: 100%;
}

.canvas {
    flex: 1;
    width: 100%;
}

.shape {
    width: calc(3 * 1rem);
    min-width: calc(3 * 1rem);
    display: flex;
    flex-direction: column;
}

.shape label {
    flex: 1;
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.shape input[type="radio"] {
    width: 0;
    height: 0;
}

.shape .line {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');
}

.shape .rect {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.shape .ellipse {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');
}

.prop {
    flex: 1;
    display: flex;
    align-items: center;
    gap: 1rem;
    padding: 0 1rem;
}

.operation {
    width: calc(6 * 1rem);
    min-width: calc(6 * 1rem);
    display: grid;
    grid-template-columns: 1fr 1fr;
    grid-template-rows: 1fr 1fr 1fr;
}

.operation label {
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.operation input[type="radio"] {
    width: 0;
    height: 0;
}

.operation .move {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');
}

.operation .rotate {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');
}

.operation .zoom {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .copy {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.operation .delete {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .fill {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');
}

.line-width {
    flex: 1;
}

.color {
    width: 3rem;
    height: 2rem;
}
```
  
  





			  
			  

### task-15
				
#### 1st Attempt ❌
        
*Description:*
After label zoom clicked, drag and zoom any shape in the canvas according the distance between mouse position and its center. Zoom the shape around its center.
        

*Screenshot:*
![screenshot-task-15-0](./task-15-1.png)

        
    
*Request (11159 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\nlet isDragging = false;\nlet selectedElement = null;\nlet dragOffset = { x: 0, y: 0 };\nlet isRotating = false;\nlet rotationStartAngle = 0;\nlet elementCenter = { x: 0, y: 0 };\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Helper function to get element original center (without transforms)\nfunction getElementOriginalCenter(element) {\n    if (element.tagName === 'line') {\n        const x1 = parseFloat(element.getAttribute('x1'));\n        const y1 = parseFloat(element.getAttribute('y1'));\n        const x2 = parseFloat(element.getAttribute('x2'));\n        const y2 = parseFloat(element.getAttribute('y2'));\n        return {\n            x: (x1 + x2) / 2,\n            y: (y1 + y2) / 2\n        };\n    } else if (element.tagName === 'rect') {\n        const x = parseFloat(element.getAttribute('x'));\n        const y = parseFloat(element.getAttribute('y'));\n        const width = parseFloat(element.getAttribute('width'));\n        const height = parseFloat(element.getAttribute('height'));\n        return {\n            x: x + width / 2,\n            y: y + height / 2\n        };\n    } else if (element.tagName === 'ellipse') {\n        const cx = parseFloat(element.getAttribute('cx'));\n        const cy = parseFloat(element.getAttribute('cy'));\n        return {\n            x: cx,\n            y: cy\n        };\n    }\n    return { x: 0, y: 0 };\n}\n\n// Helper function to get actual center considering transforms\nfunction getElementActualCenter(element) {\n    const originalCenter = getElementOriginalCenter(element);\n    const translate = getCurrentTranslate(element);\n    \n    return {\n        x: originalCenter.x + translate.x,\n        y: originalCenter.y + translate.y\n    };\n}\n\n// Helper function to calculate angle between two points\nfunction calculateAngle(center, point) {\n    return Math.atan2(point.y - center.y, point.x - center.x);\n}\n\n// Helper function to get current rotation from transform\nfunction getCurrentRotation(element) {\n    const transform = element.getAttribute('transform') || '';\n    const rotateMatch = transform.match(/rotate\\(([^)]+)\\)/);\n    if (rotateMatch) {\n        const values = rotateMatch[1].split(/[\\s,]+/);\n        return parseFloat(values[0]) || 0;\n    }\n    return 0;\n}\n\n// Helper function to get current translate from transform\nfunction getCurrentTranslate(element) {\n    const transform = element.getAttribute('transform') || '';\n    const translateMatch = transform.match(/translate\\(([^)]+)\\)/);\n    if (translateMatch) {\n        const values = translateMatch[1].split(/[\\s,]+/);\n        return {\n            x: parseFloat(values[0]) || 0,\n            y: parseFloat(values[1]) || 0\n        };\n    }\n    return { x: 0, y: 0 };\n}\n\n// Helper function to update transform\nfunction updateTransform(element, translate, rotation, center) {\n    let transform = '';\n    \n    if (translate.x !== 0 || translate.y !== 0) {\n        transform += `translate(${translate.x}, ${translate.y})`;\n    }\n    \n    if (rotation !== 0) {\n        if (transform) transform += ' ';\n        transform += `rotate(${rotation} ${center.x} ${center.y})`;\n    }\n    \n    element.setAttribute('transform', transform || '');\n}\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'rotate') {\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            selectedElement = elementFromPoint;\n            isRotating = true;\n            // Use the actual center considering transforms for rotation\n            elementCenter = getElementActualCenter(elementFromPoint);\n            rotationStartAngle = calculateAngle(elementCenter, startPoint);\n        }\n        return;\n    }\n\n    if (currentOperation === 'move') {\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            selectedElement = elementFromPoint;\n            isDragging = true;\n            \n            // Calculate offset based on actual position with transforms\n            const actualCenter = getElementActualCenter(elementFromPoint);\n            dragOffset.x = startPoint.x - actualCenter.x;\n            dragOffset.y = startPoint.y - actualCenter.y;\n        }\n        return;\n    }\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        currentRect.setAttribute('width', lineWidth);\n        currentRect.setAttribute('height', lineWidth);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        currentEllipse.setAttribute('rx', minRadius);\n        currentEllipse.setAttribute('ry', minRadius);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'rotate' && isRotating && selectedElement) {\n        const currentAngle = calculateAngle(elementCenter, currentPoint);\n        const angleDelta = currentAngle - rotationStartAngle;\n        const currentRotation = getCurrentRotation(selectedElement);\n        const newRotation = currentRotation + (angleDelta * 180 / Math.PI);\n        const currentTranslate = getCurrentTranslate(selectedElement);\n        const originalCenter = getElementOriginalCenter(selectedElement);\n        \n        updateTransform(selectedElement, currentTranslate, newRotation, originalCenter);\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging && selectedElement) {\n        const currentRotation = getCurrentRotation(selectedElement);\n        const originalCenter = getElementOriginalCenter(selectedElement);\n        \n        // Calculate new center position\n        const newCenterX = currentPoint.x - dragOffset.x;\n        const newCenterY = currentPoint.y - dragOffset.y;\n        \n        // Calculate translation needed to move the center to the new position\n        const newTranslate = {\n            x: newCenterX - originalCenter.x,\n            y: newCenterY - originalCenter.y\n        };\n        \n        updateTransform(selectedElement, newTranslate, currentRotation, originalCenter);\n        return;\n    }\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum width and height based on line width\n        const finalWidth = Math.max(width, lineWidth);\n        const finalHeight = Math.max(height, lineWidth);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', finalWidth);\n        currentRect.setAttribute('height', finalHeight);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        \n        // Calculate natural radii\n        const naturalRx = width / 2;\n        const naturalRy = height / 2;\n        \n        // Ensure minimum radius based on line width\n        const rx = Math.max(naturalRx, minRadius);\n        const ry = Math.max(naturalRy, minRadius);\n        \n        // Calculate center position based on actual radii used\n        let centerX, centerY;\n        \n        if (naturalRx < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.x >= startPoint.x) {\n                centerX = startPoint.x + minRadius;\n            } else {\n                centerX = startPoint.x - minRadius;\n            }\n        } else {\n            centerX = (startPoint.x + currentPoint.x) / 2;\n        }\n        \n        if (naturalRy < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.y >= startPoint.y) {\n                centerY = startPoint.y + minRadius;\n            } else {\n                centerY = startPoint.y - minRadius;\n            }\n        } else {\n            centerY = (startPoint.y + currentPoint.y) / 2;\n        }\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (currentOperation === 'rotate' && isRotating) {\n        isRotating = false;\n        selectedElement = null;\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging) {\n        isDragging = false;\n        selectedElement = null;\n        dragOffset = { x: 0, y: 0 };\n        return;\n    }\n\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseup for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseup\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseup\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (currentOperation === 'rotate' && isRotating) {\n        isRotating = false;\n        selectedElement = null;\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging) {\n        isDragging = false;\n        selectedElement = null;\n        dragOffset = { x: 0, y: 0 };\n        return;\n    }\n\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseleave for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseleave\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseleave\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "After label zoom clicked, drag and zoom any shape in the canvas according the distance between mouse position and its center. Zoom the shape around its center."
}
```
        
        
*Response (6928 outputTokens):*


```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;
let isDragging = false;
let selectedElement = null;
let dragOffset = { x: 0, y: 0 };
let isRotating = false;
let rotationStartAngle = 0;
let elementCenter = { x: 0, y: 0 };
let isZooming = false;
let initialDistance = 0;
let initialScale = 1;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Helper function to get element original center (without transforms)
function getElementOriginalCenter(element) {
    if (element.tagName === 'line') {
        const x1 = parseFloat(element.getAttribute('x1'));
        const y1 = parseFloat(element.getAttribute('y1'));
        const x2 = parseFloat(element.getAttribute('x2'));
        const y2 = parseFloat(element.getAttribute('y2'));
        return {
            x: (x1 + x2) / 2,
            y: (y1 + y2) / 2
        };
    } else if (element.tagName === 'rect') {
        const x = parseFloat(element.getAttribute('x'));
        const y = parseFloat(element.getAttribute('y'));
        const width = parseFloat(element.getAttribute('width'));
        const height = parseFloat(element.getAttribute('height'));
        return {
            x: x + width / 2,
            y: y + height / 2
        };
    } else if (element.tagName === 'ellipse') {
        const cx = parseFloat(element.getAttribute('cx'));
        const cy = parseFloat(element.getAttribute('cy'));
        return {
            x: cx,
            y: cy
        };
    }
    return { x: 0, y: 0 };
}

// Helper function to get actual center considering transforms
function getElementActualCenter(element) {
    const originalCenter = getElementOriginalCenter(element);
    const translate = getCurrentTranslate(element);
    
    return {
        x: originalCenter.x + translate.x,
        y: originalCenter.y + translate.y
    };
}

// Helper function to calculate angle between two points
function calculateAngle(center, point) {
    return Math.atan2(point.y - center.y, point.x - center.x);
}

// Helper function to calculate distance between two points
function calculateDistance(point1, point2) {
    const dx = point2.x - point1.x;
    const dy = point2.y - point1.y;
    return Math.sqrt(dx * dx + dy * dy);
}

// Helper function to get current rotation from transform
function getCurrentRotation(element) {
    const transform = element.getAttribute('transform') || '';
    const rotateMatch = transform.match(/rotate\(([^)]+)\)/);
    if (rotateMatch) {
        const values = rotateMatch[1].split(/[\s,]+/);
        return parseFloat(values[0]) || 0;
    }
    return 0;
}

// Helper function to get current translate from transform
function getCurrentTranslate(element) {
    const transform = element.getAttribute('transform') || '';
    const translateMatch = transform.match(/translate\(([^)]+)\)/);
    if (translateMatch) {
        const values = translateMatch[1].split(/[\s,]+/);
        return {
            x: parseFloat(values[0]) || 0,
            y: parseFloat(values[1]) || 0
        };
    }
    return { x: 0, y: 0 };
}

// Helper function to get current scale from transform
function getCurrentScale(element) {
    const transform = element.getAttribute('transform') || '';
    const scaleMatch = transform.match(/scale\(([^)]+)\)/);
    if (scaleMatch) {
        const values = scaleMatch[1].split(/[\s,]+/);
        return parseFloat(values[0]) || 1;
    }
    return 1;
}

// Helper function to update transform
function updateTransform(element, translate, rotation, scale, center) {
    let transform = '';
    
    if (translate.x !== 0 || translate.y !== 0) {
        transform += `translate(${translate.x}, ${translate.y})`;
    }
    
    if (rotation !== 0) {
        if (transform) transform += ' ';
        transform += `rotate(${rotation} ${center.x} ${center.y})`;
    }
    
    if (scale !== 1) {
        if (transform) transform += ' ';
        transform += `scale(${scale})`;
        transform += ` translate(${-center.x * (scale - 1)}, ${-center.y * (scale - 1)})`;
    }
    
    element.setAttribute('transform', transform || '');
}

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'zoom') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isZooming = true;
            elementCenter = getElementActualCenter(elementFromPoint);
            initialDistance = calculateDistance(elementCenter, startPoint);
            initialScale = getCurrentScale(elementFromPoint);
        }
        return;
    }

    if (currentOperation === 'rotate') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isRotating = true;
            // Use the actual center considering transforms for rotation
            elementCenter = getElementActualCenter(elementFromPoint);
            rotationStartAngle = calculateAngle(elementCenter, startPoint);
        }
        return;
    }

    if (currentOperation === 'move') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isDragging = true;
            
            // Calculate offset based on actual position with transforms
            const actualCenter = getElementActualCenter(elementFromPoint);
            dragOffset.x = startPoint.x - actualCenter.x;
            dragOffset.y = startPoint.y - actualCenter.y;
        }
        return;
    }

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        currentRect.setAttribute('width', lineWidth);
        currentRect.setAttribute('height', lineWidth);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        currentEllipse.setAttribute('rx', minRadius);
        currentEllipse.setAttribute('ry', minRadius);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'zoom' && isZooming && selectedElement) {
        const currentDistance = calculateDistance(elementCenter, currentPoint);
        const scaleFactor = currentDistance / initialDistance;
        const newScale = Math.max(0.1, initialScale * scaleFactor);
        
        const currentRotation = getCurrentRotation(selectedElement);
        const currentTranslate = getCurrentTranslate(selectedElement);
        const originalCenter = getElementOriginalCenter(selectedElement);
        
        updateTransform(selectedElement, currentTranslate, currentRotation, newScale, originalCenter);
        return;
    }

    if (currentOperation === 'rotate' && isRotating && selectedElement) {
        const currentAngle = calculateAngle(elementCenter, currentPoint);
        const angleDelta = currentAngle - rotationStartAngle;
        const currentRotation = getCurrentRotation(selectedElement);
        const newRotation = currentRotation + (angleDelta * 180 / Math.PI);
        const currentTranslate = getCurrentTranslate(selectedElement);
        const currentScale = getCurrentScale(selectedElement);
        const originalCenter = getElementOriginalCenter(selectedElement);
        
        updateTransform(selectedElement, currentTranslate, newRotation, currentScale, originalCenter);
        return;
    }

    if (currentOperation === 'move' && isDragging && selectedElement) {
        const currentRotation = getCurrentRotation(selectedElement);
        const currentScale = getCurrentScale(selectedElement);
        const originalCenter = getElementOriginalCenter(selectedElement);
        
        // Calculate new center position
        const newCenterX = currentPoint.x - dragOffset.x;
        const newCenterY = currentPoint.y - dragOffset.y;
        
        // Calculate translation needed to move the center to the new position
        const newTranslate = {
            x: newCenterX - originalCenter.x,
            y: newCenterY - originalCenter.y
        };
        
        updateTransform(selectedElement, newTranslate, currentRotation, currentScale, originalCenter);
        return;
    }

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum width and height based on line width
        const finalWidth = Math.max(width, lineWidth);
        const finalHeight = Math.max(height, lineWidth);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', finalWidth);
        currentRect.setAttribute('height', finalHeight);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        
        // Calculate natural radii
        const naturalRx = width / 2;
        const naturalRy = height / 2;
        
        // Ensure minimum radius based on line width
        const rx = Math.max(naturalRx, minRadius);
        const ry = Math.max(naturalRy, minRadius);
        
        // Calculate center position based on actual radii used
        let centerX, centerY;
        
        if (naturalRx < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.x >= startPoint.x) {
                centerX = startPoint.x + minRadius;
            } else {
                centerX = startPoint.x - minRadius;
            }
        } else {
            centerX = (startPoint.x + currentPoint.x) / 2;
        }
        
        if (naturalRy < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.y >= startPoint.y) {
                centerY = startPoint.y + minRadius;
            } else {
                centerY = startPoint.y - minRadius;
            }
        } else {
            centerY = (startPoint.y + currentPoint.y) / 2;
        }
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (currentOperation === 'zoom' && isZooming) {
        isZooming = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'rotate' && isRotating) {
        isRotating = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseup
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseup
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (currentOperation === 'zoom' && isZooming) {
        isZooming = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'rotate' && isRotating) {
        isRotating = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseleave
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseleave
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/draw@0.0.1 test
> npx @web-bench/test-util 15
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec test/task-15.spec 
Running 53 tests using 6 workers
  1) [chromium] › test/task-15.spec.js:22:1 › zoom line ────────────────────────────────────────────
    Error: expect(received).toMatchObject(expected)
    - Expected  - 2
    + Received  + 2
      Object {
        "height": 100,
    -   "left": 25,
    -   "top": 79,
    +   "left": -50,
    +   "top": 4,
        "width": 100,
      }
      41 |   const offset = await getOffsetByLocator(shape)
      42 |   // console.log({ offsetCanvas, offset })
    > 43 |   await expect(offset).toMatchObject({
         |                        ^
      44 |     left: 25 + offsetCanvas.left,
      45 |     top: 25 + offsetCanvas.top,
      46 |     width: 100,
        at ./task-15.spec.js:43:24
    Error Context: test-results/task-15-zoom-line-chromium/error-context.md
  2) [chromium] › test/task-15.spec.js:80:1 › zoom ellipse | zoom in ───────────────────────────────
    Error: expect(received).toMatchObject(expected)
    - Expected  - 2
    + Received  + 2
      Object {
        "height": 100,
    -   "left": 25,
    -   "top": 79,
    +   "left": -50,
    +   "top": 4,
        "width": 100,
      }
       99 |   const offset = await getOffsetByLocator(shape)
      100 |   // console.log({ offsetCanvas, offset })
    > 101 |   await expect(offset).toMatchObject({
          |                        ^
      102 |     left: 25 + offsetCanvas.left,
      103 |     top: 25 + offsetCanvas.top,
      104 |     width: 100,
        at ./task-15.spec.js:101:24
    Error Context: test-results/task-15-zoom-ellipse-zoom-in-chromium/error-context.md
  3) [chromium] › test/task-15.spec.js:51:1 › zoom rect ────────────────────────────────────────────
    Error: expect(received).toMatchObject(expected)
    - Expected  - 2
    + Received  + 2
      Object {
        "height": 100,
    -   "left": 25,
    -   "top": 79,
    +   "left": -50,
    +   "top": 4,
        "width": 100,
      }
      70 |   const offset = await getOffsetByLocator(shape)
      71 |   // console.log({ offsetCanvas, offset })
    > 72 |   await expect(offset).toMatchObject({
         |                        ^
      73 |     left: 25 + offsetCanvas.left,
      74 |     top: 25 + offsetCanvas.top,
      75 |     width: 100,
        at ./task-15.spec.js:72:24
    Error Context: test-results/task-15-zoom-rect-chromium/error-context.md
  4) [chromium] › test/task-15.spec.js:109:1 › zoom ellipse | zoom out ─────────────────────────────
    Error: expect(received).toMatchObject(expected)
    - Expected  - 2
    + Received  + 2
      Object {
        "height": 30,
    -   "left": 65,
    -   "top": 119,
    +   "left": 45,
    +   "top": 99,
        "width": 30,
      }
      128 |   const offset = await getOffsetByLocator(shape)
      129 |   // console.log({ offsetCanvas, offset })
    > 130 |   await expect(offset).toMatchObject({
          |                        ^
      131 |     left: 65 + offsetCanvas.left,
      132 |     top: 65 + offsetCanvas.top,
      133 |     width: 30,
        at ./task-15.spec.js:130:24
    Error Context: test-results/task-15-zoom-ellipse-zoom-out-chromium/error-context.md
  4 failed
    [chromium] › test/task-15.spec.js:22:1 › zoom line ─────────────────────────────────────────────
    [chromium] › test/task-15.spec.js:51:1 › zoom rect ─────────────────────────────────────────────
    [chromium] › test/task-15.spec.js:80:1 › zoom ellipse | zoom in ────────────────────────────────
    [chromium] › test/task-15.spec.js:109:1 › zoom ellipse | zoom out ──────────────────────────────
  49 passed (3.5s)



#### 2nd Attempt ❌
        
*Description:*
After label zoom clicked, drag and zoom any shape in the canvas according the distance between mouse position and its center. Zoom the shape around its center.
        

*Screenshot:*
![screenshot-task-15-1](./task-15-2.png)

        
    
*Request (13294 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <link rel=\"stylesheet\" href=\"index.scss\">\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"toolkit\">\n            <div class=\"shape\">\n                <label class=\"line\">\n                    <input type=\"radio\" name=\"operation\" value=\"line\">\n                </label>\n                <label class=\"rect\">\n                    <input type=\"radio\" name=\"operation\" value=\"rect\">\n                </label>\n                <label class=\"ellipse\">\n                    <input type=\"radio\" name=\"operation\" value=\"ellipse\">\n                </label>\n            </div>\n            <div class=\"prop\">\n                <input type=\"range\" class=\"line-width\" min=\"1\" max=\"21\" value=\"9\">\n                <input type=\"color\" class=\"color\" value=\"#000000\">\n            </div>\n            <div class=\"operation\">\n                <label class=\"move\">\n                    <input type=\"radio\" name=\"operation\" value=\"move\">\n                </label>\n                <label class=\"rotate\">\n                    <input type=\"radio\" name=\"operation\" value=\"rotate\">\n                </label>\n                <label class=\"zoom\">\n                    <input type=\"radio\" name=\"operation\" value=\"zoom\">\n                </label>\n                <label class=\"copy\">\n                    <input type=\"radio\" name=\"operation\" value=\"copy\">\n                </label>\n                <label class=\"delete\">\n                    <input type=\"radio\" name=\"operation\" value=\"delete\">\n                </label>\n                <label class=\"fill\">\n                    <input type=\"radio\" name=\"operation\" value=\"fill\">\n                </label>\n            </div>\n        </div>\n        <svg class=\"canvas\"></svg>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const canvas = document.querySelector('.canvas');\nconst lineWidthInput = document.querySelector('.line-width');\nconst colorInput = document.querySelector('.color');\nconst operationInputs = document.querySelectorAll('input[name=\"operation\"]');\n\nlet currentOperation = null;\nlet isDrawing = false;\nlet startPoint = { x: 0, y: 0 };\nlet currentLine = null;\nlet currentRect = null;\nlet currentEllipse = null;\nlet isDragging = false;\nlet selectedElement = null;\nlet dragOffset = { x: 0, y: 0 };\nlet isRotating = false;\nlet rotationStartAngle = 0;\nlet elementCenter = { x: 0, y: 0 };\nlet isZooming = false;\nlet initialDistance = 0;\nlet initialScale = 1;\n\n// Listen for operation changes\noperationInputs.forEach(input => {\n    input.addEventListener('change', (e) => {\n        currentOperation = e.target.value;\n    });\n});\n\n// Helper function to get element original center (without transforms)\nfunction getElementOriginalCenter(element) {\n    if (element.tagName === 'line') {\n        const x1 = parseFloat(element.getAttribute('x1'));\n        const y1 = parseFloat(element.getAttribute('y1'));\n        const x2 = parseFloat(element.getAttribute('x2'));\n        const y2 = parseFloat(element.getAttribute('y2'));\n        return {\n            x: (x1 + x2) / 2,\n            y: (y1 + y2) / 2\n        };\n    } else if (element.tagName === 'rect') {\n        const x = parseFloat(element.getAttribute('x'));\n        const y = parseFloat(element.getAttribute('y'));\n        const width = parseFloat(element.getAttribute('width'));\n        const height = parseFloat(element.getAttribute('height'));\n        return {\n            x: x + width / 2,\n            y: y + height / 2\n        };\n    } else if (element.tagName === 'ellipse') {\n        const cx = parseFloat(element.getAttribute('cx'));\n        const cy = parseFloat(element.getAttribute('cy'));\n        return {\n            x: cx,\n            y: cy\n        };\n    }\n    return { x: 0, y: 0 };\n}\n\n// Helper function to get actual center considering transforms\nfunction getElementActualCenter(element) {\n    const originalCenter = getElementOriginalCenter(element);\n    const translate = getCurrentTranslate(element);\n    \n    return {\n        x: originalCenter.x + translate.x,\n        y: originalCenter.y + translate.y\n    };\n}\n\n// Helper function to calculate angle between two points\nfunction calculateAngle(center, point) {\n    return Math.atan2(point.y - center.y, point.x - center.x);\n}\n\n// Helper function to calculate distance between two points\nfunction calculateDistance(point1, point2) {\n    const dx = point2.x - point1.x;\n    const dy = point2.y - point1.y;\n    return Math.sqrt(dx * dx + dy * dy);\n}\n\n// Helper function to get current rotation from transform\nfunction getCurrentRotation(element) {\n    const transform = element.getAttribute('transform') || '';\n    const rotateMatch = transform.match(/rotate\\(([^)]+)\\)/);\n    if (rotateMatch) {\n        const values = rotateMatch[1].split(/[\\s,]+/);\n        return parseFloat(values[0]) || 0;\n    }\n    return 0;\n}\n\n// Helper function to get current translate from transform\nfunction getCurrentTranslate(element) {\n    const transform = element.getAttribute('transform') || '';\n    const translateMatch = transform.match(/translate\\(([^)]+)\\)/);\n    if (translateMatch) {\n        const values = translateMatch[1].split(/[\\s,]+/);\n        return {\n            x: parseFloat(values[0]) || 0,\n            y: parseFloat(values[1]) || 0\n        };\n    }\n    return { x: 0, y: 0 };\n}\n\n// Helper function to get current scale from transform\nfunction getCurrentScale(element) {\n    const transform = element.getAttribute('transform') || '';\n    const scaleMatch = transform.match(/scale\\(([^)]+)\\)/);\n    if (scaleMatch) {\n        const values = scaleMatch[1].split(/[\\s,]+/);\n        return parseFloat(values[0]) || 1;\n    }\n    return 1;\n}\n\n// Helper function to update transform\nfunction updateTransform(element, translate, rotation, scale, center) {\n    let transform = '';\n    \n    if (translate.x !== 0 || translate.y !== 0) {\n        transform += `translate(${translate.x}, ${translate.y})`;\n    }\n    \n    if (rotation !== 0) {\n        if (transform) transform += ' ';\n        transform += `rotate(${rotation} ${center.x} ${center.y})`;\n    }\n    \n    if (scale !== 1) {\n        if (transform) transform += ' ';\n        transform += `scale(${scale})`;\n        transform += ` translate(${-center.x * (scale - 1)}, ${-center.y * (scale - 1)})`;\n    }\n    \n    element.setAttribute('transform', transform || '');\n}\n\n// Canvas mouse events\ncanvas.addEventListener('mousedown', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    startPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'zoom') {\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            selectedElement = elementFromPoint;\n            isZooming = true;\n            elementCenter = getElementActualCenter(elementFromPoint);\n            initialDistance = calculateDistance(elementCenter, startPoint);\n            initialScale = getCurrentScale(elementFromPoint);\n        }\n        return;\n    }\n\n    if (currentOperation === 'rotate') {\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            selectedElement = elementFromPoint;\n            isRotating = true;\n            // Use the actual center considering transforms for rotation\n            elementCenter = getElementActualCenter(elementFromPoint);\n            rotationStartAngle = calculateAngle(elementCenter, startPoint);\n        }\n        return;\n    }\n\n    if (currentOperation === 'move') {\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            selectedElement = elementFromPoint;\n            isDragging = true;\n            \n            // Calculate offset based on actual position with transforms\n            const actualCenter = getElementActualCenter(elementFromPoint);\n            dragOffset.x = startPoint.x - actualCenter.x;\n            dragOffset.y = startPoint.y - actualCenter.y;\n        }\n        return;\n    }\n\n    if (currentOperation === 'delete') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.remove();\n        }\n        return;\n    }\n\n    if (currentOperation === 'fill') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            elementFromPoint.setAttribute('fill', colorInput.value);\n        }\n        return;\n    }\n\n    if (currentOperation === 'copy') {\n        // Find the element at the click position\n        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);\n        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {\n            // Clone the element\n            const clonedElement = elementFromPoint.cloneNode(true);\n            \n            // Offset the copied element by 20px right and 20px down\n            if (elementFromPoint.tagName === 'line') {\n                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;\n                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;\n                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;\n                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;\n                clonedElement.setAttribute('x1', x1);\n                clonedElement.setAttribute('y1', y1);\n                clonedElement.setAttribute('x2', x2);\n                clonedElement.setAttribute('y2', y2);\n            } else if (elementFromPoint.tagName === 'rect') {\n                const x = parseFloat(clonedElement.getAttribute('x')) + 20;\n                const y = parseFloat(clonedElement.getAttribute('y')) + 20;\n                clonedElement.setAttribute('x', x);\n                clonedElement.setAttribute('y', y);\n            } else if (elementFromPoint.tagName === 'ellipse') {\n                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;\n                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;\n                clonedElement.setAttribute('cx', cx);\n                clonedElement.setAttribute('cy', cy);\n            }\n            \n            canvas.appendChild(clonedElement);\n        }\n        return;\n    }\n\n    if (currentOperation === 'line') {\n        isDrawing = true;\n        \n        // Create a new line element\n        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');\n        currentLine.setAttribute('x1', startPoint.x);\n        currentLine.setAttribute('y1', startPoint.y);\n        currentLine.setAttribute('x2', startPoint.x);\n        currentLine.setAttribute('y2', startPoint.y);\n        currentLine.setAttribute('stroke', colorInput.value);\n        currentLine.setAttribute('stroke-width', lineWidthInput.value);\n        currentLine.setAttribute('stroke-linecap', 'round');\n        \n        canvas.appendChild(currentLine);\n    } else if (currentOperation === 'rect') {\n        isDrawing = true;\n        \n        // Create a new rect element\n        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');\n        currentRect.setAttribute('x', startPoint.x);\n        currentRect.setAttribute('y', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        currentRect.setAttribute('width', lineWidth);\n        currentRect.setAttribute('height', lineWidth);\n        currentRect.setAttribute('stroke', colorInput.value);\n        currentRect.setAttribute('stroke-width', lineWidthInput.value);\n        currentRect.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentRect);\n    } else if (currentOperation === 'ellipse') {\n        isDrawing = true;\n        \n        // Create a new ellipse element\n        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');\n        currentEllipse.setAttribute('cx', startPoint.x);\n        currentEllipse.setAttribute('cy', startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        currentEllipse.setAttribute('rx', minRadius);\n        currentEllipse.setAttribute('ry', minRadius);\n        currentEllipse.setAttribute('stroke', colorInput.value);\n        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);\n        currentEllipse.setAttribute('fill', 'white');\n        \n        canvas.appendChild(currentEllipse);\n    }\n});\n\ncanvas.addEventListener('mousemove', (e) => {\n    const rect = canvas.getBoundingClientRect();\n    const currentPoint = {\n        x: e.clientX - rect.left,\n        y: e.clientY - rect.top\n    };\n\n    if (currentOperation === 'zoom' && isZooming && selectedElement) {\n        const currentDistance = calculateDistance(elementCenter, currentPoint);\n        const scaleFactor = currentDistance / initialDistance;\n        const newScale = Math.max(0.1, initialScale * scaleFactor);\n        \n        const currentRotation = getCurrentRotation(selectedElement);\n        const currentTranslate = getCurrentTranslate(selectedElement);\n        const originalCenter = getElementOriginalCenter(selectedElement);\n        \n        updateTransform(selectedElement, currentTranslate, currentRotation, newScale, originalCenter);\n        return;\n    }\n\n    if (currentOperation === 'rotate' && isRotating && selectedElement) {\n        const currentAngle = calculateAngle(elementCenter, currentPoint);\n        const angleDelta = currentAngle - rotationStartAngle;\n        const currentRotation = getCurrentRotation(selectedElement);\n        const newRotation = currentRotation + (angleDelta * 180 / Math.PI);\n        const currentTranslate = getCurrentTranslate(selectedElement);\n        const currentScale = getCurrentScale(selectedElement);\n        const originalCenter = getElementOriginalCenter(selectedElement);\n        \n        updateTransform(selectedElement, currentTranslate, newRotation, currentScale, originalCenter);\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging && selectedElement) {\n        const currentRotation = getCurrentRotation(selectedElement);\n        const currentScale = getCurrentScale(selectedElement);\n        const originalCenter = getElementOriginalCenter(selectedElement);\n        \n        // Calculate new center position\n        const newCenterX = currentPoint.x - dragOffset.x;\n        const newCenterY = currentPoint.y - dragOffset.y;\n        \n        // Calculate translation needed to move the center to the new position\n        const newTranslate = {\n            x: newCenterX - originalCenter.x,\n            y: newCenterY - originalCenter.y\n        };\n        \n        updateTransform(selectedElement, newTranslate, currentRotation, currentScale, originalCenter);\n        return;\n    }\n\n    if (currentOperation === 'line' && isDrawing && currentLine) {\n        const deltaX = currentPoint.x - startPoint.x;\n        const deltaY = currentPoint.y - startPoint.y;\n        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        if (lineLength < lineWidth) {\n            // If line length is less than line width, extend to minimum length\n            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n            currentLine.setAttribute('x2', minEndX);\n            currentLine.setAttribute('y2', minEndY);\n        } else {\n            currentLine.setAttribute('x2', currentPoint.x);\n            currentLine.setAttribute('y2', currentPoint.y);\n        }\n    } else if (currentOperation === 'rect' && isDrawing && currentRect) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const x = Math.min(startPoint.x, currentPoint.x);\n        const y = Math.min(startPoint.y, currentPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        \n        // Ensure minimum width and height based on line width\n        const finalWidth = Math.max(width, lineWidth);\n        const finalHeight = Math.max(height, lineWidth);\n        \n        currentRect.setAttribute('x', x);\n        currentRect.setAttribute('y', y);\n        currentRect.setAttribute('width', finalWidth);\n        currentRect.setAttribute('height', finalHeight);\n    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {\n        const width = Math.abs(currentPoint.x - startPoint.x);\n        const height = Math.abs(currentPoint.y - startPoint.y);\n        const lineWidth = parseFloat(lineWidthInput.value);\n        const minRadius = lineWidth / 2;\n        \n        // Calculate natural radii\n        const naturalRx = width / 2;\n        const naturalRy = height / 2;\n        \n        // Ensure minimum radius based on line width\n        const rx = Math.max(naturalRx, minRadius);\n        const ry = Math.max(naturalRy, minRadius);\n        \n        // Calculate center position based on actual radii used\n        let centerX, centerY;\n        \n        if (naturalRx < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.x >= startPoint.x) {\n                centerX = startPoint.x + minRadius;\n            } else {\n                centerX = startPoint.x - minRadius;\n            }\n        } else {\n            centerX = (startPoint.x + currentPoint.x) / 2;\n        }\n        \n        if (naturalRy < minRadius) {\n            // If natural radius is too small, center based on start point and minimum radius\n            if (currentPoint.y >= startPoint.y) {\n                centerY = startPoint.y + minRadius;\n            } else {\n                centerY = startPoint.y - minRadius;\n            }\n        } else {\n            centerY = (startPoint.y + currentPoint.y) / 2;\n        }\n        \n        currentEllipse.setAttribute('cx', centerX);\n        currentEllipse.setAttribute('cy', centerY);\n        currentEllipse.setAttribute('rx', rx);\n        currentEllipse.setAttribute('ry', ry);\n    }\n});\n\ncanvas.addEventListener('mouseup', (e) => {\n    if (currentOperation === 'zoom' && isZooming) {\n        isZooming = false;\n        selectedElement = null;\n        return;\n    }\n\n    if (currentOperation === 'rotate' && isRotating) {\n        isRotating = false;\n        selectedElement = null;\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging) {\n        isDragging = false;\n        selectedElement = null;\n        dragOffset = { x: 0, y: 0 };\n        return;\n    }\n\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseup for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseup\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseup\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});\n\ncanvas.addEventListener('mouseleave', (e) => {\n    if (currentOperation === 'zoom' && isZooming) {\n        isZooming = false;\n        selectedElement = null;\n        return;\n    }\n\n    if (currentOperation === 'rotate' && isRotating) {\n        isRotating = false;\n        selectedElement = null;\n        return;\n    }\n\n    if (currentOperation === 'move' && isDragging) {\n        isDragging = false;\n        selectedElement = null;\n        dragOffset = { x: 0, y: 0 };\n        return;\n    }\n\n    if (isDrawing) {\n        isDrawing = false;\n        \n        // Handle minimal line case on mouseleave for lines\n        if (currentOperation === 'line' && currentLine) {\n            const rect = canvas.getBoundingClientRect();\n            const endPoint = {\n                x: e.clientX - rect.left,\n                y: e.clientY - rect.top\n            };\n            \n            const deltaX = endPoint.x - startPoint.x;\n            const deltaY = endPoint.y - startPoint.y;\n            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);\n            const lineWidth = parseFloat(lineWidthInput.value);\n            \n            if (lineLength < lineWidth) {\n                // If line length is less than line width, set minimum length\n                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);\n                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;\n                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;\n                currentLine.setAttribute('x2', minEndX);\n                currentLine.setAttribute('y2', minEndY);\n            }\n            \n            currentLine = null;\n        } else if (currentOperation === 'rect') {\n            // Handle minimal rect case on mouseleave\n            if (currentRect) {\n                const width = parseFloat(currentRect.getAttribute('width'));\n                const height = parseFloat(currentRect.getAttribute('height'));\n                const lineWidth = parseFloat(lineWidthInput.value);\n                \n                if (width < lineWidth) {\n                    currentRect.setAttribute('width', lineWidth);\n                }\n                if (height < lineWidth) {\n                    currentRect.setAttribute('height', lineWidth);\n                }\n            }\n            currentRect = null;\n        } else if (currentOperation === 'ellipse') {\n            // Handle minimal ellipse case on mouseleave\n            if (currentEllipse) {\n                const rect = canvas.getBoundingClientRect();\n                const endPoint = {\n                    x: e.clientX - rect.left,\n                    y: e.clientY - rect.top\n                };\n                \n                const width = Math.abs(endPoint.x - startPoint.x);\n                const height = Math.abs(endPoint.y - startPoint.y);\n                const lineWidth = parseFloat(lineWidthInput.value);\n                const minRadius = lineWidth / 2;\n                \n                // Calculate natural radii\n                const naturalRx = width / 2;\n                const naturalRy = height / 2;\n                \n                // Ensure minimum radius based on line width\n                const rx = Math.max(naturalRx, minRadius);\n                const ry = Math.max(naturalRy, minRadius);\n                \n                // Calculate center position based on actual radii used\n                let centerX, centerY;\n                \n                if (naturalRx < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.x >= startPoint.x) {\n                        centerX = startPoint.x + minRadius;\n                    } else {\n                        centerX = startPoint.x - minRadius;\n                    }\n                } else {\n                    centerX = (startPoint.x + endPoint.x) / 2;\n                }\n                \n                if (naturalRy < minRadius) {\n                    // If natural radius is too small, center based on start point and minimum radius\n                    if (endPoint.y >= startPoint.y) {\n                        centerY = startPoint.y + minRadius;\n                    } else {\n                        centerY = startPoint.y - minRadius;\n                    }\n                } else {\n                    centerY = (startPoint.y + endPoint.y) / 2;\n                }\n                \n                currentEllipse.setAttribute('cx', centerX);\n                currentEllipse.setAttribute('cy', centerY);\n                currentEllipse.setAttribute('rx', rx);\n                currentEllipse.setAttribute('ry', ry);\n            }\n            currentEllipse = null;\n        }\n    }\n});",
    "index.scss": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\n.root {\n    width: 100vw;\n    height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\n.toolkit {\n    display: flex;\n    width: 100%;\n}\n\n.canvas {\n    flex: 1;\n    width: 100%;\n}\n\n.shape {\n    width: calc(3 * 1rem);\n    min-width: calc(3 * 1rem);\n    display: flex;\n    flex-direction: column;\n}\n\n.shape label {\n    flex: 1;\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.shape input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.shape .line {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');\n}\n\n.shape .rect {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.shape .ellipse {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');\n}\n\n.prop {\n    flex: 1;\n    display: flex;\n    align-items: center;\n    gap: 1rem;\n    padding: 0 1rem;\n}\n\n.operation {\n    width: calc(6 * 1rem);\n    min-width: calc(6 * 1rem);\n    display: grid;\n    grid-template-columns: 1fr 1fr;\n    grid-template-rows: 1fr 1fr 1fr;\n}\n\n.operation label {\n    cursor: pointer;\n    background-size: contain;\n    background-repeat: no-repeat;\n    background-position: center;\n}\n\n.operation input[type=\"radio\"] {\n    width: 0;\n    height: 0;\n}\n\n.operation .move {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');\n}\n\n.operation .rotate {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');\n}\n\n.operation .zoom {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .copy {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');\n}\n\n.operation .delete {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');\n}\n\n.operation .fill {\n    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');\n}\n\n.line-width {\n    flex: 1;\n}\n\n.color {\n    width: 3rem;\n    height: 2rem;\n}"
  },
  "type": "normal",
  "task": "After label zoom clicked, drag and zoom any shape in the canvas according the distance between mouse position and its center. Zoom the shape around its center.",
  "error": "> @web-bench/draw@0.0.1 test\n> npx @web-bench/test-util 15\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec test/task-15.spec \nRunning 53 tests using 6 workers\n  1) [chromium] › test/task-15.spec.js:22:1 › zoom line ────────────────────────────────────────────\n    Error: expect(received).toMatchObject(expected)\n    - Expected  - 2\n    + Received  + 2\n      Object {\n        \"height\": 100,\n    -   \"left\": 25,\n    -   \"top\": 79,\n    +   \"left\": -50,\n    +   \"top\": 4,\n        \"width\": 100,\n      }\n      41 |   const offset = await getOffsetByLocator(shape)\n      42 |   // console.log({ offsetCanvas, offset })\n    > 43 |   await expect(offset).toMatchObject({\n         |                        ^\n      44 |     left: 25 + offsetCanvas.left,\n      45 |     top: 25 + offsetCanvas.top,\n      46 |     width: 100,\n        at ./task-15.spec.js:43:24\n    Error Context: test-results/task-15-zoom-line-chromium/error-context.md\n  2) [chromium] › test/task-15.spec.js:80:1 › zoom ellipse | zoom in ───────────────────────────────\n    Error: expect(received).toMatchObject(expected)\n    - Expected  - 2\n    + Received  + 2\n      Object {\n        \"height\": 100,\n    -   \"left\": 25,\n    -   \"top\": 79,\n    +   \"left\": -50,\n    +   \"top\": 4,\n        \"width\": 100,\n      }\n       99 |   const offset = await getOffsetByLocator(shape)\n      100 |   // console.log({ offsetCanvas, offset })\n    > 101 |   await expect(offset).toMatchObject({\n          |                        ^\n      102 |     left: 25 + offsetCanvas.left,\n      103 |     top: 25 + offsetCanvas.top,\n      104 |     width: 100,\n        at ./task-15.spec.js:101:24\n    Error Context: test-results/task-15-zoom-ellipse-zoom-in-chromium/error-context.md\n  3) [chromium] › test/task-15.spec.js:51:1 › zoom rect ────────────────────────────────────────────\n    Error: expect(received).toMatchObject(expected)\n    - Expected  - 2\n    + Received  + 2\n      Object {\n        \"height\": 100,\n    -   \"left\": 25,\n    -   \"top\": 79,\n    +   \"left\": -50,\n    +   \"top\": 4,\n        \"width\": 100,\n      }\n      70 |   const offset = await getOffsetByLocator(shape)\n      71 |   // console.log({ offsetCanvas, offset })\n    > 72 |   await expect(offset).toMatchObject({\n         |                        ^\n      73 |     left: 25 + offsetCanvas.left,\n      74 |     top: 25 + offsetCanvas.top,\n      75 |     width: 100,\n        at ./task-15.spec.js:72:24\n    Error Context: test-results/task-15-zoom-rect-chromium/error-context.md\n  4) [chromium] › test/task-15.spec.js:109:1 › zoom ellipse | zoom out ─────────────────────────────\n    Error: expect(received).toMatchObject(expected)\n    - Expected  - 2\n    + Received  + 2\n      Object {\n        \"height\": 30,\n    -   \"left\": 65,\n    -   \"top\": 119,\n    +   \"left\": 45,\n    +   \"top\": 99,\n        \"width\": 30,\n      }\n      128 |   const offset = await getOffsetByLocator(shape)\n      129 |   // console.log({ offsetCanvas, offset })\n    > 130 |   await expect(offset).toMatchObject({\n          |                        ^\n      131 |     left: 65 + offsetCanvas.left,\n      132 |     top: 65 + offsetCanvas.top,\n      133 |     width: 30,\n        at ./task-15.spec.js:130:24\n    Error Context: test-results/task-15-zoom-ellipse-zoom-out-chromium/error-context.md\n  4 failed\n    [chromium] › test/task-15.spec.js:22:1 › zoom line ─────────────────────────────────────────────\n    [chromium] › test/task-15.spec.js:51:1 › zoom rect ─────────────────────────────────────────────\n    [chromium] › test/task-15.spec.js:80:1 › zoom ellipse | zoom in ────────────────────────────────\n    [chromium] › test/task-15.spec.js:109:1 › zoom ellipse | zoom out ──────────────────────────────\n  49 passed (3.5s)"
}
```
        
        
*Response (10799 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="index.scss">
</head>
<body>
    <div class="root">
        <div class="toolkit">
            <div class="shape">
                <label class="line">
                    <input type="radio" name="operation" value="line">
                </label>
                <label class="rect">
                    <input type="radio" name="operation" value="rect">
                </label>
                <label class="ellipse">
                    <input type="radio" name="operation" value="ellipse">
                </label>
            </div>
            <div class="prop">
                <input type="range" class="line-width" min="1" max="21" value="9">
                <input type="color" class="color" value="#000000">
            </div>
            <div class="operation">
                <label class="move">
                    <input type="radio" name="operation" value="move">
                </label>
                <label class="rotate">
                    <input type="radio" name="operation" value="rotate">
                </label>
                <label class="zoom">
                    <input type="radio" name="operation" value="zoom">
                </label>
                <label class="copy">
                    <input type="radio" name="operation" value="copy">
                </label>
                <label class="delete">
                    <input type="radio" name="operation" value="delete">
                </label>
                <label class="fill">
                    <input type="radio" name="operation" value="fill">
                </label>
            </div>
        </div>
        <svg class="canvas"></svg>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
const canvas = document.querySelector('.canvas');
const lineWidthInput = document.querySelector('.line-width');
const colorInput = document.querySelector('.color');
const operationInputs = document.querySelectorAll('input[name="operation"]');

let currentOperation = null;
let isDrawing = false;
let startPoint = { x: 0, y: 0 };
let currentLine = null;
let currentRect = null;
let currentEllipse = null;
let isDragging = false;
let selectedElement = null;
let dragOffset = { x: 0, y: 0 };
let isRotating = false;
let rotationStartAngle = 0;
let elementCenter = { x: 0, y: 0 };
let isZooming = false;
let initialDistance = 0;
let initialScale = 1;

// Listen for operation changes
operationInputs.forEach(input => {
    input.addEventListener('change', (e) => {
        currentOperation = e.target.value;
    });
});

// Helper function to get element original center (without transforms)
function getElementOriginalCenter(element) {
    if (element.tagName === 'line') {
        const x1 = parseFloat(element.getAttribute('x1'));
        const y1 = parseFloat(element.getAttribute('y1'));
        const x2 = parseFloat(element.getAttribute('x2'));
        const y2 = parseFloat(element.getAttribute('y2'));
        return {
            x: (x1 + x2) / 2,
            y: (y1 + y2) / 2
        };
    } else if (element.tagName === 'rect') {
        const x = parseFloat(element.getAttribute('x'));
        const y = parseFloat(element.getAttribute('y'));
        const width = parseFloat(element.getAttribute('width'));
        const height = parseFloat(element.getAttribute('height'));
        return {
            x: x + width / 2,
            y: y + height / 2
        };
    } else if (element.tagName === 'ellipse') {
        const cx = parseFloat(element.getAttribute('cx'));
        const cy = parseFloat(element.getAttribute('cy'));
        return {
            x: cx,
            y: cy
        };
    }
    return { x: 0, y: 0 };
}

// Helper function to get actual center considering transforms
function getElementActualCenter(element) {
    const originalCenter = getElementOriginalCenter(element);
    const translate = getCurrentTranslate(element);
    
    return {
        x: originalCenter.x + translate.x,
        y: originalCenter.y + translate.y
    };
}

// Helper function to calculate angle between two points
function calculateAngle(center, point) {
    return Math.atan2(point.y - center.y, point.x - center.x);
}

// Helper function to calculate distance between two points
function calculateDistance(point1, point2) {
    const dx = point2.x - point1.x;
    const dy = point2.y - point1.y;
    return Math.sqrt(dx * dx + dy * dy);
}

// Helper function to get current rotation from transform
function getCurrentRotation(element) {
    const transform = element.getAttribute('transform') || '';
    const rotateMatch = transform.match(/rotate\(([^)]+)\)/);
    if (rotateMatch) {
        const values = rotateMatch[1].split(/[\s,]+/);
        return parseFloat(values[0]) || 0;
    }
    return 0;
}

// Helper function to get current translate from transform
function getCurrentTranslate(element) {
    const transform = element.getAttribute('transform') || '';
    const translateMatch = transform.match(/translate\(([^)]+)\)/);
    if (translateMatch) {
        const values = translateMatch[1].split(/[\s,]+/);
        return {
            x: parseFloat(values[0]) || 0,
            y: parseFloat(values[1]) || 0
        };
    }
    return { x: 0, y: 0 };
}

// Helper function to get current scale from transform
function getCurrentScale(element) {
    const transform = element.getAttribute('transform') || '';
    const scaleMatch = transform.match(/scale\(([^)]+)\)/);
    if (scaleMatch) {
        const values = scaleMatch[1].split(/[\s,]+/);
        return parseFloat(values[0]) || 1;
    }
    return 1;
}

// Helper function to update transform
function updateTransform(element, translate, rotation, scale, center) {
    let transform = '';
    
    if (translate.x !== 0 || translate.y !== 0) {
        transform += `translate(${translate.x}, ${translate.y})`;
    }
    
    if (rotation !== 0) {
        if (transform) transform += ' ';
        transform += `rotate(${rotation} ${center.x} ${center.y})`;
    }
    
    if (scale !== 1) {
        if (transform) transform += ' ';
        transform += `scale(${scale})`;
        // Adjust translation to keep the element centered at the same position
        const scaleOffset = {
            x: center.x * (1 - scale),
            y: center.y * (1 - scale)
        };
        if (scaleOffset.x !== 0 || scaleOffset.y !== 0) {
            transform += ` translate(${scaleOffset.x}, ${scaleOffset.y})`;
        }
    }
    
    element.setAttribute('transform', transform || '');
}

// Canvas mouse events
canvas.addEventListener('mousedown', (e) => {
    const rect = canvas.getBoundingClientRect();
    startPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'zoom') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isZooming = true;
            elementCenter = getElementOriginalCenter(elementFromPoint);
            initialDistance = calculateDistance(elementCenter, startPoint);
            initialScale = getCurrentScale(elementFromPoint);
        }
        return;
    }

    if (currentOperation === 'rotate') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isRotating = true;
            // Use the actual center considering transforms for rotation
            elementCenter = getElementActualCenter(elementFromPoint);
            rotationStartAngle = calculateAngle(elementCenter, startPoint);
        }
        return;
    }

    if (currentOperation === 'move') {
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            selectedElement = elementFromPoint;
            isDragging = true;
            
            // Calculate offset based on actual position with transforms
            const actualCenter = getElementActualCenter(elementFromPoint);
            dragOffset.x = startPoint.x - actualCenter.x;
            dragOffset.y = startPoint.y - actualCenter.y;
        }
        return;
    }

    if (currentOperation === 'delete') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.remove();
        }
        return;
    }

    if (currentOperation === 'fill') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            elementFromPoint.setAttribute('fill', colorInput.value);
        }
        return;
    }

    if (currentOperation === 'copy') {
        // Find the element at the click position
        const elementFromPoint = document.elementFromPoint(e.clientX, e.clientY);
        if (elementFromPoint && elementFromPoint !== canvas && canvas.contains(elementFromPoint)) {
            // Clone the element
            const clonedElement = elementFromPoint.cloneNode(true);
            
            // Offset the copied element by 20px right and 20px down
            if (elementFromPoint.tagName === 'line') {
                const x1 = parseFloat(clonedElement.getAttribute('x1')) + 20;
                const y1 = parseFloat(clonedElement.getAttribute('y1')) + 20;
                const x2 = parseFloat(clonedElement.getAttribute('x2')) + 20;
                const y2 = parseFloat(clonedElement.getAttribute('y2')) + 20;
                clonedElement.setAttribute('x1', x1);
                clonedElement.setAttribute('y1', y1);
                clonedElement.setAttribute('x2', x2);
                clonedElement.setAttribute('y2', y2);
            } else if (elementFromPoint.tagName === 'rect') {
                const x = parseFloat(clonedElement.getAttribute('x')) + 20;
                const y = parseFloat(clonedElement.getAttribute('y')) + 20;
                clonedElement.setAttribute('x', x);
                clonedElement.setAttribute('y', y);
            } else if (elementFromPoint.tagName === 'ellipse') {
                const cx = parseFloat(clonedElement.getAttribute('cx')) + 20;
                const cy = parseFloat(clonedElement.getAttribute('cy')) + 20;
                clonedElement.setAttribute('cx', cx);
                clonedElement.setAttribute('cy', cy);
            }
            
            canvas.appendChild(clonedElement);
        }
        return;
    }

    if (currentOperation === 'line') {
        isDrawing = true;
        
        // Create a new line element
        currentLine = document.createElementNS('http://www.w3.org/2000/svg', 'line');
        currentLine.setAttribute('x1', startPoint.x);
        currentLine.setAttribute('y1', startPoint.y);
        currentLine.setAttribute('x2', startPoint.x);
        currentLine.setAttribute('y2', startPoint.y);
        currentLine.setAttribute('stroke', colorInput.value);
        currentLine.setAttribute('stroke-width', lineWidthInput.value);
        currentLine.setAttribute('stroke-linecap', 'round');
        
        canvas.appendChild(currentLine);
    } else if (currentOperation === 'rect') {
        isDrawing = true;
        
        // Create a new rect element
        currentRect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
        currentRect.setAttribute('x', startPoint.x);
        currentRect.setAttribute('y', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        currentRect.setAttribute('width', lineWidth);
        currentRect.setAttribute('height', lineWidth);
        currentRect.setAttribute('stroke', colorInput.value);
        currentRect.setAttribute('stroke-width', lineWidthInput.value);
        currentRect.setAttribute('fill', 'white');
        
        canvas.appendChild(currentRect);
    } else if (currentOperation === 'ellipse') {
        isDrawing = true;
        
        // Create a new ellipse element
        currentEllipse = document.createElementNS('http://www.w3.org/2000/svg', 'ellipse');
        currentEllipse.setAttribute('cx', startPoint.x);
        currentEllipse.setAttribute('cy', startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        currentEllipse.setAttribute('rx', minRadius);
        currentEllipse.setAttribute('ry', minRadius);
        currentEllipse.setAttribute('stroke', colorInput.value);
        currentEllipse.setAttribute('stroke-width', lineWidthInput.value);
        currentEllipse.setAttribute('fill', 'white');
        
        canvas.appendChild(currentEllipse);
    }
});

canvas.addEventListener('mousemove', (e) => {
    const rect = canvas.getBoundingClientRect();
    const currentPoint = {
        x: e.clientX - rect.left,
        y: e.clientY - rect.top
    };

    if (currentOperation === 'zoom' && isZooming && selectedElement) {
        const currentDistance = calculateDistance(elementCenter, currentPoint);
        const scaleFactor = currentDistance / initialDistance;
        const newScale = Math.max(0.1, initialScale * scaleFactor);
        
        const currentRotation = getCurrentRotation(selectedElement);
        const currentTranslate = getCurrentTranslate(selectedElement);
        
        updateTransform(selectedElement, currentTranslate, currentRotation, newScale, elementCenter);
        return;
    }

    if (currentOperation === 'rotate' && isRotating && selectedElement) {
        const currentAngle = calculateAngle(elementCenter, currentPoint);
        const angleDelta = currentAngle - rotationStartAngle;
        const currentRotation = getCurrentRotation(selectedElement);
        const newRotation = currentRotation + (angleDelta * 180 / Math.PI);
        const currentTranslate = getCurrentTranslate(selectedElement);
        const currentScale = getCurrentScale(selectedElement);
        const originalCenter = getElementOriginalCenter(selectedElement);
        
        updateTransform(selectedElement, currentTranslate, newRotation, currentScale, originalCenter);
        return;
    }

    if (currentOperation === 'move' && isDragging && selectedElement) {
        const currentRotation = getCurrentRotation(selectedElement);
        const currentScale = getCurrentScale(selectedElement);
        const originalCenter = getElementOriginalCenter(selectedElement);
        
        // Calculate new center position
        const newCenterX = currentPoint.x - dragOffset.x;
        const newCenterY = currentPoint.y - dragOffset.y;
        
        // Calculate translation needed to move the center to the new position
        const newTranslate = {
            x: newCenterX - originalCenter.x,
            y: newCenterY - originalCenter.y
        };
        
        updateTransform(selectedElement, newTranslate, currentRotation, currentScale, originalCenter);
        return;
    }

    if (currentOperation === 'line' && isDrawing && currentLine) {
        const deltaX = currentPoint.x - startPoint.x;
        const deltaY = currentPoint.y - startPoint.y;
        const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        if (lineLength < lineWidth) {
            // If line length is less than line width, extend to minimum length
            const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
            const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
            const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
            currentLine.setAttribute('x2', minEndX);
            currentLine.setAttribute('y2', minEndY);
        } else {
            currentLine.setAttribute('x2', currentPoint.x);
            currentLine.setAttribute('y2', currentPoint.y);
        }
    } else if (currentOperation === 'rect' && isDrawing && currentRect) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const x = Math.min(startPoint.x, currentPoint.x);
        const y = Math.min(startPoint.y, currentPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        
        // Ensure minimum width and height based on line width
        const finalWidth = Math.max(width, lineWidth);
        const finalHeight = Math.max(height, lineWidth);
        
        currentRect.setAttribute('x', x);
        currentRect.setAttribute('y', y);
        currentRect.setAttribute('width', finalWidth);
        currentRect.setAttribute('height', finalHeight);
    } else if (currentOperation === 'ellipse' && isDrawing && currentEllipse) {
        const width = Math.abs(currentPoint.x - startPoint.x);
        const height = Math.abs(currentPoint.y - startPoint.y);
        const lineWidth = parseFloat(lineWidthInput.value);
        const minRadius = lineWidth / 2;
        
        // Calculate natural radii
        const naturalRx = width / 2;
        const naturalRy = height / 2;
        
        // Ensure minimum radius based on line width
        const rx = Math.max(naturalRx, minRadius);
        const ry = Math.max(naturalRy, minRadius);
        
        // Calculate center position based on actual radii used
        let centerX, centerY;
        
        if (naturalRx < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.x >= startPoint.x) {
                centerX = startPoint.x + minRadius;
            } else {
                centerX = startPoint.x - minRadius;
            }
        } else {
            centerX = (startPoint.x + currentPoint.x) / 2;
        }
        
        if (naturalRy < minRadius) {
            // If natural radius is too small, center based on start point and minimum radius
            if (currentPoint.y >= startPoint.y) {
                centerY = startPoint.y + minRadius;
            } else {
                centerY = startPoint.y - minRadius;
            }
        } else {
            centerY = (startPoint.y + currentPoint.y) / 2;
        }
        
        currentEllipse.setAttribute('cx', centerX);
        currentEllipse.setAttribute('cy', centerY);
        currentEllipse.setAttribute('rx', rx);
        currentEllipse.setAttribute('ry', ry);
    }
});

canvas.addEventListener('mouseup', (e) => {
    if (currentOperation === 'zoom' && isZooming) {
        isZooming = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'rotate' && isRotating) {
        isRotating = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseup for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseup
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseup
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});

canvas.addEventListener('mouseleave', (e) => {
    if (currentOperation === 'zoom' && isZooming) {
        isZooming = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'rotate' && isRotating) {
        isRotating = false;
        selectedElement = null;
        return;
    }

    if (currentOperation === 'move' && isDragging) {
        isDragging = false;
        selectedElement = null;
        dragOffset = { x: 0, y: 0 };
        return;
    }

    if (isDrawing) {
        isDrawing = false;
        
        // Handle minimal line case on mouseleave for lines
        if (currentOperation === 'line' && currentLine) {
            const rect = canvas.getBoundingClientRect();
            const endPoint = {
                x: e.clientX - rect.left,
                y: e.clientY - rect.top
            };
            
            const deltaX = endPoint.x - startPoint.x;
            const deltaY = endPoint.y - startPoint.y;
            const lineLength = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
            const lineWidth = parseFloat(lineWidthInput.value);
            
            if (lineLength < lineWidth) {
                // If line length is less than line width, set minimum length
                const angle = deltaX === 0 && deltaY === 0 ? 0 : Math.atan2(deltaY, deltaX);
                const minEndX = startPoint.x + Math.cos(angle) * lineWidth;
                const minEndY = startPoint.y + Math.sin(angle) * lineWidth;
                currentLine.setAttribute('x2', minEndX);
                currentLine.setAttribute('y2', minEndY);
            }
            
            currentLine = null;
        } else if (currentOperation === 'rect') {
            // Handle minimal rect case on mouseleave
            if (currentRect) {
                const width = parseFloat(currentRect.getAttribute('width'));
                const height = parseFloat(currentRect.getAttribute('height'));
                const lineWidth = parseFloat(lineWidthInput.value);
                
                if (width < lineWidth) {
                    currentRect.setAttribute('width', lineWidth);
                }
                if (height < lineWidth) {
                    currentRect.setAttribute('height', lineWidth);
                }
            }
            currentRect = null;
        } else if (currentOperation === 'ellipse') {
            // Handle minimal ellipse case on mouseleave
            if (currentEllipse) {
                const rect = canvas.getBoundingClientRect();
                const endPoint = {
                    x: e.clientX - rect.left,
                    y: e.clientY - rect.top
                };
                
                const width = Math.abs(endPoint.x - startPoint.x);
                const height = Math.abs(endPoint.y - startPoint.y);
                const lineWidth = parseFloat(lineWidthInput.value);
                const minRadius = lineWidth / 2;
                
                // Calculate natural radii
                const naturalRx = width / 2;
                const naturalRy = height / 2;
                
                // Ensure minimum radius based on line width
                const rx = Math.max(naturalRx, minRadius);
                const ry = Math.max(naturalRy, minRadius);
                
                // Calculate center position based on actual radii used
                let centerX, centerY;
                
                if (naturalRx < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.x >= startPoint.x) {
                        centerX = startPoint.x + minRadius;
                    } else {
                        centerX = startPoint.x - minRadius;
                    }
                } else {
                    centerX = (startPoint.x + endPoint.x) / 2;
                }
                
                if (naturalRy < minRadius) {
                    // If natural radius is too small, center based on start point and minimum radius
                    if (endPoint.y >= startPoint.y) {
                        centerY = startPoint.y + minRadius;
                    } else {
                        centerY = startPoint.y - minRadius;
                    }
                } else {
                    centerY = (startPoint.y + endPoint.y) / 2;
                }
                
                currentEllipse.setAttribute('cx', centerX);
                currentEllipse.setAttribute('cy', centerY);
                currentEllipse.setAttribute('rx', rx);
                currentEllipse.setAttribute('ry', ry);
            }
            currentEllipse = null;
        }
    }
});
```
  
  

```scss
index.scss
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

.root {
    width: 100vw;
    height: 100vh;
    display: flex;
    flex-direction: column;
}

.toolkit {
    display: flex;
    width: 100%;
}

.canvas {
    flex: 1;
    width: 100%;
}

.shape {
    width: calc(3 * 1rem);
    min-width: calc(3 * 1rem);
    display: flex;
    flex-direction: column;
}

.shape label {
    flex: 1;
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.shape input[type="radio"] {
    width: 0;
    height: 0;
}

.shape .line {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGxpbmUgeDE9IjQiIHkxPSI0IiB4Mj0iMjAiIHkyPSIyMCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KPC9zdmc+');
}

.shape .rect {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iNCIgeT0iNCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.shape .ellipse {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGVsbGlwc2UgY3g9IjEyIiBjeT0iMTIiIHJ4PSI4IiByeT0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBmaWxsPSJub25lIi8+Cjwvc3ZnPg==');
}

.prop {
    flex: 1;
    display: flex;
    align-items: center;
    gap: 1rem;
    padding: 0 1rem;
}

.operation {
    width: calc(6 * 1rem);
    min-width: calc(6 * 1rem);
    display: grid;
    grid-template-columns: 1fr 1fr;
    grid-template-rows: 1fr 1fr 1fr;
}

.operation label {
    cursor: pointer;
    background-size: contain;
    background-repeat: no-repeat;
    background-position: center;
}

.operation input[type="radio"] {
    width: 0;
    height: 0;
}

.operation .move {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0ibTUgOSA0LTQgNC00bTAgMGwtNCA0LTQgNG00LTQtNC00LTQgNG00IDR2Nm00IDItNCAyaDZtLTItNGwtMiA0djZtMi00IDItNCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIiBzdHJva2UtbGluZWNhcD0icm91bmQiIHN0cm9rZS1saW5lam9pbj0icm91bmQiLz4KPC9zdmc+');
}

.operation .rotate {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTIxIDEyYzAgNS01IDktOSA5cy05LTQtOS05IDUtOSA5LTloNC41bTEuNS0zIDMgMy0zIDMiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+Cjwvc3ZnPg==');
}

.operation .zoom {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGNpcmNsZSBjeD0iMTEiIGN5PSIxMSIgcj0iOCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIyIi8+CjxwYXRoIGQ9Im0yMS4zNTQgMjEuMzU0LTUuMDYyLTUuMDYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8cGF0aCBkPSJNMTEgOHYzaDNtLTMgMHYzIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .copy {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3QgeD0iOSIgeT0iOSIgd2lkdGg9IjEzIiBoZWlnaHQ9IjEzIiByeD0iMiIgcnk9IjIiIHN0cm9rZT0iYmxhY2siIHN0cm9rZS13aWR0aD0iMiIgZmlsbD0ibm9uZSIvPgo8cGF0aCBkPSJNNSAxNUg0YTIgMiAwIDAgMS0yLTJWNGEyIDIgMCAwIDEgMi0yaDlhMiAyIDAgMCAxIDIgMnYxIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIGZpbGw9Im5vbmUiLz4KPC9zdmc+');
}

.operation .delete {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTMgNmg0aDJtMCAwaDEyTTkgNnYtMmEyIDIgMCAwIDEgMi0yaDJhMiAyIDAgMCAxIDIgMnYyTTkgNnYxMmEyIDIgMCAwIDAgMiAyaDJhMiAyIDAgMCAwIDItMlY2SDlabTMgNXYyIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjIiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIgc3Ryb2tlLWxpbmVqb2luPSJyb3VuZCIvPgo8L3N2Zz4=');
}

.operation .fill {
    background-image: url('data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDIybC04LTggOCAuMDAxVjJoMHYxNC4wMDFsOCA4eiIgZmlsbD0iYmxhY2siLz4KPC9zdmc+');
}

.line-width {
    flex: 1;
}

.color {
    width: 3rem;
    height: 2rem;
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/draw@0.0.1 test
> npx @web-bench/test-util 15
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec test/task-15.spec 
Running 53 tests using 6 workers
  1) [chromium] › test/task-15.spec.js:22:1 › zoom line ────────────────────────────────────────────
    Error: expect(received).toMatchObject(expected)
    - Expected  - 2
    + Received  + 2
      Object {
        "height": 100,
    -   "left": 25,
    -   "top": 79,
    +   "left": -50,
    +   "top": 4,
        "width": 100,
      }
      41 |   const offset = await getOffsetByLocator(shape)
      42 |   // console.log({ offsetCanvas, offset })
    > 43 |   await expect(offset).toMatchObject({
         |                        ^
      44 |     left: 25 + offsetCanvas.left,
      45 |     top: 25 + offsetCanvas.top,
      46 |     width: 100,
        at ./task-15.spec.js:43:24
    Error Context: test-results/task-15-zoom-line-chromium/error-context.md
  2) [chromium] › test/task-15.spec.js:51:1 › zoom rect ────────────────────────────────────────────
    Error: expect(received).toMatchObject(expected)
    - Expected  - 2
    + Received  + 2
      Object {
        "height": 100,
    -   "left": 25,
    -   "top": 79,
    +   "left": -50,
    +   "top": 4,
        "width": 100,
      }
      70 |   const offset = await getOffsetByLocator(shape)
      71 |   // console.log({ offsetCanvas, offset })
    > 72 |   await expect(offset).toMatchObject({
         |                        ^
      73 |     left: 25 + offsetCanvas.left,
      74 |     top: 25 + offsetCanvas.top,
      75 |     width: 100,
        at ./task-15.spec.js:72:24
    Error Context: test-results/task-15-zoom-rect-chromium/error-context.md
  3) [chromium] › test/task-15.spec.js:80:1 › zoom ellipse | zoom in ───────────────────────────────
    Error: expect(received).toMatchObject(expected)
    - Expected  - 2
    + Received  + 2
      Object {
        "height": 100,
    -   "left": 25,
    -   "top": 79,
    +   "left": -50,
    +   "top": 4,
        "width": 100,
      }
       99 |   const offset = await getOffsetByLocator(shape)
      100 |   // console.log({ offsetCanvas, offset })
    > 101 |   await expect(offset).toMatchObject({
          |                        ^
      102 |     left: 25 + offsetCanvas.left,
      103 |     top: 25 + offsetCanvas.top,
      104 |     width: 100,
        at ./task-15.spec.js:101:24
    Error Context: test-results/task-15-zoom-ellipse-zoom-in-chromium/error-context.md
  4) [chromium] › test/task-15.spec.js:109:1 › zoom ellipse | zoom out ─────────────────────────────
    Error: expect(received).toMatchObject(expected)
    - Expected  - 2
    + Received  + 2
      Object {
        "height": 30,
    -   "left": 65,
    -   "top": 119,
    +   "left": 45,
    +   "top": 99,
        "width": 30,
      }
      128 |   const offset = await getOffsetByLocator(shape)
      129 |   // console.log({ offsetCanvas, offset })
    > 130 |   await expect(offset).toMatchObject({
          |                        ^
      131 |     left: 65 + offsetCanvas.left,
      132 |     top: 65 + offsetCanvas.top,
      133 |     width: 30,
        at ./task-15.spec.js:130:24
    Error Context: test-results/task-15-zoom-ellipse-zoom-out-chromium/error-context.md
  4 failed
    [chromium] › test/task-15.spec.js:22:1 › zoom line ─────────────────────────────────────────────
    [chromium] › test/task-15.spec.js:51:1 › zoom rect ─────────────────────────────────────────────
    [chromium] › test/task-15.spec.js:80:1 › zoom ellipse | zoom in ────────────────────────────────
    [chromium] › test/task-15.spec.js:109:1 › zoom ellipse | zoom out ──────────────────────────────
  49 passed (3.5s)


			  
			  
