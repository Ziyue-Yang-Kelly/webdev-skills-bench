
	  
# Evaluation Report for Tailwind
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 11:12:12
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|2852|
|outputTokens|787|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 650 | 105 |
|task-1|✅ |- | 773 | 204 |
|task-2|❌ |❌ | 2079 | 583 |

  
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

        
    
*Request (650 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "generate html named 'index.html' with a body(margin 0) tag in which there is a div(class 'root'). 'index.html' uses './assets/tailwind-css.js'.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.html"
}
```
        
        
*Response (105 outputTokens):*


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

        
    
*Request (773 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Index</title>\n    <script src=\"./assets/tailwind-css.js\"></script>\n    <style>\n      body {\n        margin: 0;\n      }\n    </style>\n  </head>\n  <body>\n    <div class=\"root\"></div>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE tailwind grid only, NO flex, float and position, NO js."
}
```
        
        
*Response (204 outputTokens):*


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
    <div class="root grid grid-rows-[auto,1fr,auto] min-h-screen box-border">
      <div class="header box-border p-4 bg-gray-200">
        Header content goes here
      </div>
      <div class="content box-border p-4 bg-white">
        Main content goes here and takes up the remaining space.
      </div>
      <div class="footer box-border p-4 bg-gray-300">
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

        
    
*Request (842 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Index</title>\n    <script src=\"./assets/tailwind-css.js\"></script>\n    <style>\n      body {\n        margin: 0;\n      }\n    </style>\n  </head>\n  <body>\n    <div class=\"root grid grid-rows-[auto,1fr,auto] min-h-screen box-border\">\n      <div class=\"header box-border p-4 bg-gray-200\">\n        Header content goes here\n      </div>\n      <div class=\"content box-border p-4 bg-white\">\n        Main content goes here and takes up the remaining space.\n      </div>\n      <div class=\"footer box-border p-4 bg-gray-300\">\n        Footer content goes here\n      </div>\n    </div>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only."
}
```
        
        
*Response (283 outputTokens):*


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
    <div class="root relative grid grid-rows-[auto,1fr,auto] min-h-screen box-border">
      <div class="leftbar box-border fixed inset-y-0 left-0 w-48 bg-blue-100 p-4">
        Leftbar content goes here
      </div>
      <div class="rightbar box-border fixed inset-y-0 right-0 w-48 bg-green-100 p-4">
        Rightbar content goes here
      </div>
      <div class="header box-border p-4 bg-gray-200">
        Header content goes here
      </div>
      <div class="content box-border p-4 bg-white">
        Main content goes here and takes up the remaining space.
      </div>
      <div class="footer box-border p-4 bg-gray-300">
        Footer content goes here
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
  1) [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ─────────────────────────
    Error: expect(received).toBeLessThanOrEqual(expected)
    Expected: <= 1292.8
    Received:    1664
       at ../../libraries/test-util/.index.js:38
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
  1 failed
    [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ──────────────────────────
  10 passed (1.4s)



#### 2nd Attempt ❌
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-2-1](./task-2-2.png)

        
    
*Request (1237 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Index</title>\n    <script src=\"./assets/tailwind-css.js\"></script>\n    <style>\n      body {\n        margin: 0;\n      }\n    </style>\n  </head>\n  <body>\n    <div class=\"root relative grid grid-rows-[auto,1fr,auto] min-h-screen box-border\">\n      <div class=\"leftbar box-border fixed inset-y-0 left-0 w-48 bg-blue-100 p-4\">\n        Leftbar content goes here\n      </div>\n      <div class=\"rightbar box-border fixed inset-y-0 right-0 w-48 bg-green-100 p-4\">\n        Rightbar content goes here\n      </div>\n      <div class=\"header box-border p-4 bg-gray-200\">\n        Header content goes here\n      </div>\n      <div class=\"content box-border p-4 bg-white\">\n        Main content goes here and takes up the remaining space.\n      </div>\n      <div class=\"footer box-border p-4 bg-gray-300\">\n        Footer content goes here\n      </div>\n    </div>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.",
  "error": "> @web-bench/tailwind@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 11 tests using 9 workers\n  1) [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ─────────────────────────\n    Error: expect(received).toBeLessThanOrEqual(expected)\n    Expected: <= 1292.8\n    Received:    1664\n       at ../../libraries/test-util/.index.js:38\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n    > 38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n         |                  ^\n      39 | }\n      40 |\n      41 | /**\n        at expectBetween (./.index.js:38:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-2.spec.js:51:3\n  1 failed\n    [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ──────────────────────────\n  10 passed (1.4s)"
}
```
        
        
*Response (300 outputTokens):*


```html
home/project/index.html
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
    <div class="root relative grid grid-cols-[12rem,1fr,12rem] min-h-screen box-border">
      <div class="leftbar box-border fixed inset-y-0 left-0 w-48 bg-blue-100 p-4">
        Leftbar content goes here
      </div>
      <div class="rightbar box-border fixed inset-y-0 right-0 w-48 bg-green-100 p-4">
        Rightbar content goes here
      </div>
      <div class="header box-border p-4 bg-gray-200 col-span-3">
        Header content goes here
      </div>
      <div class="content box-border p-4 bg-white col-span-3">
        Main content goes here and takes up the remaining space.
      </div>
      <div class="footer box-border p-4 bg-gray-300 col-span-3">
        Footer content goes here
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
  1) [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ─────────────────────────
    Error: expect(received).toBeLessThanOrEqual(expected)
    Expected: <= 1292.8
    Received:    1664
       at ../../libraries/test-util/.index.js:38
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
  1 failed
    [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ──────────────────────────
  10 passed (1.4s)


			  
			  
