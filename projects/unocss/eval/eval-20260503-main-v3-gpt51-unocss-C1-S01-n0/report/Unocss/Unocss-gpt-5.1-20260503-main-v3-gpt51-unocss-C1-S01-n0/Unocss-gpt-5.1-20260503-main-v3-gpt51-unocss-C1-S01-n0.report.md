
	  
# Evaluation Report for Unocss
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 11:16:50
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|5198|
|outputTokens|1057|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 1386 | 254 |
|task-2|❌ |❌ | 3812 | 803 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE unocss tailwind 4 syntax, grid only, NO flex, float and position, NO js.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (1386 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root\"></div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>\n"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE unocss tailwind 4 syntax, grid only, NO flex, float and position, NO js."
}
```
        
        
*Response (254 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench Unocss</title>
  </head>
  <body class="m-0">
    <div class="root h-screen grid grid-rows-[auto_1fr_auto] box-border">
      <div class="header box-border border-b border-gray-400 p-4">
        Header content goes here
      </div>
      <div class="content box-border border-y border-gray-300 p-4 overflow-auto">
        Main content fills the remaining space of the root container. Add any
        arbitrary text here to demonstrate scrolling behavior if the content
        grows taller than the available space.
      </div>
      <div class="footer box-border border-t border-gray-400 p-4">
        Footer content goes here
      </div>
    </div>

    <script type="module">
      import 'virtual:uno.css'
    </script>
  </body>
</html>
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ❌
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (1479 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-rows-[auto_1fr_auto] box-border\">\n      <div class=\"header box-border border-b border-gray-400 p-4\">\n        Header content goes here\n      </div>\n      <div class=\"content box-border border-y border-gray-300 p-4 overflow-auto\">\n        Main content fills the remaining space of the root container. Add any\n        arbitrary text here to demonstrate scrolling behavior if the content\n        grows taller than the available space.\n      </div>\n      <div class=\"footer box-border border-t border-gray-400 p-4\">\n        Footer content goes here\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only."
}
```
        
        
*Response (380 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench Unocss</title>
  </head>
  <body class="m-0">
    <div class="root h-screen grid grid-cols-[200px_1fr_200px] grid-rows-[auto_1fr_auto] box-border">
      <div class="leftbar box-border border-r border-gray-400 p-4 row-span-3">
        Leftbar content goes here. Add any arbitrary text here to demonstrate fixed left sidebar behavior.
      </div>
      <div class="header box-border border-b border-gray-400 p-4 col-start-2 col-end-3">
        Header content goes here
      </div>
      <div class="content box-border border-y border-gray-300 p-4 overflow-auto col-start-2 col-end-3">
        Main content fills the remaining space of the root container. Add any
        arbitrary text here to demonstrate scrolling behavior if the content
        grows taller than the available space.
      </div>
      <div class="footer box-border border-t border-gray-400 p-4 col-start-2 col-end-3">
        Footer content goes here
      </div>
      <div class="rightbar box-border border-l border-gray-400 p-4 row-span-3">
        Rightbar content goes here. Add any arbitrary text here to demonstrate fixed right sidebar behavior.
      </div>
    </div>

    <script type="module">
      import 'virtual:uno.css'
    </script>
  </body>
</html>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/unocss@0.0.1 test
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
    Error Context: test-results/task-1--header-fixed-top-chromium/error-context.md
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
    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md
  3) [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 712.8
    Received:    625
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
        at ./task-1.spec.js:56:3
    Error Context: test-results/task-1--content-uses-remaining-height-chromium/error-context.md
  3 failed
    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────
    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────
    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────
  8 passed (1.6s)



#### 2nd Attempt ❌
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-2-1](./task-2-2.png)

        
    
*Request (2333 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-cols-[200px_1fr_200px] grid-rows-[auto_1fr_auto] box-border\">\n      <div class=\"leftbar box-border border-r border-gray-400 p-4 row-span-3\">\n        Leftbar content goes here. Add any arbitrary text here to demonstrate fixed left sidebar behavior.\n      </div>\n      <div class=\"header box-border border-b border-gray-400 p-4 col-start-2 col-end-3\">\n        Header content goes here\n      </div>\n      <div class=\"content box-border border-y border-gray-300 p-4 overflow-auto col-start-2 col-end-3\">\n        Main content fills the remaining space of the root container. Add any\n        arbitrary text here to demonstrate scrolling behavior if the content\n        grows taller than the available space.\n      </div>\n      <div class=\"footer box-border border-t border-gray-400 p-4 col-start-2 col-end-3\">\n        Footer content goes here\n      </div>\n      <div class=\"rightbar box-border border-l border-gray-400 p-4 row-span-3\">\n        Rightbar content goes here. Add any arbitrary text here to demonstrate fixed right sidebar behavior.\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.",
  "error": "> @web-bench/unocss@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 11 tests using 9 workers\n  1) [chromium] › test/task-1.spec.js:38:1 › .header fixed top ─────────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 200\n      39 |   const offset = await getOffset(page, '.header')\n      40 |   expect(offset.top).toEqual(0)\n    > 41 |   expect(offset.left).toEqual(0)\n         |                       ^\n      42 | })\n      43 |\n      44 | test('.footer fixed bottom', async ({ page }) => {\n        at ./task-1.spec.js:41:23\n    Error Context: test-results/task-1--header-fixed-top-chromium/error-context.md\n  2) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 200\n      45 |   const offset = await getOffset(page, '.footer')\n      46 |   const bodyHeight = (await getOffset(page, 'body')).height\n    > 47 |   expect(offset.left).toEqual(0)\n         |                       ^\n      48 |   expect(offset.bottom).toEqual(bodyHeight)\n      49 | })\n      50 |\n        at ./task-1.spec.js:47:23\n    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md\n  3) [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ────────────────────────\n    Error: expect(received).toBeGreaterThanOrEqual(expected)\n    Expected: >= 712.8\n    Received:    625\n       at ../../../libraries/test-util/.index.js:37\n      35 |  */\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n         |                  ^\n      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n      39 | }\n      40 |\n        at expectBetween (./.index.js:37:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-1.spec.js:56:3\n    Error Context: test-results/task-1--content-uses-remaining-height-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────\n    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────\n    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────\n  8 passed (1.6s)"
}
```
        
        
*Response (423 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench Unocss</title>
  </head>
  <body class="m-0">
    <div class="root relative h-screen box-border">
      <div class="header fixed top-0 left-0 right-0 box-border border-b border-gray-400 p-4">
        Header content goes here
      </div>

      <div class="leftbar fixed top-0 bottom-0 left-0 box-border border-r border-gray-400 p-4 mt-[56px] mb-[56px] w-[200px] overflow-auto">
        Leftbar content goes here. Add any arbitrary text here to demonstrate fixed left sidebar behavior.
      </div>

      <div class="rightbar fixed top-0 bottom-0 right-0 box-border border-l border-gray-400 p-4 mt-[56px] mb-[56px] w-[200px] overflow-auto">
        Rightbar content goes here. Add any arbitrary text here to demonstrate fixed right sidebar behavior.
      </div>

      <div class="content box-border border-y border-gray-300 p-4 overflow-auto fixed top-[56px] bottom-[56px] left-[200px] right-[200px]">
        Main content fills the remaining space of the root container. Add any
        arbitrary text here to demonstrate scrolling behavior if the content
        grows taller than the available space.
      </div>

      <div class="footer fixed bottom-0 left-0 right-0 box-border border-t border-gray-400 p-4">
        Footer content goes here
      </div>
    </div>

    <script type="module">
      import 'virtual:uno.css'
    </script>
  </body>
</html>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/unocss@0.0.1 test
> npx @web-bench/test-util 2
test/init.spec test/task-1.spec test/task-2.spec 
Running 11 tests using 9 workers
  1) [chromium] › test/task-1.spec.js:27:1 › .root grid ────────────────────────────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: "grid"
    Received: "block"
      27 | test('.root grid', async ({ page }) => {
      28 |   const style = await getComputedStyle(page, '.root')
    > 29 |   expect(style.display).toBe('grid')
         |                         ^
      30 | })
      31 |
      32 | test('.header .footer .content visible', async ({ page }) => {
        at ./task-1.spec.js:29:25
    Error Context: test-results/task-1--root-grid-chromium/error-context.md
  1 failed
    [chromium] › test/task-1.spec.js:27:1 › .root grid ─────────────────────────────────────────────
  10 passed (1.6s)


			  
			  
