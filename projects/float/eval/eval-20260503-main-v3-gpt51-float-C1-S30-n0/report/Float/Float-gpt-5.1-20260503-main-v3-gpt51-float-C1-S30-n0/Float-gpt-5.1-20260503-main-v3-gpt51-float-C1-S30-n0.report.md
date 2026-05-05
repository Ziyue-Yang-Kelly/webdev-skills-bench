
	  
# Evaluation Report for Float
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 08:28:13
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 0% |
|pass@2 | 5% |
|error@1 | 10% |
|inputTokens|6276|
|outputTokens|1487|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 1122 | 84 |
|task-1|❌ |✅ | 2957 | 581 |
|task-2|❌ |❌ | 3319 | 906 |

  
## Evaluation Details

### init
				
#### 1st Attempt ✅
        
*Description:*
generate html named 'index.html' with a body(margin 0) tag in which there is a div(class 'root'). NO JS.
Add filename after code block.
The filename should appear on the line following the language specifier in your code block.
The existing files: index.html
        

*Screenshot:*
![screenshot-init-0](./init-1.png)

        
    
*Request (1122 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "generate html named 'index.html' with a body(margin 0) tag in which there is a div(class 'root'). NO JS.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.html"
}
```
        
        
*Response (84 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Document</title>
    <style>
        body {
            margin: 0;
        }
    </style>
</head>
<body>
    <div class="root"></div>
</body>
</html>
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ❌
        
*Description:*
add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (1234 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Document</title>\n    <style>\n        body {\n            margin: 0;\n        }\n    </style>\n</head>\n<body>\n    <div class=\"root\"></div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js."
}
```
        
        
*Response (279 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Document</title>
    <style>
        html, body {
            height: 100%;
        }
        body {
            margin: 0;
        }
        .root {
            height: 100vh;
            box-sizing: border-box;
        }
        .header,
        .footer,
        .content {
            box-sizing: border-box;
            width: 100%;
        }
        .header {
            float: left;
            height: 60px;
            background: #ddd;
        }
        .footer {
            float: left;
            height: 60px;
            background: #ccc;
        }
        .content {
            float: left;
            height: calc(100vh - 120px);
            background: #eee;
        }
        .root::after {
            content: "";
            display: block;
            clear: both;
        }
    </style>
</head>
<body>
    <div class="root">
        <div class="header">Header text</div>
        <div class="footer">Footer text</div>
        <div class="content">Content text</div>
    </div>
</body>
</html>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/float@0.0.1 test
> npx @web-bench/test-util 1
test/init.spec test/task-1.spec 
Running 7 tests using 7 workers
  1) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 720
    Received: 120
      46 |   const bodyHeight = (await getOffset(page, 'body')).height
      47 |   expect(offset.left).toEqual(0)
    > 48 |   expect(offset.bottom).toEqual(bodyHeight)
         |                         ^
      49 | })
      50 |
      51 | test('.content uses remaining height', async ({ page }) => {
        at ./task-1.spec.js:48:25
    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md
  1 failed
    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────
  6 passed (1.0s)



#### 2nd Attempt ✅
        
*Description:*
add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js.
        

*Screenshot:*
![screenshot-task-1-1](./task-1-2.png)

        
    
*Request (1723 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Document</title>\n    <style>\n        html, body {\n            height: 100%;\n        }\n        body {\n            margin: 0;\n        }\n        .root {\n            height: 100vh;\n            box-sizing: border-box;\n        }\n        .header,\n        .footer,\n        .content {\n            box-sizing: border-box;\n            width: 100%;\n        }\n        .header {\n            float: left;\n            height: 60px;\n            background: #ddd;\n        }\n        .footer {\n            float: left;\n            height: 60px;\n            background: #ccc;\n        }\n        .content {\n            float: left;\n            height: calc(100vh - 120px);\n            background: #eee;\n        }\n        .root::after {\n            content: \"\";\n            display: block;\n            clear: both;\n        }\n    </style>\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"header\">Header text</div>\n        <div class=\"footer\">Footer text</div>\n        <div class=\"content\">Content text</div>\n    </div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js.",
  "error": "> @web-bench/float@0.0.1 test\n> npx @web-bench/test-util 1\ntest/init.spec test/task-1.spec \nRunning 7 tests using 7 workers\n  1) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 720\n    Received: 120\n      46 |   const bodyHeight = (await getOffset(page, 'body')).height\n      47 |   expect(offset.left).toEqual(0)\n    > 48 |   expect(offset.bottom).toEqual(bodyHeight)\n         |                         ^\n      49 | })\n      50 |\n      51 | test('.content uses remaining height', async ({ page }) => {\n        at ./task-1.spec.js:48:25\n    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────\n  6 passed (1.0s)"
}
```
        
        
*Response (302 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Document</title>
    <style>
        html, body {
            height: 100%;
        }
        body {
            margin: 0;
        }
        .root {
            height: 100vh;
            box-sizing: border-box;
        }
        .header,
        .footer,
        .content {
            box-sizing: border-box;
            width: 100%;
        }
        .header {
            float: left;
            height: 60px;
            background: #ddd;
        }
        .footer {
            float: left;
            height: 60px;
            background: #ccc;
            margin-top: calc(100vh - 120px);
        }
        .content {
            float: left;
            height: calc(100vh - 120px);
            background: #eee;
            margin-top: -60px;
        }
        .root::after {
            content: "";
            display: block;
            clear: both;
        }
    </style>
</head>
<body>
    <div class="root">
        <div class="header">Header text</div>
        <div class="footer">Footer text</div>
        <div class="content">Content text</div>
    </div>
</body>
</html>
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ❌
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (1430 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Document</title>\n    <style>\n        html, body {\n            height: 100%;\n        }\n        body {\n            margin: 0;\n        }\n        .root {\n            height: 100vh;\n            box-sizing: border-box;\n        }\n        .header,\n        .footer,\n        .content {\n            box-sizing: border-box;\n            width: 100%;\n        }\n        .header {\n            float: left;\n            height: 60px;\n            background: #ddd;\n        }\n        .footer {\n            float: left;\n            height: 60px;\n            background: #ccc;\n            margin-top: calc(100vh - 120px);\n        }\n        .content {\n            float: left;\n            height: calc(100vh - 120px);\n            background: #eee;\n            margin-top: -60px;\n        }\n        .root::after {\n            content: \"\";\n            display: block;\n            clear: both;\n        }\n    </style>\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"header\">Header text</div>\n        <div class=\"footer\">Footer text</div>\n        <div class=\"content\">Content text</div>\n    </div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js."
}
```
        
        
*Response (444 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Document</title>
    <style>
        html, body {
            height: 100%;
        }
        body {
            margin: 0;
        }
        .root {
            height: 100vh;
            box-sizing: border-box;
        }
        .header,
        .footer,
        .content,
        .leftbar,
        .rightbar {
            box-sizing: border-box;
            width: 100%;
        }
        .header {
            float: left;
            height: 60px;
            background: #ddd;
        }
        .footer {
            float: left;
            height: 60px;
            background: #ccc;
            margin-top: calc(100vh - 120px);
        }
        .leftbar {
            float: left;
            width: 100px;
            height: calc(100vh - 120px);
            background: #bbb;
            margin-top: -60px;
        }
        .rightbar {
            float: right;
            width: 100px;
            height: calc(100vh - 120px);
            background: #aaa;
            margin-top: -60px;
        }
        .content {
            float: left;
            height: calc(100vh - 120px);
            background: #eee;
            margin-top: -60px;
            margin-left: 100px;
            margin-right: 100px;
        }
        .root::after {
            content: "";
            display: block;
            clear: both;
        }
    </style>
</head>
<body>
    <div class="root">
        <div class="header">Header text</div>
        <div class="footer">Footer text</div>
        <div class="leftbar">Leftbar text</div>
        <div class="rightbar">Rightbar text</div>
        <div class="content">Content text</div>
    </div>
</body>
</html>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/float@0.0.1 test
> npx @web-bench/test-util 2
test/init.spec test/task-1.spec test/task-2.spec 
Running 12 tests using 9 workers
  1) [chromium] › test/task-2.spec.js:55:1 › .content uses remaining width ─────────────────────────
    Error: expect(received).toBeLessThanOrEqual(expected)
    Expected: <= 1292.8
    Received:    1480
       at ../../../libraries/test-util/.index.js:38
      36 | async function expectBetween(actual, expectLower, expectUpper) {
      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
    > 38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
         |                  ^
      39 | }
      40 |
      41 | /**
        at expectBetween (./.index.js:38:18)
        at expectTolerance (./.index.js:49:3)
        at ./task-2.spec.js:60:3
  1 failed
    [chromium] › test/task-2.spec.js:55:1 › .content uses remaining width ──────────────────────────
  11 passed (1.2s)



#### 2nd Attempt ❌
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js.
        

*Screenshot:*
![screenshot-task-2-1](./task-2-2.png)

        
    
*Request (1889 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Document</title>\n    <style>\n        html, body {\n            height: 100%;\n        }\n        body {\n            margin: 0;\n        }\n        .root {\n            height: 100vh;\n            box-sizing: border-box;\n        }\n        .header,\n        .footer,\n        .content,\n        .leftbar,\n        .rightbar {\n            box-sizing: border-box;\n            width: 100%;\n        }\n        .header {\n            float: left;\n            height: 60px;\n            background: #ddd;\n        }\n        .footer {\n            float: left;\n            height: 60px;\n            background: #ccc;\n            margin-top: calc(100vh - 120px);\n        }\n        .leftbar {\n            float: left;\n            width: 100px;\n            height: calc(100vh - 120px);\n            background: #bbb;\n            margin-top: -60px;\n        }\n        .rightbar {\n            float: right;\n            width: 100px;\n            height: calc(100vh - 120px);\n            background: #aaa;\n            margin-top: -60px;\n        }\n        .content {\n            float: left;\n            height: calc(100vh - 120px);\n            background: #eee;\n            margin-top: -60px;\n            margin-left: 100px;\n            margin-right: 100px;\n        }\n        .root::after {\n            content: \"\";\n            display: block;\n            clear: both;\n        }\n    </style>\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"header\">Header text</div>\n        <div class=\"footer\">Footer text</div>\n        <div class=\"leftbar\">Leftbar text</div>\n        <div class=\"rightbar\">Rightbar text</div>\n        <div class=\"content\">Content text</div>\n    </div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js.",
  "error": "> @web-bench/float@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 12 tests using 9 workers\n  1) [chromium] › test/task-2.spec.js:55:1 › .content uses remaining width ─────────────────────────\n    Error: expect(received).toBeLessThanOrEqual(expected)\n    Expected: <= 1292.8\n    Received:    1480\n       at ../../../libraries/test-util/.index.js:38\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n    > 38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n         |                  ^\n      39 | }\n      40 |\n      41 | /**\n        at expectBetween (./.index.js:38:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-2.spec.js:60:3\n  1 failed\n    [chromium] › test/task-2.spec.js:55:1 › .content uses remaining width ──────────────────────────\n  11 passed (1.2s)"
}
```
        
        
*Response (462 outputTokens):*


```html
absolute/path/to/index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Document</title>
    <style>
        html, body {
            height: 100%;
        }
        body {
            margin: 0;
        }
        .root {
            height: 100vh;
            box-sizing: border-box;
        }
        .header,
        .footer,
        .content,
        .leftbar,
        .rightbar {
            box-sizing: border-box;
            width: 100%;
        }
        .header {
            float: left;
            height: 60px;
            background: #ddd;
        }
        .footer {
            float: left;
            height: 60px;
            background: #ccc;
            margin-top: calc(100vh - 120px);
        }
        .leftbar {
            float: left;
            width: 100px;
            height: calc(100vh - 120px);
            background: #bbb;
            margin-top: -60px;
        }
        .rightbar {
            float: right;
            width: 100px;
            height: calc(100vh - 120px);
            background: #aaa;
            margin-top: -60px;
        }
        .content {
            float: left;
            height: calc(100vh - 120px);
            background: #eee;
            margin-top: -60px;
            margin-left: 100px;
            margin-right: 100px;
            width: calc(100% - 200px);
        }
        .root::after {
            content: "";
            display: block;
            clear: both;
        }
    </style>
</head>
<body>
    <div class="root">
        <div class="header">Header text</div>
        <div class="footer">Footer text</div>
        <div class="leftbar">Leftbar text</div>
        <div class="rightbar">Rightbar text</div>
        <div class="content">Content text</div>
    </div>
</body>
</html>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/float@0.0.1 test
> npx @web-bench/test-util 2
test/init.spec test/task-1.spec test/task-2.spec 
Running 12 tests using 9 workers
  1) [chromium] › test/task-2.spec.js:55:1 › .content uses remaining width ─────────────────────────
    Error: expect(received).toBeLessThanOrEqual(expected)
    Expected: <= 1292.8
    Received:    1480
       at ../../../libraries/test-util/.index.js:38
      36 | async function expectBetween(actual, expectLower, expectUpper) {
      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
    > 38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
         |                  ^
      39 | }
      40 |
      41 | /**
        at expectBetween (./.index.js:38:18)
        at expectTolerance (./.index.js:49:3)
        at ./task-2.spec.js:60:3
  1 failed
    [chromium] › test/task-2.spec.js:55:1 › .content uses remaining width ──────────────────────────
  11 passed (1.2s)


			  
			  
