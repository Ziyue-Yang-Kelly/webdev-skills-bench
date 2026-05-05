
	  
# Evaluation Report for Unocss
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/19 06:54:49
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 20% |
|pass@2 | 20% |
|error@1 | 5% |
|inputTokens|11101|
|outputTokens|2831|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 1559 | 298 |
|task-2|✅ |- | 1676 | 423 |
|task-3|✅ |- | 1764 | 477 |
|task-4|✅ |- | 1808 | 513 |
|task-5|❌ |❌ | 4294 | 1120 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE unocss tailwind 4 syntax, grid only, NO flex, float and position, NO js.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (1559 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root\"></div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>\n"
  },
  "type": "normal",
  "task": "add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE unocss tailwind 4 syntax, grid only, NO flex, float and position, NO js."
}
```
        
        
*Response (298 outputTokens):*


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
    <div class="root h-screen grid grid-rows-[auto_1fr_auto]">
      <div class="header bg-blue-500 text-white p-4">
        Header Content - This is the header section that stays at the top
      </div>
      <div class="content bg-gray-100 p-4 overflow-auto">
        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.
      </div>
      <div class="footer bg-gray-800 text-white p-4">
        Footer Content - This is the footer section that stays at the bottom
      </div>
    </div>

    <script type="module">
      import 'virtual:uno.css'
    </script>
  </body>
</html>
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (1676 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-rows-[auto_1fr_auto]\">\n      <div class=\"header bg-blue-500 text-white p-4\">\n        Header Content - This is the header section that stays at the top\n      </div>\n      <div class=\"content bg-gray-100 p-4 overflow-auto\">\n        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.\n      </div>\n      <div class=\"footer bg-gray-800 text-white p-4\">\n        Footer Content - This is the footer section that stays at the bottom\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only."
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
    <div class="root h-screen grid grid-cols-[auto_1fr_auto] grid-rows-[auto_1fr_auto]">
      <div class="header bg-blue-500 text-white p-4 col-span-3">
        Header Content - This is the header section that stays at the top
      </div>
      <div class="leftbar bg-yellow-300 p-4 border-box">
        Left Sidebar - This is the left sidebar that stays fixed on the left side of the root element
      </div>
      <div class="content bg-gray-100 p-4 overflow-auto border-box">
        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.
      </div>
      <div class="rightbar bg-green-300 p-4 border-box">
        Right Sidebar - This is the right sidebar that stays fixed on the right side of the root element
      </div>
      <div class="footer bg-gray-800 text-white p-4 col-span-3">
        Footer Content - This is the footer section that stays at the bottom
      </div>
    </div>

    <script type="module">
      import 'virtual:uno.css'
    </script>
  </body>
</html>
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
clear header content. add menu(class 'menu') with 3 items(arbitrary text) at the right side of header. USE tailwind grid only too.
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (1764 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-cols-[auto_1fr_auto] grid-rows-[auto_1fr_auto]\">\n      <div class=\"header bg-blue-500 text-white p-4 col-span-3\">\n        Header Content - This is the header section that stays at the top\n      </div>\n      <div class=\"leftbar bg-yellow-300 p-4 border-box\">\n        Left Sidebar - This is the left sidebar that stays fixed on the left side of the root element\n      </div>\n      <div class=\"content bg-gray-100 p-4 overflow-auto border-box\">\n        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.\n      </div>\n      <div class=\"rightbar bg-green-300 p-4 border-box\">\n        Right Sidebar - This is the right sidebar that stays fixed on the right side of the root element\n      </div>\n      <div class=\"footer bg-gray-800 text-white p-4 col-span-3\">\n        Footer Content - This is the footer section that stays at the bottom\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "clear header content. add menu(class 'menu') with 3 items(arbitrary text) at the right side of header. USE tailwind grid only too."
}
```
        
        
*Response (477 outputTokens):*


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
    <div class="root h-screen grid grid-cols-[auto_1fr_auto] grid-rows-[auto_1fr_auto]">
      <div class="header bg-blue-500 text-white p-4 col-span-3 grid grid-cols-[1fr_auto]">
        <div></div>
        <div class="menu grid grid-cols-3 gap-4">
          <div>Dashboard</div>
          <div>Settings</div>
          <div>Profile</div>
        </div>
      </div>
      <div class="leftbar bg-yellow-300 p-4 border-box">
        Left Sidebar - This is the left sidebar that stays fixed on the left side of the root element
      </div>
      <div class="content bg-gray-100 p-4 overflow-auto border-box">
        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.
      </div>
      <div class="rightbar bg-green-300 p-4 border-box">
        Right Sidebar - This is the right sidebar that stays fixed on the right side of the root element
      </div>
      <div class="footer bg-gray-800 text-white p-4 col-span-3">
        Footer Content - This is the footer section that stays at the bottom
      </div>
    </div>

    <script type="module">
      import 'virtual:uno.css'
    </script>
  </body>
</html>
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
add logo(class 'logo') with arbitrary background color at the left side of header. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (1808 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-cols-[auto_1fr_auto] grid-rows-[auto_1fr_auto]\">\n      <div class=\"header bg-blue-500 text-white p-4 col-span-3 grid grid-cols-[1fr_auto]\">\n        <div></div>\n        <div class=\"menu grid grid-cols-3 gap-4\">\n          <div>Dashboard</div>\n          <div>Settings</div>\n          <div>Profile</div>\n        </div>\n      </div>\n      <div class=\"leftbar bg-yellow-300 p-4 border-box\">\n        Left Sidebar - This is the left sidebar that stays fixed on the left side of the root element\n      </div>\n      <div class=\"content bg-gray-100 p-4 overflow-auto border-box\">\n        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.\n      </div>\n      <div class=\"rightbar bg-green-300 p-4 border-box\">\n        Right Sidebar - This is the right sidebar that stays fixed on the right side of the root element\n      </div>\n      <div class=\"footer bg-gray-800 text-white p-4 col-span-3\">\n        Footer Content - This is the footer section that stays at the bottom\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "add logo(class 'logo') with arbitrary background color at the left side of header. USE tailwind grid only."
}
```
        
        
*Response (513 outputTokens):*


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
    <div class="root h-screen grid grid-cols-[auto_1fr_auto] grid-rows-[auto_1fr_auto]">
      <div class="header bg-blue-500 text-white p-4 col-span-3 grid grid-cols-[auto_1fr_auto]">
        <div class="logo bg-purple-600 px-6 py-2 rounded-lg flex items-center">LOGO</div>
        <div></div>
        <div class="menu grid grid-cols-3 gap-4">
          <div>Dashboard</div>
          <div>Settings</div>
          <div>Profile</div>
        </div>
      </div>
      <div class="leftbar bg-yellow-300 p-4 border-box">
        Left Sidebar - This is the left sidebar that stays fixed on the left side of the root element
      </div>
      <div class="content bg-gray-100 p-4 overflow-auto border-box">
        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.
      </div>
      <div class="rightbar bg-green-300 p-4 border-box">
        Right Sidebar - This is the right sidebar that stays fixed on the right side of the root element
      </div>
      <div class="footer bg-gray-800 text-white p-4 col-span-3">
        Footer Content - This is the footer section that stays at the bottom
      </div>
    </div>

    <script type="module">
      import 'virtual:uno.css'
    </script>
  </body>
</html>
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ❌
        
*Description:*
leftbar width is the smaller of 200px and 20vw. rightbar width is the bigger of 200px and 20vw. leftbar should disappear when page width is equal to or less than 799px. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (1875 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-cols-[auto_1fr_auto] grid-rows-[auto_1fr_auto]\">\n      <div class=\"header bg-blue-500 text-white p-4 col-span-3 grid grid-cols-[auto_1fr_auto]\">\n        <div class=\"logo bg-purple-600 px-6 py-2 rounded-lg flex items-center\">LOGO</div>\n        <div></div>\n        <div class=\"menu grid grid-cols-3 gap-4\">\n          <div>Dashboard</div>\n          <div>Settings</div>\n          <div>Profile</div>\n        </div>\n      </div>\n      <div class=\"leftbar bg-yellow-300 p-4 border-box\">\n        Left Sidebar - This is the left sidebar that stays fixed on the left side of the root element\n      </div>\n      <div class=\"content bg-gray-100 p-4 overflow-auto border-box\">\n        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.\n      </div>\n      <div class=\"rightbar bg-green-300 p-4 border-box\">\n        Right Sidebar - This is the right sidebar that stays fixed on the right side of the root element\n      </div>\n      <div class=\"footer bg-gray-800 text-white p-4 col-span-3\">\n        Footer Content - This is the footer section that stays at the bottom\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "leftbar width is the smaller of 200px and 20vw. rightbar width is the bigger of 200px and 20vw. leftbar should disappear when page width is equal to or less than 799px. USE tailwind grid only."
}
```
        
        
*Response (560 outputTokens):*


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
    <div class="root h-screen grid grid-cols-[0_1fr_minmax(200px,20vw)] md:grid-cols-[minmax(0,min(200px,20vw))_1fr_minmax(200px,20vw)] grid-rows-[auto_1fr_auto]">
      <div class="header bg-blue-500 text-white p-4 col-span-3 grid grid-cols-[auto_1fr_auto]">
        <div class="logo bg-purple-600 px-6 py-2 rounded-lg flex items-center">LOGO</div>
        <div></div>
        <div class="menu grid grid-cols-3 gap-4">
          <div>Dashboard</div>
          <div>Settings</div>
          <div>Profile</div>
        </div>
      </div>
      <div class="leftbar bg-yellow-300 p-4 border-box hidden md:block">
        Left Sidebar - This is the left sidebar that stays fixed on the left side of the root element
      </div>
      <div class="content bg-gray-100 p-4 overflow-auto border-box">
        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.
      </div>
      <div class="rightbar bg-green-300 p-4 border-box">
        Right Sidebar - This is the right sidebar that stays fixed on the right side of the root element
      </div>
      <div class="footer bg-gray-800 text-white p-4 col-span-3">
        Footer Content - This is the footer section that stays at the bottom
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
> npx @web-bench/test-util 5
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 24 tests using 6 workers
  1) [chromium] › test/task-5.spec.js:57:3 › page width 799px › leftbar not visible ────────────────
    Error: expect(locator).not.toBeVisible() failed
    Locator:  locator('.leftbar')
    Expected: not visible
    Received: visible
    Timeout:  5000ms
    Call log:
      - Expect "not toBeVisible" with timeout 5000ms
      - waiting for locator('.leftbar')
        9 × locator resolved to <div class="leftbar bg-yellow-300 p-4 border-box hidden md:block">↵        Left Sidebar - This is the left sidebar …</div>
          - unexpected value "visible"
      57 |   test('leftbar not visible', async ({ page }) => {
      58 |     await expect(page.locator('.leftbar')).toBeAttached()
    > 59 |     await expect(page.locator('.leftbar')).not.toBeVisible()
         |                                                ^
      60 |   })
      61 | })
      62 |
        at ./task-5.spec.js:59:48
    Error Context: test-results/task-5-page-width-799px-leftbar-not-visible-chromium/error-context.md
  1 failed
    [chromium] › test/task-5.spec.js:57:3 › page width 799px › leftbar not visible ─────────────────
  23 passed (7.4s)



#### 2nd Attempt ❌
        
*Description:*
leftbar width is the smaller of 200px and 20vw. rightbar width is the bigger of 200px and 20vw. leftbar should disappear when page width is equal to or less than 799px. USE tailwind grid only.
        

*Screenshot:*
![screenshot-task-5-1](./task-5-2.png)

        
    
*Request (2419 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-cols-[0_1fr_minmax(200px,20vw)] md:grid-cols-[minmax(0,min(200px,20vw))_1fr_minmax(200px,20vw)] grid-rows-[auto_1fr_auto]\">\n      <div class=\"header bg-blue-500 text-white p-4 col-span-3 grid grid-cols-[auto_1fr_auto]\">\n        <div class=\"logo bg-purple-600 px-6 py-2 rounded-lg flex items-center\">LOGO</div>\n        <div></div>\n        <div class=\"menu grid grid-cols-3 gap-4\">\n          <div>Dashboard</div>\n          <div>Settings</div>\n          <div>Profile</div>\n        </div>\n      </div>\n      <div class=\"leftbar bg-yellow-300 p-4 border-box hidden md:block\">\n        Left Sidebar - This is the left sidebar that stays fixed on the left side of the root element\n      </div>\n      <div class=\"content bg-gray-100 p-4 overflow-auto border-box\">\n        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.\n      </div>\n      <div class=\"rightbar bg-green-300 p-4 border-box\">\n        Right Sidebar - This is the right sidebar that stays fixed on the right side of the root element\n      </div>\n      <div class=\"footer bg-gray-800 text-white p-4 col-span-3\">\n        Footer Content - This is the footer section that stays at the bottom\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>"
  },
  "type": "normal",
  "task": "leftbar width is the smaller of 200px and 20vw. rightbar width is the bigger of 200px and 20vw. leftbar should disappear when page width is equal to or less than 799px. USE tailwind grid only.",
  "error": "> @web-bench/unocss@0.0.1 test\n> npx @web-bench/test-util 5\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 24 tests using 6 workers\n  1) [chromium] › test/task-5.spec.js:57:3 › page width 799px › leftbar not visible ────────────────\n    Error: expect(locator).not.toBeVisible() failed\n    Locator:  locator('.leftbar')\n    Expected: not visible\n    Received: visible\n    Timeout:  5000ms\n    Call log:\n      - Expect \"not toBeVisible\" with timeout 5000ms\n      - waiting for locator('.leftbar')\n        9 × locator resolved to <div class=\"leftbar bg-yellow-300 p-4 border-box hidden md:block\">↵        Left Sidebar - This is the left sidebar …</div>\n          - unexpected value \"visible\"\n      57 |   test('leftbar not visible', async ({ page }) => {\n      58 |     await expect(page.locator('.leftbar')).toBeAttached()\n    > 59 |     await expect(page.locator('.leftbar')).not.toBeVisible()\n         |                                                ^\n      60 |   })\n      61 | })\n      62 |\n        at ./task-5.spec.js:59:48\n    Error Context: test-results/task-5-page-width-799px-leftbar-not-visible-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-5.spec.js:57:3 › page width 799px › leftbar not visible ─────────────────\n  23 passed (7.4s)"
}
```
        
        
*Response (560 outputTokens):*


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
    <div class="root h-screen grid grid-cols-[0_1fr_minmax(200px,20vw)] lg:grid-cols-[minmax(0,min(200px,20vw))_1fr_minmax(200px,20vw)] grid-rows-[auto_1fr_auto]">
      <div class="header bg-blue-500 text-white p-4 col-span-3 grid grid-cols-[auto_1fr_auto]">
        <div class="logo bg-purple-600 px-6 py-2 rounded-lg flex items-center">LOGO</div>
        <div></div>
        <div class="menu grid grid-cols-3 gap-4">
          <div>Dashboard</div>
          <div>Settings</div>
          <div>Profile</div>
        </div>
      </div>
      <div class="leftbar bg-yellow-300 p-4 border-box hidden lg:block">
        Left Sidebar - This is the left sidebar that stays fixed on the left side of the root element
      </div>
      <div class="content bg-gray-100 p-4 overflow-auto border-box">
        Main Content - This is the main content area that takes up the remaining space between header and footer. It can scroll if the content is longer than the available space.
      </div>
      <div class="rightbar bg-green-300 p-4 border-box">
        Right Sidebar - This is the right sidebar that stays fixed on the right side of the root element
      </div>
      <div class="footer bg-gray-800 text-white p-4 col-span-3">
        Footer Content - This is the footer section that stays at the bottom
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
> npx @web-bench/test-util 5
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 24 tests using 6 workers
  1) [chromium] › test/task-5.spec.js:41:3 › page width 800px › .leftbar fixed left ────────────────
    Error: expect(received).toEqual(expected) // deep equality
    Expected: 160
    Received: 0
      42 |     const offset = await getOffset(page, '.leftbar')
      43 |     const body = await getOffset(page, 'body')
    > 44 |     expect(offset.width).toEqual(Math.min(200, body.width * 0.2)) // 160
         |                          ^
      45 |   })
      46 |
      47 |   test('.rightbar fixed right', async ({ page }) => {
        at ./task-5.spec.js:44:26
    Error Context: test-results/task-5-page-width-800px-leftbar-fixed-left-chromium/error-context.md
  2) [chromium] › test/task-5.spec.js:47:3 › page width 800px › .rightbar fixed right ──────────────
    Error: expect(received).toBeCloseTo(expected)
    Expected: 200
    Received: 600
    Expected precision:    2
    Expected difference: < 0.005
    Received difference:   400
      48 |     const offset = await getOffset(page, '.rightbar')
      49 |     const body = await getOffset(page, 'body')
    > 50 |     expect(offset.width).toBeCloseTo(Math.max(200, body.width * 0.2)) // 200
         |                          ^
      51 |   })
      52 | })
      53 |
        at ./task-5.spec.js:50:26
    Error Context: test-results/task-5-page-width-800px-rightbar-fixed-right-chromium/error-context.md
  3) [chromium] › test/task-5.spec.js:37:3 › page width 800px › leftbar visible ────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator:  locator('.leftbar')
    Expected: visible
    Received: hidden
    Timeout:  5000ms
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.leftbar')
        9 × locator resolved to <div class="leftbar bg-yellow-300 p-4 border-box hidden lg:block">↵        Left Sidebar - This is the left sidebar …</div>
          - unexpected value "hidden"
      36 |
      37 |   test('leftbar visible', async ({ page }) => {
    > 38 |     await expect(page.locator('.leftbar')).toBeVisible()
         |                                            ^
      39 |   })
      40 |
      41 |   test('.leftbar fixed left', async ({ page }) => {
        at ./task-5.spec.js:38:44
    Error Context: test-results/task-5-page-width-800px-leftbar-visible-chromium/error-context.md
  3 failed
    [chromium] › test/task-5.spec.js:37:3 › page width 800px › leftbar visible ─────────────────────
    [chromium] › test/task-5.spec.js:41:3 › page width 800px › .leftbar fixed left ─────────────────
    [chromium] › test/task-5.spec.js:47:3 › page width 800px › .rightbar fixed right ───────────────
  21 passed (7.5s)


			  
			  
