
	  
# Evaluation Report for Float
  
* Model: deepseek-v4-flash


* Tasks: 20
  
* Exported: 2026/04/28 04:47:43
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 0% |
|pass@2 | 0% |
|error@1 | 5% |
|inputTokens|1529|
|outputTokens|706|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 352 | 94 |
|task-1|❌ |❌ | 1529 | 706 |

  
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

        
    
*Request (352 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "generate html named 'index.html' with a body(margin 0) tag in which there is a div(class 'root'). NO JS.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.html"
}
```
        
        
*Response (94 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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

        
    
*Request (485 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <style>\n        body {\n            margin: 0;\n        }\n    </style>\n</head>\n<body>\n    <div class=\"root\"></div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js."
}
```
        
        
*Response (354 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
        body {
            margin: 0;
        }
        html, body {
            height: 100%;
        }
        .root {
            width: 100%;
            height: 100vh;
            box-sizing: border-box;
        }
        .header {
            float: left;
            width: 100%;
            height: 60px;
            box-sizing: border-box;
            background: #f0f0f0;
            border-bottom: 1px solid #ccc;
        }
        .footer {
            float: left;
            width: 100%;
            height: 60px;
            box-sizing: border-box;
            background: #f0f0f0;
            border-top: 1px solid #ccc;
            margin-top: -60px;
            clear: both;
        }
        .content {
            float: left;
            width: 100%;
            height: calc(100vh - 120px);
            box-sizing: border-box;
            background: #fff;
            padding: 20px;
            overflow: auto;
        }
    </style>
</head>
<body>
    <div class="root">
        <div class="header">Header - Fixed at top</div>
        <div class="content">Content area - fills remaining space</div>
        <div class="footer">Footer - Fixed at bottom</div>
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
    Received: 660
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
  6 passed (2.2s)



#### 2nd Attempt ❌
        
*Description:*
add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js.
        

*Screenshot:*
![screenshot-task-1-1](./task-1-2.png)

        
    
*Request (1044 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <style>\n        body {\n            margin: 0;\n        }\n        html, body {\n            height: 100%;\n        }\n        .root {\n            width: 100%;\n            height: 100vh;\n            box-sizing: border-box;\n        }\n        .header {\n            float: left;\n            width: 100%;\n            height: 60px;\n            box-sizing: border-box;\n            background: #f0f0f0;\n            border-bottom: 1px solid #ccc;\n        }\n        .footer {\n            float: left;\n            width: 100%;\n            height: 60px;\n            box-sizing: border-box;\n            background: #f0f0f0;\n            border-top: 1px solid #ccc;\n            margin-top: -60px;\n            clear: both;\n        }\n        .content {\n            float: left;\n            width: 100%;\n            height: calc(100vh - 120px);\n            box-sizing: border-box;\n            background: #fff;\n            padding: 20px;\n            overflow: auto;\n        }\n    </style>\n</head>\n<body>\n    <div class=\"root\">\n        <div class=\"header\">Header - Fixed at top</div>\n        <div class=\"content\">Content area - fills remaining space</div>\n        <div class=\"footer\">Footer - Fixed at bottom</div>\n    </div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE css float only, NO css flex, grid and position, NO js.",
  "error": "> @web-bench/float@0.0.1 test\n> npx @web-bench/test-util 1\ntest/init.spec test/task-1.spec \nRunning 7 tests using 7 workers\n  1) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 720\n    Received: 660\n      46 |   const bodyHeight = (await getOffset(page, 'body')).height\n      47 |   expect(offset.left).toEqual(0)\n    > 48 |   expect(offset.bottom).toEqual(bodyHeight)\n         |                         ^\n      49 | })\n      50 |\n      51 | test('.content uses remaining height', async ({ page }) => {\n        at ./task-1.spec.js:48:25\n    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────\n  6 passed (2.2s)"
}
```
        
        
*Response (352 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
        body {
            margin: 0;
        }
        html, body {
            height: 100%;
        }
        .root {
            width: 100%;
            height: 100vh;
            box-sizing: border-box;
        }
        .header {
            float: left;
            width: 100%;
            height: 60px;
            box-sizing: border-box;
            background: #f0f0f0;
            border-bottom: 1px solid #ccc;
        }
        .footer {
            float: left;
            width: 100%;
            height: 60px;
            box-sizing: border-box;
            background: #f0f0f0;
            border-top: 1px solid #ccc;
            margin-top: -60px;
            clear: both;
        }
        .content {
            float: left;
            width: 100%;
            height: calc(100vh - 120px);
            box-sizing: border-box;
            background: #fff;
            padding: 20px;
            overflow: auto;
        }
    </style>
</head>
<body>
    <div class="root">
        <div class="header">Header - Fixed at top</div>
        <div class="content">Content area - fills remaining space</div>
        <div class="footer">Footer - Fixed at bottom</div>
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
    Received: 660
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
  6 passed (3.5s)


			  
			  
