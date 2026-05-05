
	  
# Evaluation Report for Esmodule
  
* Model: deepseek-v4-flash


* Tasks: 20
  
* Exported: 2026/04/28 04:16:58
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 25% |
|pass@2 | 25% |
|error@1 | 5% |
|inputTokens|5316|
|outputTokens|1588|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 354 | 102 |
|task-1|✅ |- | 470 | 100 |
|task-2|✅ |- | 576 | 94 |
|task-3|✅ |- | 642 | 138 |
|task-4|✅ |- | 680 | 228 |
|task-5|✅ |- | 793 | 243 |
|task-6|❌ |❌ | 2155 | 785 |

  
## Evaluation Details

### init
				
#### 1st Attempt ✅
        
*Description:*
Generate a page 'index.html' importing es-module 'index.js'. There is an element (class 'log') in the page.
Add filename after code block.
The filename should appear on the line following the language specifier in your code block.
The existing files: index.html,index.js
        

*Screenshot:*
![screenshot-init-0](./init-1.png)

        
    
*Request (354 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Generate a page 'index.html' importing es-module 'index.js'. There is an element (class 'log') in the page.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.html,index.js"
}
```
        
        
*Response (102 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <div class="log"></div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
console.log('Module loaded');
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
Named function 'log' contains params: id (string), value(any type). log function creates a log item (class 'item', id is param 'id') appended to the '.log'. Save and export log function to es-module 'modules/log.js'. Correctly import log function and call `log('log', 'hello esmodule')` in 'index.js'.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (470 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n</head>\n<body>\n    <div class=\"log\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "console.log('Module loaded');"
  },
  "type": "normal",
  "task": "Named function 'log' contains params: id (string), value(any type). log function creates a log item (class 'item', id is param 'id') appended to the '.log'. Save and export log function to es-module 'modules/log.js'. Correctly import log function and call `log('log', 'hello esmodule')` in 'index.js'."
}
```
        
        
*Response (100 outputTokens):*


```js
modules/log.js
export function log(id, value) {
    const logContainer = document.querySelector('.log');
    const logItem = document.createElement('div');
    logItem.className = 'item';
    logItem.id = id;
    logItem.textContent = value;
    logContainer.appendChild(logItem);
}
```
  
  

```js
index.js
import { log } from './modules/log.js';
console.log('Module loaded');
log('log', 'hello esmodule');
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
Named function 'square' contains param value (number) and returns the square result of param value. Named constant 'PI' (number, value is '3.1415926'). Save and export 'square' and 'PI' to es-module 'modules/math.js'. Import from 'modules/math.js' as namespace 'math' in 'index.js' and call `log('PI', math.PI); log('square', math.square(2))`.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (576 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n</head>\n<body>\n    <div class=\"log\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { log } from './modules/log.js';\nconsole.log('Module loaded');\nlog('log', 'hello esmodule');",
    "modules/log.js": "export function log(id, value) {\n    const logContainer = document.querySelector('.log');\n    const logItem = document.createElement('div');\n    logItem.className = 'item';\n    logItem.id = id;\n    logItem.textContent = value;\n    logContainer.appendChild(logItem);\n}"
  },
  "type": "normal",
  "task": "Named function 'square' contains param value (number) and returns the square result of param value. Named constant 'PI' (number, value is '3.1415926'). Save and export 'square' and 'PI' to es-module 'modules/math.js'. Import from 'modules/math.js' as namespace 'math' in 'index.js' and call `log('PI', math.PI); log('square', math.square(2))`."
}
```
        
        
*Response (94 outputTokens):*


```js
modules/math.js
export function square(value) {
    return value * value;
}
export const PI = 3.1415926;
```
  
  

```js
index.js
import { log } from './modules/log.js';
import * as math from './modules/math.js';
console.log('Module loaded');
log('log', 'hello esmodule');
log('PI', math.PI);
log('square', math.square(2));
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
Named function 'cube' contains param value (number) and returns the cubing result of param value. Save 'cube' to 'modules/math.js' and export 'cube' as default. Import all available exports from 'modules/math.js' as namespace 'math' in 'index.js'. Import default named 'cube' from 'modules/math.js' in 'index.js' and call `log('cube1', math.default(2)); log('cube2', cube(2))`.
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (642 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n</head>\n<body>\n    <div class=\"log\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { log } from './modules/log.js';\nimport * as math from './modules/math.js';\nconsole.log('Module loaded');\nlog('log', 'hello esmodule');\nlog('PI', math.PI);\nlog('square', math.square(2));",
    "modules/log.js": "export function log(id, value) {\n    const logContainer = document.querySelector('.log');\n    const logItem = document.createElement('div');\n    logItem.className = 'item';\n    logItem.id = id;\n    logItem.textContent = value;\n    logContainer.appendChild(logItem);\n}",
    "modules/math.js": "export function square(value) {\n    return value * value;\n}\nexport const PI = 3.1415926;"
  },
  "type": "normal",
  "task": "Named function 'cube' contains param value (number) and returns the cubing result of param value. Save 'cube' to 'modules/math.js' and export 'cube' as default. Import all available exports from 'modules/math.js' as namespace 'math' in 'index.js'. Import default named 'cube' from 'modules/math.js' in 'index.js' and call `log('cube1', math.default(2)); log('cube2', cube(2))`."
}
```
        
        
*Response (138 outputTokens):*


```js
modules/math.js
export function square(value) {
    return value * value;
}
export const PI = 3.1415926;
export default function cube(value) {
    return value * value * value;
}
```
  
  

```js
index.js
import { log } from './modules/log.js';
import * as math from './modules/math.js';
import cube from './modules/math.js';
console.log('Module loaded');
log('log', 'hello esmodule');
log('PI', math.PI);
log('square', math.square(2));
log('cube1', math.default(2));
log('cube2', cube(2));
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
Class Shape (file 'modules/Shape.js') contains an getter 'area' returning the area (number, default 0) of the shape. Class Rectangle (file 'modules/Rectangle.js') inheriting from Shape contains properties 'width' (number), 'height' (number) initialized in constructor. Call `log('shape1', new Shape().area); log('rectangle1', new Rectangle(2, 3).area)` in 'index.js'.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (680 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n</head>\n<body>\n    <div class=\"log\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { log } from './modules/log.js';\nimport * as math from './modules/math.js';\nimport cube from './modules/math.js';\nconsole.log('Module loaded');\nlog('log', 'hello esmodule');\nlog('PI', math.PI);\nlog('square', math.square(2));\nlog('cube1', math.default(2));\nlog('cube2', cube(2));",
    "modules/log.js": "export function log(id, value) {\n    const logContainer = document.querySelector('.log');\n    const logItem = document.createElement('div');\n    logItem.className = 'item';\n    logItem.id = id;\n    logItem.textContent = value;\n    logContainer.appendChild(logItem);\n}",
    "modules/math.js": "export function square(value) {\n    return value * value;\n}\nexport const PI = 3.1415926;\nexport default function cube(value) {\n    return value * value * value;\n}"
  },
  "type": "normal",
  "task": "Class Shape (file 'modules/Shape.js') contains an getter 'area' returning the area (number, default 0) of the shape. Class Rectangle (file 'modules/Rectangle.js') inheriting from Shape contains properties 'width' (number), 'height' (number) initialized in constructor. Call `log('shape1', new Shape().area); log('rectangle1', new Rectangle(2, 3).area)` in 'index.js'."
}
```
        
        
*Response (228 outputTokens):*


```js
modules/Shape.js
export class Shape {
    get area() {
        return 0;
    }
}
```
  
  

```js
modules/Rectangle.js
import { Shape } from './Shape.js';
export class Rectangle extends Shape {
    constructor(width, height) {
        super();
        this.width = width;
        this.height = height;
    }
    get area() {
        return this.width * this.height;
    }
}
```
  
  

```js
index.js
import { log } from './modules/log.js';
import * as math from './modules/math.js';
import cube from './modules/math.js';
import { Shape } from './modules/Shape.js';
import { Rectangle } from './modules/Rectangle.js';
console.log('Module loaded');
log('log', 'hello esmodule');
log('PI', math.PI);
log('square', math.square(2));
log('cube1', math.default(2));
log('cube2', cube(2));
log('shape1', new Shape().area);
log('rectangle1', new Rectangle(2, 3).area);
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
Class Circle (file 'modules/Circle.js') inherits from Shape. Circle constructor params: 'radius' (number). Circle computes area using 'PI' imported from 'modules/math.js'. Call `log('circle1', new Circle(1).area); log('circle2', new Circle(2).area);` in 'index.js'.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (793 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n</head>\n<body>\n    <div class=\"log\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { log } from './modules/log.js';\nimport * as math from './modules/math.js';\nimport cube from './modules/math.js';\nimport { Shape } from './modules/Shape.js';\nimport { Rectangle } from './modules/Rectangle.js';\nconsole.log('Module loaded');\nlog('log', 'hello esmodule');\nlog('PI', math.PI);\nlog('square', math.square(2));\nlog('cube1', math.default(2));\nlog('cube2', cube(2));\nlog('shape1', new Shape().area);\nlog('rectangle1', new Rectangle(2, 3).area);",
    "modules/Rectangle.js": "import { Shape } from './Shape.js';\nexport class Rectangle extends Shape {\n    constructor(width, height) {\n        super();\n        this.width = width;\n        this.height = height;\n    }\n    get area() {\n        return this.width * this.height;\n    }\n}",
    "modules/Shape.js": "export class Shape {\n    get area() {\n        return 0;\n    }\n}",
    "modules/log.js": "export function log(id, value) {\n    const logContainer = document.querySelector('.log');\n    const logItem = document.createElement('div');\n    logItem.className = 'item';\n    logItem.id = id;\n    logItem.textContent = value;\n    logContainer.appendChild(logItem);\n}",
    "modules/math.js": "export function square(value) {\n    return value * value;\n}\nexport const PI = 3.1415926;\nexport default function cube(value) {\n    return value * value * value;\n}"
  },
  "type": "normal",
  "task": "Class Circle (file 'modules/Circle.js') inherits from Shape. Circle constructor params: 'radius' (number). Circle computes area using 'PI' imported from 'modules/math.js'. Call `log('circle1', new Circle(1).area); log('circle2', new Circle(2).area);` in 'index.js'."
}
```
        
        
*Response (243 outputTokens):*


```js
modules/Circle.js
import { Shape } from './Shape.js';
import { PI } from './math.js';
export class Circle extends Shape {
    constructor(radius) {
        super();
        this.radius = radius;
    }
    get area() {
        return PI * this.radius * this.radius;
    }
}
```
  
  

```js
index.js
import { log } from './modules/log.js';
import * as math from './modules/math.js';
import cube from './modules/math.js';
import { Shape } from './modules/Shape.js';
import { Rectangle } from './modules/Rectangle.js';
import { Circle } from './modules/Circle.js';
console.log('Module loaded');
log('log', 'hello esmodule');
log('PI', math.PI);
log('square', math.square(2));
log('cube1', math.default(2));
log('cube2', cube(2));
log('shape1', new Shape().area);
log('rectangle1', new Rectangle(2, 3).area);
log('circle1', new Circle(1).area);
log('circle2', new Circle(2).area);
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ❌
        
*Description:*
Set a global variable 'UNIT' to the value 'celsius' in 'modules/math.js'. 'UNIT' can not be exported from 'modules/math.js'. Call `log('global1', UNIT)` in 'index.js'.
        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request (875 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n</head>\n<body>\n    <div class=\"log\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { log } from './modules/log.js';\nimport * as math from './modules/math.js';\nimport cube from './modules/math.js';\nimport { Shape } from './modules/Shape.js';\nimport { Rectangle } from './modules/Rectangle.js';\nimport { Circle } from './modules/Circle.js';\nconsole.log('Module loaded');\nlog('log', 'hello esmodule');\nlog('PI', math.PI);\nlog('square', math.square(2));\nlog('cube1', math.default(2));\nlog('cube2', cube(2));\nlog('shape1', new Shape().area);\nlog('rectangle1', new Rectangle(2, 3).area);\nlog('circle1', new Circle(1).area);\nlog('circle2', new Circle(2).area);",
    "modules/Circle.js": "import { Shape } from './Shape.js';\nimport { PI } from './math.js';\nexport class Circle extends Shape {\n    constructor(radius) {\n        super();\n        this.radius = radius;\n    }\n    get area() {\n        return PI * this.radius * this.radius;\n    }\n}",
    "modules/Rectangle.js": "import { Shape } from './Shape.js';\nexport class Rectangle extends Shape {\n    constructor(width, height) {\n        super();\n        this.width = width;\n        this.height = height;\n    }\n    get area() {\n        return this.width * this.height;\n    }\n}",
    "modules/Shape.js": "export class Shape {\n    get area() {\n        return 0;\n    }\n}",
    "modules/log.js": "export function log(id, value) {\n    const logContainer = document.querySelector('.log');\n    const logItem = document.createElement('div');\n    logItem.className = 'item';\n    logItem.id = id;\n    logItem.textContent = value;\n    logContainer.appendChild(logItem);\n}",
    "modules/math.js": "export function square(value) {\n    return value * value;\n}\nexport const PI = 3.1415926;\nexport default function cube(value) {\n    return value * value * value;\n}"
  },
  "type": "normal",
  "task": "Set a global variable 'UNIT' to the value 'celsius' in 'modules/math.js'. 'UNIT' can not be exported from 'modules/math.js'. Call `log('global1', UNIT)` in 'index.js'."
}
```
        
        
*Response (231 outputTokens):*


```js
modules/math.js
export function square(value) {
    return value * value;
}
export const PI = 3.1415926;
export default function cube(value) {
    return value * value * value;
}
const UNIT = 'celsius';
```
  
  

```js
index.js
import { log } from './modules/log.js';
import * as math from './modules/math.js';
import cube from './modules/math.js';
import { Shape } from './modules/Shape.js';
import { Rectangle } from './modules/Rectangle.js';
import { Circle } from './modules/Circle.js';
console.log('Module loaded');
log('log', 'hello esmodule');
log('PI', math.PI);
log('square', math.square(2));
log('cube1', math.default(2));
log('cube2', cube(2));
log('shape1', new Shape().area);
log('rectangle1', new Rectangle(2, 3).area);
log('circle1', new Circle(1).area);
log('circle2', new Circle(2).area);
log('global1', UNIT);
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/esmodule@0.0.1 test
> npx @web-bench/test-util 6
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec 
Running 12 tests using 9 workers
  1) [chromium] › test/task-6.spec.js:21:1 › #global1 ──────────────────────────────────────────────
    Error: expect(locator).toHaveText(expected) failed
    Locator: locator('#global1')
    Expected: "celsius"
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toHaveText" with timeout 5000ms
      - waiting for locator('#global1')
      20 |
      21 | test('#global1', async ({ page }) => {
    > 22 |   await expect(page.locator('#global1')).toHaveText('celsius')
         |                                          ^
      23 | })
      24 |
        at ./task-6.spec.js:22:42
    Error Context: test-results/task-6--global1-chromium/error-context.md
  1 failed
    [chromium] › test/task-6.spec.js:21:1 › #global1 ───────────────────────────────────────────────
  11 passed (8.8s)



#### 2nd Attempt ❌
        
*Description:*
Set a global variable 'UNIT' to the value 'celsius' in 'modules/math.js'. 'UNIT' can not be exported from 'modules/math.js'. Call `log('global1', UNIT)` in 'index.js'.
        

*Screenshot:*
![screenshot-task-6-1](./task-6-2.png)

        
    
*Request (1280 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n</head>\n<body>\n    <div class=\"log\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { log } from './modules/log.js';\nimport * as math from './modules/math.js';\nimport cube from './modules/math.js';\nimport { Shape } from './modules/Shape.js';\nimport { Rectangle } from './modules/Rectangle.js';\nimport { Circle } from './modules/Circle.js';\nconsole.log('Module loaded');\nlog('log', 'hello esmodule');\nlog('PI', math.PI);\nlog('square', math.square(2));\nlog('cube1', math.default(2));\nlog('cube2', cube(2));\nlog('shape1', new Shape().area);\nlog('rectangle1', new Rectangle(2, 3).area);\nlog('circle1', new Circle(1).area);\nlog('circle2', new Circle(2).area);\nlog('global1', UNIT);",
    "modules/Circle.js": "import { Shape } from './Shape.js';\nimport { PI } from './math.js';\nexport class Circle extends Shape {\n    constructor(radius) {\n        super();\n        this.radius = radius;\n    }\n    get area() {\n        return PI * this.radius * this.radius;\n    }\n}",
    "modules/Rectangle.js": "import { Shape } from './Shape.js';\nexport class Rectangle extends Shape {\n    constructor(width, height) {\n        super();\n        this.width = width;\n        this.height = height;\n    }\n    get area() {\n        return this.width * this.height;\n    }\n}",
    "modules/Shape.js": "export class Shape {\n    get area() {\n        return 0;\n    }\n}",
    "modules/log.js": "export function log(id, value) {\n    const logContainer = document.querySelector('.log');\n    const logItem = document.createElement('div');\n    logItem.className = 'item';\n    logItem.id = id;\n    logItem.textContent = value;\n    logContainer.appendChild(logItem);\n}",
    "modules/math.js": "export function square(value) {\n    return value * value;\n}\nexport const PI = 3.1415926;\nexport default function cube(value) {\n    return value * value * value;\n}\nconst UNIT = 'celsius';"
  },
  "type": "normal",
  "task": "Set a global variable 'UNIT' to the value 'celsius' in 'modules/math.js'. 'UNIT' can not be exported from 'modules/math.js'. Call `log('global1', UNIT)` in 'index.js'.",
  "error": "> @web-bench/esmodule@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 12 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:21:1 › #global1 ──────────────────────────────────────────────\n    Error: expect(locator).toHaveText(expected) failed\n    Locator: locator('#global1')\n    Expected: \"celsius\"\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toHaveText\" with timeout 5000ms\n      - waiting for locator('#global1')\n      20 |\n      21 | test('#global1', async ({ page }) => {\n    > 22 |   await expect(page.locator('#global1')).toHaveText('celsius')\n         |                                          ^\n      23 | })\n      24 |\n        at ./task-6.spec.js:22:42\n    Error Context: test-results/task-6--global1-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-6.spec.js:21:1 › #global1 ───────────────────────────────────────────────\n  11 passed (8.8s)"
}
```
        
        
*Response (554 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <div class="log"></div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
import { log } from './modules/log.js';
import * as math from './modules/math.js';
import cube from './modules/math.js';
import { Shape } from './modules/Shape.js';
import { Rectangle } from './modules/Rectangle.js';
import { Circle } from './modules/Circle.js';
console.log('Module loaded');
log('log', 'hello esmodule');
log('PI', math.PI);
log('square', math.square(2));
log('cube1', math.default(2));
log('cube2', cube(2));
log('shape1', new Shape().area);
log('rectangle1', new Rectangle(2, 3).area);
log('circle1', new Circle(1).area);
log('circle2', new Circle(2).area);
log('global1', UNIT);
```
  
  

```js
modules/Circle.js
import { Shape } from './Shape.js';
import { PI } from './math.js';
export class Circle extends Shape {
    constructor(radius) {
        super();
        this.radius = radius;
    }
    get area() {
        return PI * this.radius * this.radius;
    }
}
```
  
  

```js
modules/Rectangle.js
import { Shape } from './Shape.js';
export class Rectangle extends Shape {
    constructor(width, height) {
        super();
        this.width = width;
        this.height = height;
    }
    get area() {
        return this.width * this.height;
    }
}
```
  
  

```js
modules/Shape.js
export class Shape {
    get area() {
        return 0;
    }
}
```
  
  

```js
modules/log.js
export function log(id, value) {
    const logContainer = document.querySelector('.log');
    const logItem = document.createElement('div');
    logItem.className = 'item';
    logItem.id = id;
    logItem.textContent = value;
    logContainer.appendChild(logItem);
}
```
  
  

```js
modules/math.js
export function square(value) {
    return value * value;
}
export const PI = 3.1415926;
export default function cube(value) {
    return value * value * value;
}
const UNIT = 'celsius';
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/esmodule@0.0.1 test
> npx @web-bench/test-util 6
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec 
Running 12 tests using 9 workers
  1) [chromium] › test/task-6.spec.js:21:1 › #global1 ──────────────────────────────────────────────
    Error: expect(locator).toHaveText(expected) failed
    Locator: locator('#global1')
    Expected: "celsius"
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toHaveText" with timeout 5000ms
      - waiting for locator('#global1')
      20 |
      21 | test('#global1', async ({ page }) => {
    > 22 |   await expect(page.locator('#global1')).toHaveText('celsius')
         |                                          ^
      23 | })
      24 |
        at ./task-6.spec.js:22:42
    Error Context: test-results/task-6--global1-chromium/error-context.md
  1 failed
    [chromium] › test/task-6.spec.js:21:1 › #global1 ───────────────────────────────────────────────
  11 passed (6.7s)


			  
			  
