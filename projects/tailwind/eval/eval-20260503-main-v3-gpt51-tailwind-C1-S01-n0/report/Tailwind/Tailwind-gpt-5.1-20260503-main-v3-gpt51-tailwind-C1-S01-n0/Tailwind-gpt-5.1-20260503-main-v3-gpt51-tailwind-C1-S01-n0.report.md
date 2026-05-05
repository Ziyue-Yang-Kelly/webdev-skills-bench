
	  
# Evaluation Report for Tailwind
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 11:11:41
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|4893|
|outputTokens|941|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 1239 | 99 |
|task-1|✅ |- | 1356 | 253 |
|task-2|❌ |❌ | 3537 | 688 |

  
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

        
    
*Request (1239 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "generate html named 'index.html' with a body(margin 0) tag in which there is a div(class 'root'). 'index.html' uses './assets/tailwind-css.js'.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.html"
}
```
        
        
*Response (99 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Index</title>
  <script src="./assets/tailwind-css.js"></script>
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
				
#### 1st Attempt ✅
        
*Description:*
add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE tailwind grid only, NO flex, float and position, NO js.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (1356 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\" />\n  <title>Index</title>\n  <script src=\"./assets/tailwind-css.js\"></script>\n  <style>\n    body {\n      margin: 0;\n    }\n  </style>\n</head>\n<body>\n  <div class=\"root\"></div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE tailwind grid only, NO flex, float and position, NO js."
}
```
        
        
*Response (253 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Index</title>
  <script src="./assets/tailwind-css.js"></script>
  <style>
    body {
      margin: 0;
    }
  </style>
</head>
<body>
  <div class="root grid grid-rows-[auto,1fr,auto] min-h-screen">
    <div class="header border-box bg-gray-200 p-4">
      Header content goes here
    </div>
    <div class="content border-box bg-white p-4 overflow-auto">
      Main content fills the remaining space of the root element.
      <p class="mt-4">
        Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis lorem ut libero malesuada feugiat. Proin eget tortor risus. Vivamus magna justo, lacinia eget consectetur sed, convallis at tellus.
      </p>
    </div>
    <div class="footer border-box bg-gray-300 p-4">
      Footer content goes here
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

        
    
*Request (1480 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\" />\n  <title>Index</title>\n  <script src=\"./assets/tailwind-css.js\"></script>\n  <style>\n    body {\n      margin: 0;\n    }\n  </style>\n</head>\n<body>\n  <div class=\"root grid grid-rows-[auto,1fr,auto] min-h-screen\">\n    <div class=\"header border-box bg-gray-200 p-4\">\n      Header content goes here\n    </div>\n    <div class=\"content border-box bg-white p-4 overflow-auto\">\n      Main content fills the remaining space of the root element.\n      <p class=\"mt-4\">\n        Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis lorem ut libero malesuada feugiat. Proin eget tortor risus. Vivamus magna justo, lacinia eget consectetur sed, convallis at tellus.\n      </p>\n    </div>\n    <div class=\"footer border-box bg-gray-300 p-4\">\n      Footer content goes here\n    </div>\n  </div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only."
}
```
        
        
*Response (333 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Index</title>
  <script src="./assets/tailwind-css.js"></script>
  <style>
    body {
      margin: 0;
    }
  </style>
</head>
<body>
  <div class="root grid grid-cols-[auto,1fr,auto] min-h-screen">
    <div class="leftbar border-box bg-gray-100 p-4">
      Left sidebar content goes here
    </div>
    <div class="grid grid-rows-[auto,1fr,auto] min-h-screen">
      <div class="header border-box bg-gray-200 p-4">
        Header content goes here
      </div>
      <div class="content border-box bg-white p-4 overflow-auto">
        Main content fills the remaining space of the root element.
        <p class="mt-4">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis lorem ut libero malesuada feugiat. Proin eget tortor risus. Vivamus magna justo, lacinia eget consectetur sed, convallis at tellus.
        </p>
      </div>
      <div class="footer border-box bg-gray-300 p-4">
        Footer content goes here
      </div>
    </div>
    <div class="rightbar border-box bg-gray-100 p-4">
      Right sidebar content goes here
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
    Received: 254.109375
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
    Received: 254.109375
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
  9 passed (1.4s)



#### 2nd Attempt ❌
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-2-1](./task-2-2.png)

        
    
*Request (2057 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\" />\n  <title>Index</title>\n  <script src=\"./assets/tailwind-css.js\"></script>\n  <style>\n    body {\n      margin: 0;\n    }\n  </style>\n</head>\n<body>\n  <div class=\"root grid grid-cols-[auto,1fr,auto] min-h-screen\">\n    <div class=\"leftbar border-box bg-gray-100 p-4\">\n      Left sidebar content goes here\n    </div>\n    <div class=\"grid grid-rows-[auto,1fr,auto] min-h-screen\">\n      <div class=\"header border-box bg-gray-200 p-4\">\n        Header content goes here\n      </div>\n      <div class=\"content border-box bg-white p-4 overflow-auto\">\n        Main content fills the remaining space of the root element.\n        <p class=\"mt-4\">\n          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis lorem ut libero malesuada feugiat. Proin eget tortor risus. Vivamus magna justo, lacinia eget consectetur sed, convallis at tellus.\n        </p>\n      </div>\n      <div class=\"footer border-box bg-gray-300 p-4\">\n        Footer content goes here\n      </div>\n    </div>\n    <div class=\"rightbar border-box bg-gray-100 p-4\">\n      Right sidebar content goes here\n    </div>\n  </div>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.",
  "error": "> @web-bench/tailwind@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 11 tests using 9 workers\n  1) [chromium] › test/task-1.spec.js:38:1 › .header fixed top ─────────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 254.109375\n      39 |   const offset = await getOffset(page, '.header')\n      40 |   expect(offset.top).toEqual(0)\n    > 41 |   expect(offset.left).toEqual(0)\n         |                       ^\n      42 | })\n      43 |\n      44 | test('.footer fixed bottom', async ({ page }) => {\n        at ./task-1.spec.js:41:23\n    Error Context: test-results/test-task-1--header-fixed-top-chromium/error-context.md\n  2) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 254.109375\n      45 |   const offset = await getOffset(page, '.footer')\n      46 |   const bodyHeight = (await getOffset(page, 'body')).height\n    > 47 |   expect(offset.left).toEqual(0)\n         |                       ^\n      48 |   expect(offset.bottom).toEqual(bodyHeight)\n      49 | })\n      50 |\n        at ./task-1.spec.js:47:23\n    Error Context: test-results/test-task-1--footer-fixed-bottom-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────\n    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────\n  9 passed (1.4s)"
}
```
        
        
*Response (355 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Index</title>
  <script src="./assets/tailwind-css.js"></script>
  <style>
    body {
      margin: 0;
    }
  </style>
</head>
<body>
  <div class="root grid grid-cols-[auto,1fr,auto] min-h-screen">
    <div class="leftbar border-box bg-gray-100 p-4">
      Left sidebar content goes here
    </div>
    <div class="grid grid-rows-[auto,1fr,auto] min-h-screen">
      <div class="header border-box bg-gray-200 p-4 fixed top-0 left-0 right-0">
        Header content goes here
      </div>
      <div class="content border-box bg-white p-4 overflow-auto">
        Main content fills the remaining space of the root element.
        <p class="mt-4">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla quis lorem ut libero malesuada feugiat. Proin eget tortor risus. Vivamus magna justo, lacinia eget consectetur sed, convallis at tellus.
        </p>
      </div>
      <div class="footer border-box bg-gray-300 p-4 fixed bottom-0 left-0 right-0">
        Footer content goes here
      </div>
    </div>
    <div class="rightbar border-box bg-gray-100 p-4">
      Right sidebar content goes here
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
    Received:    232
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
  1 failed
    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────
  10 passed (1.3s)


			  
			  
