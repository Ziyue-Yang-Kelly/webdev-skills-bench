
	  
# Evaluation Report for Unocss
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 18:19:08
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|5679|
|outputTokens|1264|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 1417 | 361 |
|task-2|❌ |❌ | 4262 | 903 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE unocss tailwind 4 syntax, grid only, NO flex, float and position, NO js.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (1417 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root\"></div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>\n"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE unocss tailwind 4 syntax, grid only, NO flex, float and position, NO js."
}
```
        
        
*Response (361 outputTokens):*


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
    <div class="root h-screen grid grid-rows-[auto,1fr,auto] box-border">
      <div class="header box-border border-b border-gray-400 p-4">
        Header Area - Always at the top
      </div>
      <div class="content box-border p-4 overflow-auto">
        Content Area - Occupies remaining space between header and footer. Lorem
        ipsum dolor sit amet, consectetur adipiscing elit. Vivamus hendrerit
        ante at sapien faucibus, sit amet semper lectus cursus. Integer
        tristique, dolor nec bibendum faucibus, urna massa tincidunt dui, vel
        suscipit massa quam a eros. Sed hendrerit urna non metus mattis, id
        mollis arcu pellentesque. Donec sed lorem ac nulla tempor fermentum.
        Suspendisse ut justo euismod, viverra mi vel, consequat orci. Cras at
        nibh nec mi porttitor tristique. Donec eget sodales justo. Sed id
        condimentum lectus, sed vestibulum ex.
      </div>
      <div class="footer box-border border-t border-gray-400 p-4">
        Footer Area - Always at the bottom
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

        
    
*Request (1617 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-rows-[auto,1fr,auto] box-border\">\n      <div class=\"header box-border border-b border-gray-400 p-4\">\n        Header Area - Always at the top\n      </div>\n      <div class=\"content box-border p-4 overflow-auto\">\n        Content Area - Occupies remaining space between header and footer. Lorem\n        ipsum dolor sit amet, consectetur adipiscing elit. Vivamus hendrerit\n        ante at sapien faucibus, sit amet semper lectus cursus. Integer\n        tristique, dolor nec bibendum faucibus, urna massa tincidunt dui, vel\n        suscipit massa quam a eros. Sed hendrerit urna non metus mattis, id\n        mollis arcu pellentesque. Donec sed lorem ac nulla tempor fermentum.\n        Suspendisse ut justo euismod, viverra mi vel, consequat orci. Cras at\n        nibh nec mi porttitor tristique. Donec eget sodales justo. Sed id\n        condimentum lectus, sed vestibulum ex.\n      </div>\n      <div class=\"footer box-border border-t border-gray-400 p-4\">\n        Footer Area - Always at the bottom\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only."
}
```
        
        
*Response (446 outputTokens):*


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
    <div class="root h-screen grid grid-cols-[auto,1fr,auto]">
      <div class="leftbar box-border border-r border-gray-400 p-4">
        Leftbar Area - Fixed on the left
      </div>
      <div class="grid grid-rows-[auto,1fr,auto] box-border">
        <div class="header box-border border-b border-gray-400 p-4">
          Header Area - Always at the top
        </div>
        <div class="content box-border p-4 overflow-auto">
          Content Area - Occupies remaining space between header and footer. Lorem
          ipsum dolor sit amet, consectetur adipiscing elit. Vivamus hendrerit
          ante at sapien faucibus, sit amet semper lectus cursus. Integer
          tristique, dolor nec bibendum faucibus, urna massa tincidunt dui, vel
          suscipit massa quam a eros. Sed hendrerit urna non metus mattis, id
          mollis arcu pellentesque. Donec sed lorem ac nulla tempor fermentum.
          Suspendisse ut justo euismod, viverra mi vel, consequat orci. Cras at
          nibh nec mi porttitor tristique. Donec eget sodales justo. Sed id
          condimentum lectus, sed vestibulum ex.
        </div>
        <div class="footer box-border border-t border-gray-400 p-4">
          Footer Area - Always at the bottom
        </div>
      </div>
      <div class="rightbar box-border border-l border-gray-400 p-4">
        Rightbar Area - Fixed on the right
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
  1) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 720
    Received: 542
      46 |   const bodyHeight = (await getOffset(page, 'body')).height
      47 |   expect(offset.left).toEqual(0)
    > 48 |   expect(offset.bottom).toEqual(bodyHeight)
         |                         ^
      49 | })
      50 |
      51 | test('.content uses remaining height', async ({ page }) => {
        at ./task-1.spec.js:48:25
    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md
  2) [chromium] › test/task-1.spec.js:38:1 › .header fixed top ─────────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 0
    Received: 178
      38 | test('.header fixed top', async ({ page }) => {
      39 |   const offset = await getOffset(page, '.header')
    > 40 |   expect(offset.top).toEqual(0)
         |                      ^
      41 |   expect(offset.left).toEqual(0)
      42 | })
      43 |
        at ./task-1.spec.js:40:22
    Error Context: test-results/task-1--header-fixed-top-chromium/error-context.md
  3) [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 712.8
    Received:    364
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
  4) [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ─────────────────────────
    Error: expect(received).toBeLessThanOrEqual(expected)
    Expected: <= 1292.8
    Received:    3840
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
        at ./task-2.spec.js:51:3
  4 failed
    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────
    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────
    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────
    [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ──────────────────────────
  7 passed (2.4s)



#### 2nd Attempt ❌
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-2-1](./task-2-2.png)

        
    
*Request (2645 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-cols-[auto,1fr,auto]\">\n      <div class=\"leftbar box-border border-r border-gray-400 p-4\">\n        Leftbar Area - Fixed on the left\n      </div>\n      <div class=\"grid grid-rows-[auto,1fr,auto] box-border\">\n        <div class=\"header box-border border-b border-gray-400 p-4\">\n          Header Area - Always at the top\n        </div>\n        <div class=\"content box-border p-4 overflow-auto\">\n          Content Area - Occupies remaining space between header and footer. Lorem\n          ipsum dolor sit amet, consectetur adipiscing elit. Vivamus hendrerit\n          ante at sapien faucibus, sit amet semper lectus cursus. Integer\n          tristique, dolor nec bibendum faucibus, urna massa tincidunt dui, vel\n          suscipit massa quam a eros. Sed hendrerit urna non metus mattis, id\n          mollis arcu pellentesque. Donec sed lorem ac nulla tempor fermentum.\n          Suspendisse ut justo euismod, viverra mi vel, consequat orci. Cras at\n          nibh nec mi porttitor tristique. Donec eget sodales justo. Sed id\n          condimentum lectus, sed vestibulum ex.\n        </div>\n        <div class=\"footer box-border border-t border-gray-400 p-4\">\n          Footer Area - Always at the bottom\n        </div>\n      </div>\n      <div class=\"rightbar box-border border-l border-gray-400 p-4\">\n        Rightbar Area - Fixed on the right\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.",
  "error": "> @web-bench/unocss@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 11 tests using 9 workers\n  1) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 720\n    Received: 542\n      46 |   const bodyHeight = (await getOffset(page, 'body')).height\n      47 |   expect(offset.left).toEqual(0)\n    > 48 |   expect(offset.bottom).toEqual(bodyHeight)\n         |                         ^\n      49 | })\n      50 |\n      51 | test('.content uses remaining height', async ({ page }) => {\n        at ./task-1.spec.js:48:25\n    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md\n  2) [chromium] › test/task-1.spec.js:38:1 › .header fixed top ─────────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 178\n      38 | test('.header fixed top', async ({ page }) => {\n      39 |   const offset = await getOffset(page, '.header')\n    > 40 |   expect(offset.top).toEqual(0)\n         |                      ^\n      41 |   expect(offset.left).toEqual(0)\n      42 | })\n      43 |\n        at ./task-1.spec.js:40:22\n    Error Context: test-results/task-1--header-fixed-top-chromium/error-context.md\n  3) [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ────────────────────────\n    Error: expect(received).toBeGreaterThanOrEqual(expected)\n    Expected: >= 712.8\n    Received:    364\n       at ../../../libraries/test-util/.index.js:37\n      35 |  */\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n         |                  ^\n      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n      39 | }\n      40 |\n        at expectBetween (./.index.js:37:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-1.spec.js:56:3\n    Error Context: test-results/task-1--content-uses-remaining-height-chromium/error-context.md\n  4) [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ─────────────────────────\n    Error: expect(received).toBeLessThanOrEqual(expected)\n    Expected: <= 1292.8\n    Received:    3840\n       at ../../../libraries/test-util/.index.js:38\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n    > 38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n         |                  ^\n      39 | }\n      40 |\n      41 | /**\n        at expectBetween (./.index.js:38:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-2.spec.js:51:3\n  4 failed\n    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────\n    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────\n    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────\n    [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ──────────────────────────\n  7 passed (2.4s)"
}
```
        
        
*Response (457 outputTokens):*


```html
home/project/index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench Unocss</title>
  </head>
  <body class="m-0">
    <div class="root grid grid-rows-[auto,1fr,auto] h-screen">
      <div class="header box-border border-b border-gray-400 p-4">
        Header Area - Always at the top
      </div>
      <div class="content box-border p-4 overflow-auto">
        Content Area - Occupies remaining space between header and footer. Lorem
        ipsum dolor sit amet, consectetur adipiscing elit. Vivamus hendrerit
        ante at sapien faucibus, sit amet semper lectus cursus. Integer
        tristique, dolor nec bibendum faucibus, urna massa tincidunt dui, vel
        suscipit massa quam a eros. Sed hendrerit urna non metus mattis, id
        mollis arcu pellentesque. Donec sed lorem ac nulla tempor fermentum.
        Suspendisse ut justo euismod, viverra mi vel, consequat orci. Cras at
        nibh nec mi porttitor tristique. Donec eget sodales justo. Sed id
        condimentum lectus, sed vestibulum ex.
      </div>
      <div class="footer box-border border-t border-gray-400 p-4">
        Footer Area - Always at the bottom
      </div>

      <div
        class="leftbar box-border border-r border-gray-400 p-4 fixed inset-y-0 left-0 w-48"
      >
        Leftbar Area - Fixed on the left
      </div>
      <div
        class="rightbar box-border border-l border-gray-400 p-4 fixed inset-y-0 right-0 w-48"
      >
        Rightbar Area - Fixed on the right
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
    Received: 178
      38 | test('.header fixed top', async ({ page }) => {
      39 |   const offset = await getOffset(page, '.header')
    > 40 |   expect(offset.top).toEqual(0)
         |                      ^
      41 |   expect(offset.left).toEqual(0)
      42 | })
      43 |
        at ./task-1.spec.js:40:22
    Error Context: test-results/task-1--header-fixed-top-chromium/error-context.md
  2) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 720
    Received: 542
      46 |   const bodyHeight = (await getOffset(page, 'body')).height
      47 |   expect(offset.left).toEqual(0)
    > 48 |   expect(offset.bottom).toEqual(bodyHeight)
         |                         ^
      49 | })
      50 |
      51 | test('.content uses remaining height', async ({ page }) => {
        at ./task-1.spec.js:48:25
    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md
  3) [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 712.8
    Received:    364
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
  4) [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ─────────────────────────
    Error: expect(received).toBeLessThanOrEqual(expected)
    Expected: <= 1292.8
    Received:    3840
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
        at ./task-2.spec.js:51:3
  4 failed
    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────
    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────
    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────
    [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ──────────────────────────
  7 passed (1.6s)


			  
			  
