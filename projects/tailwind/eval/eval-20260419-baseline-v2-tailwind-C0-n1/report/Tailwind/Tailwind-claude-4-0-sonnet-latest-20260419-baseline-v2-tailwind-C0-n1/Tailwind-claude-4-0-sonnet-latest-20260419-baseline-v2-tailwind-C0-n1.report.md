
	  
# Evaluation Report for Tailwind
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/20 05:09:24
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|2627|
|outputTokens|1059|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 423 | 120 |
|task-1|✅ |- | 564 | 243 |
|task-2|❌ |❌ | 2063 | 816 |

  
## Evaluation Details

### init
				
#### 1st Attempt ✅
        
*Description:*
generate html named 'index.html' with a body(margin 0) tag in which there is a div(class 'root'). 'index.html' uses './assets/tailwind-css.js'.
Add filename after code block.
The filename should appear on the line following the language specifier in your code block.
The existing files: index.html
        

*Screenshot:*
![screenshot-init-0](./init-1.png)

        
    
*Request (423 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "generate html named 'index.html' with a body(margin 0) tag in which there is a div(class 'root'). 'index.html' uses './assets/tailwind-css.js'.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.html"
}
```
        
        
*Response (120 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <script src="./assets/tailwind-css.js"></script>
</head>
<body style="margin: 0;">
    <div class="root"></div>
</body>
</html>
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE tailwind grid only, NO flex, float and position, NO js.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (564 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <script src=\"./assets/tailwind-css.js\"></script>\n</head>\n<body style=\"margin: 0;\">\n    <div class=\"root\"></div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE tailwind grid only, NO flex, float and position, NO js."
}
```
        
        
*Response (243 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <script src="./assets/tailwind-css.js"></script>
</head>
<body style="margin: 0;">
    <div class="root h-screen grid grid-rows-[auto_1fr_auto]">
        <div class="header bg-blue-500 text-white p-4">
            This is the header content
        </div>
        <div class="content bg-gray-100 p-4 overflow-auto">
            This is the main content area that takes up the remaining space
        </div>
        <div class="footer bg-gray-800 text-white p-4">
            This is the footer content
        </div>
    </div>
</body>
</html>
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ❌
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (652 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <script src=\"./assets/tailwind-css.js\"></script>\n</head>\n<body style=\"margin: 0;\">\n    <div class=\"root h-screen grid grid-rows-[auto_1fr_auto]\">\n        <div class=\"header bg-blue-500 text-white p-4\">\n            This is the header content\n        </div>\n        <div class=\"content bg-gray-100 p-4 overflow-auto\">\n            This is the main content area that takes up the remaining space\n        </div>\n        <div class=\"footer bg-gray-800 text-white p-4\">\n            This is the footer content\n        </div>\n    </div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only."
}
```
        
        
*Response (408 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <script src="./assets/tailwind-css.js"></script>
</head>
<body style="margin: 0;">
    <div class="root h-screen grid grid-rows-[auto_1fr_auto] grid-cols-[200px_1fr_200px]">
        <div class="leftbar bg-green-500 text-white p-4 row-start-1 row-end-4 col-start-1 col-end-2">
            This is the left sidebar content
        </div>
        <div class="header bg-blue-500 text-white p-4 col-start-2 col-end-3">
            This is the header content
        </div>
        <div class="content bg-gray-100 p-4 overflow-auto col-start-2 col-end-3">
            This is the main content area that takes up the remaining space
        </div>
        <div class="footer bg-gray-800 text-white p-4 col-start-2 col-end-3">
            This is the footer content
        </div>
        <div class="rightbar bg-red-500 text-white p-4 row-start-1 row-end-4 col-start-3 col-end-4">
            This is the right sidebar content
        </div>
    </div>
</body>
</html>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/tailwind@0.0.1 test
> npx @web-bench/test-util 2
test/init.spec test/task-1.spec test/task-2.spec 
Running 11 tests using 9 workers
  1) [chromium] › test/task-1.spec.js:38:1 › .header fixed top ─────────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 0
    Received: 200
      39 |   const offset = await getOffset(page, '.header')
      40 |   expect(offset.top).toEqual(0)
    > 41 |   expect(offset.left).toEqual(0)
         |                       ^
      42 | })
      43 |
      44 | test('.footer fixed bottom', async ({ page }) => {
        at ./task-1.spec.js:41:23
    Error Context: test-results/test-task-1--header-fixed-top-chromium/error-context.md
  2) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 0
    Received: 200
      45 |   const offset = await getOffset(page, '.footer')
      46 |   const bodyHeight = (await getOffset(page, 'body')).height
    > 47 |   expect(offset.left).toEqual(0)
         |                       ^
      48 |   expect(offset.bottom).toEqual(bodyHeight)
      49 | })
      50 |
        at ./task-1.spec.js:47:23
    Error Context: test-results/test-task-1--footer-fixed-bottom-chromium/error-context.md
  2 failed
    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────
    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────
  9 passed (3.7s)



#### 2nd Attempt ❌
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-2-1](./task-2-2.png)

        
    
*Request (1411 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Document</title>\n    <script src=\"./assets/tailwind-css.js\"></script>\n</head>\n<body style=\"margin: 0;\">\n    <div class=\"root h-screen grid grid-rows-[auto_1fr_auto] grid-cols-[200px_1fr_200px]\">\n        <div class=\"leftbar bg-green-500 text-white p-4 row-start-1 row-end-4 col-start-1 col-end-2\">\n            This is the left sidebar content\n        </div>\n        <div class=\"header bg-blue-500 text-white p-4 col-start-2 col-end-3\">\n            This is the header content\n        </div>\n        <div class=\"content bg-gray-100 p-4 overflow-auto col-start-2 col-end-3\">\n            This is the main content area that takes up the remaining space\n        </div>\n        <div class=\"footer bg-gray-800 text-white p-4 col-start-2 col-end-3\">\n            This is the footer content\n        </div>\n        <div class=\"rightbar bg-red-500 text-white p-4 row-start-1 row-end-4 col-start-3 col-end-4\">\n            This is the right sidebar content\n        </div>\n    </div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.",
  "error": "> @web-bench/tailwind@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 11 tests using 9 workers\n  1) [chromium] › test/task-1.spec.js:38:1 › .header fixed top ─────────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 200\n      39 |   const offset = await getOffset(page, '.header')\n      40 |   expect(offset.top).toEqual(0)\n    > 41 |   expect(offset.left).toEqual(0)\n         |                       ^\n      42 | })\n      43 |\n      44 | test('.footer fixed bottom', async ({ page }) => {\n        at ./task-1.spec.js:41:23\n    Error Context: test-results/test-task-1--header-fixed-top-chromium/error-context.md\n  2) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 200\n      45 |   const offset = await getOffset(page, '.footer')\n      46 |   const bodyHeight = (await getOffset(page, 'body')).height\n    > 47 |   expect(offset.left).toEqual(0)\n         |                       ^\n      48 |   expect(offset.bottom).toEqual(bodyHeight)\n      49 | })\n      50 |\n        at ./task-1.spec.js:47:23\n    Error Context: test-results/test-task-1--footer-fixed-bottom-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────\n    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────\n  9 passed (3.7s)"
}
```
        
        
*Response (408 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <script src="./assets/tailwind-css.js"></script>
</head>
<body style="margin: 0;">
    <div class="root h-screen grid grid-rows-[auto_1fr_auto] grid-cols-[200px_1fr_200px]">
        <div class="leftbar bg-green-500 text-white p-4 row-start-1 row-end-4 col-start-1 col-end-2">
            This is the left sidebar content
        </div>
        <div class="header bg-blue-500 text-white p-4 col-start-1 col-end-4">
            This is the header content
        </div>
        <div class="content bg-gray-100 p-4 overflow-auto col-start-2 col-end-3">
            This is the main content area that takes up the remaining space
        </div>
        <div class="footer bg-gray-800 text-white p-4 col-start-1 col-end-4">
            This is the footer content
        </div>
        <div class="rightbar bg-red-500 text-white p-4 row-start-1 row-end-4 col-start-3 col-end-4">
            This is the right sidebar content
        </div>
    </div>
</body>
</html>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/tailwind@0.0.1 test
> npx @web-bench/test-util 2
test/init.spec test/task-1.spec test/task-2.spec 
Running 11 tests using 9 workers
  1) [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 712.8
    Received:    168
       at ../../libraries/test-util/.index.js:37
      35 |  */
      36 | async function expectBetween(actual, expectLower, expectUpper) {
    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)
         |                  ^
      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)
      39 | }
      40 |
        at expectBetween (./.index.js:37:18)
        at expectTolerance (./.index.js:49:3)
        at ./task-1.spec.js:56:3
    Error Context: test-results/test-task-1--content-uses-remaining-height-chromium/error-context.md
  2) [chromium] › test/task-1.spec.js:38:1 › .header fixed top ─────────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 0
    Received: 552
      38 | test('.header fixed top', async ({ page }) => {
      39 |   const offset = await getOffset(page, '.header')
    > 40 |   expect(offset.top).toEqual(0)
         |                      ^
      41 |   expect(offset.left).toEqual(0)
      42 | })
      43 |
        at ./task-1.spec.js:40:22
    Error Context: test-results/test-task-1--header-fixed-top-chromium/error-context.md
  2 failed
    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────
    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────
  9 passed (4.2s)


			  
			  
