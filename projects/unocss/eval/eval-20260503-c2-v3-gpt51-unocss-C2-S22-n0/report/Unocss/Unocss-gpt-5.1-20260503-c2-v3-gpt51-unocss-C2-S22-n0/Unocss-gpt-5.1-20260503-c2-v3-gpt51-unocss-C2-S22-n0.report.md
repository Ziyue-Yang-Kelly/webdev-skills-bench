
	  
# Evaluation Report for Unocss
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 13:39:04
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|4694|
|outputTokens|1749|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 913 | 501 |
|task-2|❌ |❌ | 3781 | 1248 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE unocss tailwind 4 syntax, grid only, NO flex, float and position, NO js.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (913 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root\"></div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>\n"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE unocss tailwind 4 syntax, grid only, NO flex, float and position, NO js."
}
```
        
        
*Response (501 outputTokens):*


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
      <div class="header box-border border border-gray-400 p-4">
        Header content goes here. This header stays at the top of the root area.
      </div>
      <div class="content box-border border-x border-gray-400 p-4 overflow-auto">
        Main content area fills the remaining space between header and footer. Add as much text as
        needed here to see how the content area scrolls while header and footer remain in place.
        <p class="mt-4">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus
          tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices
          diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor,
          orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat.
        </p>
        <p class="mt-4">
          Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque
          congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.
          Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue
          blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere
          cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum.
        </p>
      </div>
      <div class="footer box-border border border-gray-400 p-4">
        Footer content goes here. This footer stays at the bottom of the root area.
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

        
    
*Request (1253 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-rows-[auto,1fr,auto] box-border\">\n      <div class=\"header box-border border border-gray-400 p-4\">\n        Header content goes here. This header stays at the top of the root area.\n      </div>\n      <div class=\"content box-border border-x border-gray-400 p-4 overflow-auto\">\n        Main content area fills the remaining space between header and footer. Add as much text as\n        needed here to see how the content area scrolls while header and footer remain in place.\n        <p class=\"mt-4\">\n          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus\n          tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices\n          diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor,\n          orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat.\n        </p>\n        <p class=\"mt-4\">\n          Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque\n          congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.\n          Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue\n          blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere\n          cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum.\n        </p>\n      </div>\n      <div class=\"footer box-border border border-gray-400 p-4\">\n        Footer content goes here. This footer stays at the bottom of the root area.\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only."
}
```
        
        
*Response (613 outputTokens):*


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
    <div class="root h-screen grid grid-cols-[auto,1fr,auto] grid-rows-[auto,1fr,auto] box-border">
      <div class="leftbar box-border border border-gray-400 p-4 row-span-3">
        Leftbar content goes here. This leftbar stays at the left of the root area.
      </div>
      <div class="header box-border border border-gray-400 p-4 col-start-2">
        Header content goes here. This header stays at the top of the root area.
      </div>
      <div class="content box-border border-x border-gray-400 p-4 overflow-auto col-start-2">
        Main content area fills the remaining space between header and footer. Add as much text as
        needed here to see how the content area scrolls while header and footer remain in place.
        <p class="mt-4">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus
          tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices
          diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor,
          orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat.
        </p>
        <p class="mt-4">
          Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque
          congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.
          Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue
          blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere
          cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum.
        </p>
      </div>
      <div class="footer box-border border border-gray-400 p-4 col-start-2">
        Footer content goes here. This footer stays at the bottom of the root area.
      </div>
      <div class="rightbar box-border border border-gray-400 p-4 row-span-3">
        Rightbar content goes here. This rightbar stays at the right of the root area.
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
    Received: 577.75
      39 |   const offset = await getOffset(page, '.header')
      40 |   expect(offset.top).toEqual(0)
    > 41 |   expect(offset.left).toEqual(0)
         |                       ^
      42 | })
      43 |
      44 | test('.footer fixed bottom', async ({ page }) => {
        at ./task-1.spec.js:41:23
    Error Context: test-results/task-1--header-fixed-top-chromium/error-context.md
  2) [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 712.8
    Received:    552.984375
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
  3) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 0
    Received: 577.75
      45 |   const offset = await getOffset(page, '.footer')
      46 |   const bodyHeight = (await getOffset(page, 'body')).height
    > 47 |   expect(offset.left).toEqual(0)
         |                       ^
      48 |   expect(offset.bottom).toEqual(bodyHeight)
      49 | })
      50 |
        at ./task-1.spec.js:47:23
    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md
  4) [chromium] › test/task-2.spec.js:39:1 › .rightbar fixed right ─────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 1280
    Received: 577.75
      40 |   const offset = await getOffset(page, '.rightbar')
      41 |   const body = await getOffset(page, 'body')
    > 42 |   expect(offset.right).toEqual(body.width)
         |                        ^
      43 |   // expect(offset.width).toBeCloseTo(Math.max(200, body.width * 0.2)) // 256
      44 | })
      45 |
        at ./task-2.spec.js:42:24
    Error Context: test-results/task-2--rightbar-fixed-right-chromium/error-context.md
  5) [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ─────────────────────────
    Error: expect(received).toBeLessThanOrEqual(expected)
    Expected: <= 1292.8
    Received:    1857.75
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
  5 failed
    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────
    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────
    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────
    [chromium] › test/task-2.spec.js:39:1 › .rightbar fixed right ──────────────────────────────────
    [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ──────────────────────────
  6 passed (1.6s)



#### 2nd Attempt ❌
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-2-1](./task-2-2.png)

        
    
*Request (2528 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-cols-[auto,1fr,auto] grid-rows-[auto,1fr,auto] box-border\">\n      <div class=\"leftbar box-border border border-gray-400 p-4 row-span-3\">\n        Leftbar content goes here. This leftbar stays at the left of the root area.\n      </div>\n      <div class=\"header box-border border border-gray-400 p-4 col-start-2\">\n        Header content goes here. This header stays at the top of the root area.\n      </div>\n      <div class=\"content box-border border-x border-gray-400 p-4 overflow-auto col-start-2\">\n        Main content area fills the remaining space between header and footer. Add as much text as\n        needed here to see how the content area scrolls while header and footer remain in place.\n        <p class=\"mt-4\">\n          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus\n          tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices\n          diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor,\n          orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat.\n        </p>\n        <p class=\"mt-4\">\n          Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque\n          congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.\n          Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue\n          blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere\n          cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum.\n        </p>\n      </div>\n      <div class=\"footer box-border border border-gray-400 p-4 col-start-2\">\n        Footer content goes here. This footer stays at the bottom of the root area.\n      </div>\n      <div class=\"rightbar box-border border border-gray-400 p-4 row-span-3\">\n        Rightbar content goes here. This rightbar stays at the right of the root area.\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.",
  "error": "> @web-bench/unocss@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 11 tests using 9 workers\n  1) [chromium] › test/task-1.spec.js:38:1 › .header fixed top ─────────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 577.75\n      39 |   const offset = await getOffset(page, '.header')\n      40 |   expect(offset.top).toEqual(0)\n    > 41 |   expect(offset.left).toEqual(0)\n         |                       ^\n      42 | })\n      43 |\n      44 | test('.footer fixed bottom', async ({ page }) => {\n        at ./task-1.spec.js:41:23\n    Error Context: test-results/task-1--header-fixed-top-chromium/error-context.md\n  2) [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ────────────────────────\n    Error: expect(received).toBeGreaterThanOrEqual(expected)\n    Expected: >= 712.8\n    Received:    552.984375\n       at ../../../libraries/test-util/.index.js:37\n      35 |  */\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n         |                  ^\n      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n      39 | }\n      40 |\n        at expectBetween (./.index.js:37:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-1.spec.js:56:3\n    Error Context: test-results/task-1--content-uses-remaining-height-chromium/error-context.md\n  3) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 577.75\n      45 |   const offset = await getOffset(page, '.footer')\n      46 |   const bodyHeight = (await getOffset(page, 'body')).height\n    > 47 |   expect(offset.left).toEqual(0)\n         |                       ^\n      48 |   expect(offset.bottom).toEqual(bodyHeight)\n      49 | })\n      50 |\n        at ./task-1.spec.js:47:23\n    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md\n  4) [chromium] › test/task-2.spec.js:39:1 › .rightbar fixed right ─────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 1280\n    Received: 577.75\n      40 |   const offset = await getOffset(page, '.rightbar')\n      41 |   const body = await getOffset(page, 'body')\n    > 42 |   expect(offset.right).toEqual(body.width)\n         |                        ^\n      43 |   // expect(offset.width).toBeCloseTo(Math.max(200, body.width * 0.2)) // 256\n      44 | })\n      45 |\n        at ./task-2.spec.js:42:24\n    Error Context: test-results/task-2--rightbar-fixed-right-chromium/error-context.md\n  5) [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ─────────────────────────\n    Error: expect(received).toBeLessThanOrEqual(expected)\n    Expected: <= 1292.8\n    Received:    1857.75\n       at ../../../libraries/test-util/.index.js:38\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n    > 38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n         |                  ^\n      39 | }\n      40 |\n      41 | /**\n        at expectBetween (./.index.js:38:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-2.spec.js:51:3\n  5 failed\n    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────\n    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────\n    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────\n    [chromium] › test/task-2.spec.js:39:1 › .rightbar fixed right ──────────────────────────────────\n    [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ──────────────────────────\n  6 passed (1.6s)"
}
```
        
        
*Response (635 outputTokens):*


```html
root/project/index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench Unocss</title>
  </head>
  <body class="m-0">
    <div class="root fixed inset-0 grid grid-cols-[minmax(200px,0.2fr),1fr,minmax(200px,0.2fr)] grid-rows-[auto,1fr,auto] box-border">
      <div class="leftbar box-border border border-gray-400 p-4 row-span-3">
        Leftbar content goes here. This leftbar stays at the left of the root area.
      </div>
      <div class="header box-border border border-gray-400 p-4 col-start-2">
        Header content goes here. This header stays at the top of the root area.
      </div>
      <div class="content box-border border-y border-gray-400 p-4 overflow-auto col-start-2">
        Main content area fills the remaining space between header and footer. Add as much text as
        needed here to see how the content area scrolls while header and footer remain in place.
        <p class="mt-4">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus
          tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices
          diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor,
          orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat.
        </p>
        <p class="mt-4">
          Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque
          congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.
          Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue
          blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere
          cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum.
        </p>
      </div>
      <div class="footer box-border border border-gray-400 p-4 col-start-2">
        Footer content goes here. This footer stays at the bottom of the root area.
      </div>
      <div class="rightbar box-border border border-gray-400 p-4 row-span-3">
        Rightbar content goes here. This rightbar stays at the right of the root area.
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
    Expected: 0
    Received: 577.75
      45 |   const offset = await getOffset(page, '.footer')
      46 |   const bodyHeight = (await getOffset(page, 'body')).height
    > 47 |   expect(offset.left).toEqual(0)
         |                       ^
      48 |   expect(offset.bottom).toEqual(bodyHeight)
      49 | })
      50 |
        at ./task-1.spec.js:47:23
    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md
  2) [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ────────────────────────
    Error: expect(received).toBeGreaterThanOrEqual(expected)
    Expected: >= 712.8
    Received:    552.984375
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
  3) [chromium] › test/task-1.spec.js:38:1 › .header fixed top ─────────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 0
    Received: 577.75
      39 |   const offset = await getOffset(page, '.header')
      40 |   expect(offset.top).toEqual(0)
    > 41 |   expect(offset.left).toEqual(0)
         |                       ^
      42 | })
      43 |
      44 | test('.footer fixed bottom', async ({ page }) => {
        at ./task-1.spec.js:41:23
    Error Context: test-results/task-1--header-fixed-top-chromium/error-context.md
  4) [chromium] › test/task-2.spec.js:39:1 › .rightbar fixed right ─────────────────────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 1280
    Received: 577.75
      40 |   const offset = await getOffset(page, '.rightbar')
      41 |   const body = await getOffset(page, 'body')
    > 42 |   expect(offset.right).toEqual(body.width)
         |                        ^
      43 |   // expect(offset.width).toBeCloseTo(Math.max(200, body.width * 0.2)) // 256
      44 | })
      45 |
        at ./task-2.spec.js:42:24
    Error Context: test-results/task-2--rightbar-fixed-right-chromium/error-context.md
  5) [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ─────────────────────────
    Error: expect(received).toBeLessThanOrEqual(expected)
    Expected: <= 1292.8
    Received:    1857.75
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
  5 failed
    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────
    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────
    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────
    [chromium] › test/task-2.spec.js:39:1 › .rightbar fixed right ──────────────────────────────────
    [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ──────────────────────────
  6 passed (1.6s)


			  
			  
