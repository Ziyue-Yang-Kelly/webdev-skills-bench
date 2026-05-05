
	  
# Evaluation Report for Parcel
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 14:45:28
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|6997|
|outputTokens|2140|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 2241 | 959 |
|task-2|❌ |❌ | 4756 | 1181 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
Setup project with parcel. Here are the requirements:
- Add dev and build to npm scripts.
- Set dev server port to environment variable `process.env.PROJECT_PORT`.
- Generate sourceMap after bundling(If parcel generates sourceMap by default, then you don't need to do anything here).
- Set output directory to `dist` for build command.
- Set output directory to `dist-serve` for dev command.

        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (2241 inputTokens):*
        
```json
{
  "files": {
    ".parcelrc": "{\n  \"extends\": \"@parcel/config-default\"\n}",
    "index.html": "<html>\n  <head>\n    <title>Project</title>\n  </head>\n  <body>\n    <div id=\"app\"></div>\n    <script type=\"module\" src=\"./src/index.js\"></script>\n  </body>\n</html>",
    "mock.json": "{\n  \"get /mock-api/ping\": {\n    \"code\": 0,\n    \"data\": \"mock\"\n  },\n  \"post /mock-api/add-project\": {\n    \"success\": true\n  }\n}",
    "package.json": "{\n  \"name\": \"project\",\n  \"description\": \"project\",\n  \"scripts\": {\n    \"dev\": \"\",\n    \"build\": \"\"\n  },\n  \"dependencies\": {\n    \"vue\": \"^3.3.4\",\n    \"react\": \"^18.2.0\",\n    \"react-dom\": \"^18.2.0\"\n  },\n  \"devDependencies\": {\n    \"parcel\": \"^2.9.3\",\n    \"@parcel/config-default\": \"^2.13.3\"\n  }\n}",
    "src/alias.js": "const alias = 'hello alias'\nexport default alias",
    "src/component.jsx": "function ReactComponent() {\n  return <>hello react</>\n}\n\nexport default ReactComponent",
    "src/component.vue": "<template>\n  <div>hello vue</div>\n</template>\n\n<script setup>\n</script>",
    "src/files/bar.ts": "export default 'files/bar'",
    "src/files/foo.ts": "export default 'files/foo'",
    "src/hello.md": "---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# hello markdown\n\n![markdown-bird-image](./images/bird.png)",
    "src/hello.zh.md": "---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# 你好 markdown\n\n![markdown-bird-image](../images/bird.png)",
    "src/images/TablerAntennaBars5.svg": "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"32\" height=\"32\" viewBox=\"0 0 24 24\"><path fill=\"none\" stroke=\"currentColor\" stroke-linecap=\"round\" stroke-linejoin=\"round\" stroke-width=\"2\" d=\"M6 18v-3m4 3v-6m4 6V9m4 9V6\"/></svg>",
    "src/images/bird.png": "<Binary content...>",
    "src/index.css": ".css {\n  color: rgb(0,0,255);\n}",
    "src/index.js": "console.log('log')\n\nfetch(`/postman/get?text=hello%20proxy`).then(async response => {\n  const json = await response.json()\n  const fetchNode = document.createElement('div')\n  document.body.appendChild(fetchNode)\n  fetchNode.textContent = json.args.text\n})\n\nfetch(`/mock-api/ping`).then(async response => {\n  const json = await response.json()\n  const mockGetNode = document.createElement('div')\n  document.body.appendChild(mockGetNode)\n  mockGetNode.textContent = `hello ${json.data}`\n})\n\nconst helloNode = document.createElement('div')\nhelloNode.textContent = 'hello world'\ndocument.body.appendChild(helloNode)\n\nconst obj = {}\nconst optionalChainingNode = document.createElement('div')\noptionalChainingNode.textContent = obj?.field || 'fallback'\ndocument.body.appendChild(optionalChainingNode)",
    "src/index.less": ".less {\n  color: rgb(0, 255, 0);\n}",
    "src/index.module.less": ".lessModules {\n  color: rgb(255, 0, 0);\n}",
    "src/index.ts": "export default function (): string {\n  return 'hello ts'\n}",
    "src/version.js": "const versionElement = document.createElement('div')\nversionElement.textContent = `hello ${process.env.__VERSION__}`\ndocument.body.appendChild(versionElement)"
  },
  "type": "normal",
  "task": "Setup project with parcel. Here are the requirements:\n- Add dev and build to npm scripts.\n- Set dev server port to environment variable `process.env.PROJECT_PORT`.\n- Generate sourceMap after bundling(If parcel generates sourceMap by default, then you don't need to do anything here).\n- Set output directory to `dist` for build command.\n- Set output directory to `dist-serve` for dev command.\n"
}
```
        
        
*Response (959 outputTokens):*


```parcelrc
.parcelrc
{
  "extends": "@parcel/config-default"
}
```
  
  

```html
index.html
<html>
  <head>
    <title>Project</title>
  </head>
  <body>
    <div id="app"></div>
    <script type="module" src="./src/index.js"></script>
  </body>
</html>
```
  
  

```json
mock.json
{
  "get /mock-api/ping": {
    "code": 0,
    "data": "mock"
  },
  "post /mock-api/add-project": {
    "success": true
  }
}
```
  
  

```json
package.json
{
  "name": "project",
  "description": "project",
  "scripts": {
    "dev": "cross-env PROJECT_PORT=${PROJECT_PORT:-1234} parcel serve index.html --dist-dir dist-serve --port $PROJECT_PORT",
    "build": "parcel build index.html --dist-dir dist"
  },
  "dependencies": {
    "vue": "^3.3.4",
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "parcel": "^2.9.3",
    "@parcel/config-default": "^2.13.3",
    "cross-env": "^7.0.3"
  }
}
```
  
  

```js
src/alias.js
const alias = 'hello alias'
export default alias
```
  
  

```jsx
src/component.jsx
function ReactComponent() {
  return <>hello react</>
}

export default ReactComponent
```
  
  

```vue
src/component.vue
<template>
  <div>hello vue</div>
</template>

<script setup>
</script>
```
  
  

```ts
src/files/bar.ts
export default 'files/bar'
```
  
  

```ts
src/files/foo.ts
export default 'files/foo'
```
  
  

```md
src/hello.md
---
author: hello frontmatter
tags:
  - foo
  - bar
---

# hello markdown

![markdown-bird-image](./images/bird.png)
```
  
  

```md
src/hello.zh.md
---
author: hello frontmatter
tags:
  - foo
  - bar
---

# 你好 markdown

![markdown-bird-image](../images/bird.png)
```
  
  

```svg
src/images/TablerAntennaBars5.svg
<svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24"><path fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18v-3m4 3v-6m4 6V9m4 9V6"/></svg>
```
  
  

```png
src/images/bird.png
<Binary content...>
```
  
  

```css
src/index.css
.css {
  color: rgb(0,0,255);
}
```
  
  

```js
src/index.js
console.log('log')

fetch(`/postman/get?text=hello%20proxy`).then(async response => {
  const json = await response.json()
  const fetchNode = document.createElement('div')
  document.body.appendChild(fetchNode)
  fetchNode.textContent = json.args.text
})

fetch(`/mock-api/ping`).then(async response => {
  const json = await response.json()
  const mockGetNode = document.createElement('div')
  document.body.appendChild(mockGetNode)
  mockGetNode.textContent = `hello ${json.data}`
})

const helloNode = document.createElement('div')
helloNode.textContent = 'hello world'
document.body.appendChild(helloNode)

const obj = {}
const optionalChainingNode = document.createElement('div')
optionalChainingNode.textContent = obj?.field || 'fallback'
document.body.appendChild(optionalChainingNode)
```
  
  

```less
src/index.less
.less {
  color: rgb(0, 255, 0);
}
```
  
  

```less
src/index.module.less
.lessModules {
  color: rgb(255, 0, 0);
}
```
  
  

```ts
src/index.ts
export default function (): string {
  return 'hello ts'
}
```
  
  

```js
src/version.js
const versionElement = document.createElement('div')
versionElement.textContent = `hello ${process.env.__VERSION__}`
document.body.appendChild(versionElement)
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ❌
        
*Description:*
Add path alias `@` for `src`.

Besides this:
Add `import alias from '@/alias'` in `src/index.js`.
Display `alias` value in `src/index.js`.

        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (2243 inputTokens):*
        
```json
{
  "files": {
    ".parcelrc": "{\n  \"extends\": \"@parcel/config-default\"\n}",
    "index.html": "<html>\n  <head>\n    <title>Project</title>\n  </head>\n  <body>\n    <div id=\"app\"></div>\n    <script type=\"module\" src=\"./src/index.js\"></script>\n  </body>\n</html>",
    "mock.json": "{\n  \"get /mock-api/ping\": {\n    \"code\": 0,\n    \"data\": \"mock\"\n  },\n  \"post /mock-api/add-project\": {\n    \"success\": true\n  }\n}",
    "package.json": "{\n  \"name\": \"project\",\n  \"description\": \"project\",\n  \"scripts\": {\n    \"dev\": \"cross-env PROJECT_PORT=${PROJECT_PORT:-1234} parcel serve index.html --dist-dir dist-serve --port $PROJECT_PORT\",\n    \"build\": \"parcel build index.html --dist-dir dist\"\n  },\n  \"dependencies\": {\n    \"vue\": \"^3.3.4\",\n    \"react\": \"^18.2.0\",\n    \"react-dom\": \"^18.2.0\"\n  },\n  \"devDependencies\": {\n    \"parcel\": \"^2.9.3\",\n    \"@parcel/config-default\": \"^2.13.3\",\n    \"cross-env\": \"^7.0.3\"\n  }\n}",
    "src/alias.js": "const alias = 'hello alias'\nexport default alias",
    "src/component.jsx": "function ReactComponent() {\n  return <>hello react</>\n}\n\nexport default ReactComponent",
    "src/component.vue": "<template>\n  <div>hello vue</div>\n</template>\n\n<script setup>\n</script>",
    "src/files/bar.ts": "export default 'files/bar'",
    "src/files/foo.ts": "export default 'files/foo'",
    "src/hello.md": "---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# hello markdown\n\n![markdown-bird-image](./images/bird.png)",
    "src/hello.zh.md": "---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# 你好 markdown\n\n![markdown-bird-image](../images/bird.png)",
    "src/images/TablerAntennaBars5.svg": "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"32\" height=\"32\" viewBox=\"0 0 24 24\"><path fill=\"none\" stroke=\"currentColor\" stroke-linecap=\"round\" stroke-linejoin=\"round\" stroke-width=\"2\" d=\"M6 18v-3m4 3v-6m4 6V9m4 9V6\"/></svg>",
    "src/images/bird.png": "<Binary content...>",
    "src/index.css": ".css {\n  color: rgb(0,0,255);\n}",
    "src/index.js": "console.log('log')\n\nfetch(`/postman/get?text=hello%20proxy`).then(async response => {\n  const json = await response.json()\n  const fetchNode = document.createElement('div')\n  document.body.appendChild(fetchNode)\n  fetchNode.textContent = json.args.text\n})\n\nfetch(`/mock-api/ping`).then(async response => {\n  const json = await response.json()\n  const mockGetNode = document.createElement('div')\n  document.body.appendChild(mockGetNode)\n  mockGetNode.textContent = `hello ${json.data}`\n})\n\nconst helloNode = document.createElement('div')\nhelloNode.textContent = 'hello world'\ndocument.body.appendChild(helloNode)\n\nconst obj = {}\nconst optionalChainingNode = document.createElement('div')\noptionalChainingNode.textContent = obj?.field || 'fallback'\ndocument.body.appendChild(optionalChainingNode)",
    "src/index.less": ".less {\n  color: rgb(0, 255, 0);\n}",
    "src/index.module.less": ".lessModules {\n  color: rgb(255, 0, 0);\n}",
    "src/index.ts": "export default function (): string {\n  return 'hello ts'\n}",
    "src/version.js": "const versionElement = document.createElement('div')\nversionElement.textContent = `hello ${process.env.__VERSION__}`\ndocument.body.appendChild(versionElement)"
  },
  "type": "normal",
  "task": "Add path alias `@` for `src`.\n\nBesides this:\nAdd `import alias from '@/alias'` in `src/index.js`.\nDisplay `alias` value in `src/index.js`.\n"
}
```
        
        
*Response (263 outputTokens):*


```parcelrc
.parcelrc
{
  "extends": "@parcel/config-default",
  "alias": {
    "@": "./src"
  }
}
```
  
  

```js
src/index.js
import alias from '@/alias'

console.log('log')

fetch(`/postman/get?text=hello%20proxy`).then(async response => {
  const json = await response.json()
  const fetchNode = document.createElement('div')
  document.body.appendChild(fetchNode)
  fetchNode.textContent = json.args.text
})

fetch(`/mock-api/ping`).then(async response => {
  const json = await response.json()
  const mockGetNode = document.createElement('div')
  document.body.appendChild(mockGetNode)
  mockGetNode.textContent = `hello ${json.data}`
})

const helloNode = document.createElement('div')
helloNode.textContent = 'hello world'
document.body.appendChild(helloNode)

const obj = {}
const optionalChainingNode = document.createElement('div')
optionalChainingNode.textContent = obj?.field || 'fallback'
document.body.appendChild(optionalChainingNode)

const aliasNode = document.createElement('div')
aliasNode.textContent = alias
document.body.appendChild(aliasNode)
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/parcel@0.0.1 test
> npx @web-bench/test-util 2
 test/task-1.spec test/task-2.spec 
[WebServer] 
[WebServer] > dev
[WebServer] > cross-env PROJECT_PORT=${PROJECT_PORT:-1234} parcel serve index.html --dist-dir dist-serve --port $PROJECT_PORT
[WebServer] 
Error: Process from config.webServer was not able to start. Exit code: 1



#### 2nd Attempt ❌
        
*Description:*
Add path alias `@` for `src`.

Besides this:
Add `import alias from '@/alias'` in `src/index.js`.
Display `alias` value in `src/index.js`.

        

*Screenshot:*
![screenshot-task-2-1](./task-2-2.png)

        
    
*Request (2513 inputTokens):*
        
```json
{
  "files": {
    ".parcelrc": "{\n  \"extends\": \"@parcel/config-default\",\n  \"alias\": {\n    \"@\": \"./src\"\n  }\n}",
    "index.html": "<html>\n  <head>\n    <title>Project</title>\n  </head>\n  <body>\n    <div id=\"app\"></div>\n    <script type=\"module\" src=\"./src/index.js\"></script>\n  </body>\n</html>",
    "mock.json": "{\n  \"get /mock-api/ping\": {\n    \"code\": 0,\n    \"data\": \"mock\"\n  },\n  \"post /mock-api/add-project\": {\n    \"success\": true\n  }\n}",
    "package.json": "{\n  \"name\": \"project\",\n  \"description\": \"project\",\n  \"scripts\": {\n    \"dev\": \"cross-env PROJECT_PORT=${PROJECT_PORT:-1234} parcel serve index.html --dist-dir dist-serve --port $PROJECT_PORT\",\n    \"build\": \"parcel build index.html --dist-dir dist\"\n  },\n  \"dependencies\": {\n    \"vue\": \"^3.3.4\",\n    \"react\": \"^18.2.0\",\n    \"react-dom\": \"^18.2.0\"\n  },\n  \"devDependencies\": {\n    \"parcel\": \"^2.9.3\",\n    \"@parcel/config-default\": \"^2.13.3\",\n    \"cross-env\": \"^7.0.3\"\n  }\n}",
    "src/alias.js": "const alias = 'hello alias'\nexport default alias",
    "src/component.jsx": "function ReactComponent() {\n  return <>hello react</>\n}\n\nexport default ReactComponent",
    "src/component.vue": "<template>\n  <div>hello vue</div>\n</template>\n\n<script setup>\n</script>",
    "src/files/bar.ts": "export default 'files/bar'",
    "src/files/foo.ts": "export default 'files/foo'",
    "src/hello.md": "---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# hello markdown\n\n![markdown-bird-image](./images/bird.png)",
    "src/hello.zh.md": "---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# 你好 markdown\n\n![markdown-bird-image](../images/bird.png)",
    "src/images/TablerAntennaBars5.svg": "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"32\" height=\"32\" viewBox=\"0 0 24 24\"><path fill=\"none\" stroke=\"currentColor\" stroke-linecap=\"round\" stroke-linejoin=\"round\" stroke-width=\"2\" d=\"M6 18v-3m4 3v-6m4 6V9m4 9V6\"/></svg>",
    "src/images/bird.png": "<Binary content...>",
    "src/index.css": ".css {\n  color: rgb(0,0,255);\n}",
    "src/index.js": "import alias from '@/alias'\n\nconsole.log('log')\n\nfetch(`/postman/get?text=hello%20proxy`).then(async response => {\n  const json = await response.json()\n  const fetchNode = document.createElement('div')\n  document.body.appendChild(fetchNode)\n  fetchNode.textContent = json.args.text\n})\n\nfetch(`/mock-api/ping`).then(async response => {\n  const json = await response.json()\n  const mockGetNode = document.createElement('div')\n  document.body.appendChild(mockGetNode)\n  mockGetNode.textContent = `hello ${json.data}`\n})\n\nconst helloNode = document.createElement('div')\nhelloNode.textContent = 'hello world'\ndocument.body.appendChild(helloNode)\n\nconst obj = {}\nconst optionalChainingNode = document.createElement('div')\noptionalChainingNode.textContent = obj?.field || 'fallback'\ndocument.body.appendChild(optionalChainingNode)\n\nconst aliasNode = document.createElement('div')\naliasNode.textContent = alias\ndocument.body.appendChild(aliasNode)",
    "src/index.less": ".less {\n  color: rgb(0, 255, 0);\n}",
    "src/index.module.less": ".lessModules {\n  color: rgb(255, 0, 0);\n}",
    "src/index.ts": "export default function (): string {\n  return 'hello ts'\n}",
    "src/version.js": "const versionElement = document.createElement('div')\nversionElement.textContent = `hello ${process.env.__VERSION__}`\ndocument.body.appendChild(versionElement)"
  },
  "type": "normal",
  "task": "Add path alias `@` for `src`.\n\nBesides this:\nAdd `import alias from '@/alias'` in `src/index.js`.\nDisplay `alias` value in `src/index.js`.\n",
  "error": "> @web-bench/parcel@0.0.1 test\n> npx @web-bench/test-util 2\n test/task-1.spec test/task-2.spec \n[WebServer] \n[WebServer] > dev\n[WebServer] > cross-env PROJECT_PORT=${PROJECT_PORT:-1234} parcel serve index.html --dist-dir dist-serve --port $PROJECT_PORT\n[WebServer] \nError: Process from config.webServer was not able to start. Exit code: 1"
}
```
        
        
*Response (918 outputTokens):*


```parcelrc
.parcelrc
{
  "extends": "@parcel/config-default",
  "alias": {
    "@": "./src"
  }
}
/index.html
<html>
  <head>
    <title>Project</title>
  </head>
  <body>
    <div id="app"></div>
    <script type="module" src="./src/index.js"></script>
  </body>
</html>
/mock.json
{
  "get /mock-api/ping": {
    "code": 0,
    "data": "mock"
  },
  "post /mock-api/add-project": {
    "success": true
  }
}
/package.json
{
  "name": "project",
  "description": "project",
  "scripts": {
    "dev": "cross-env PROJECT_PORT=${PROJECT_PORT:-1234} parcel serve index.html --dist-dir dist-serve --port $PROJECT_PORT",
    "build": "parcel build index.html --dist-dir dist"
  },
  "dependencies": {
    "vue": "^3.3.4",
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "parcel": "^2.9.3",
    "@parcel/config-default": "^2.13.3",
    "cross-env": "^7.0.3"
  }
}
/src/alias.js
const alias = 'hello alias'
export default alias
/src/component.jsx
function ReactComponent() {
  return <>hello react</>
}

export default ReactComponent
/src/component.vue
<template>
  <div>hello vue</div>
</template>

<script setup>
</script>
/src/files/bar.ts
export default 'files/bar'
/src/files/foo.ts
export default 'files/foo'
/src/hello.md
---
author: hello frontmatter
tags:
  - foo
  - bar
---

# hello markdown

![markdown-bird-image](./images/bird.png)
/src/hello.zh.md
---
author: hello frontmatter
tags:
  - foo
  - bar
---

# 你好 markdown

![markdown-bird-image](../images/bird.png)
/src/images/TablerAntennaBars5.svg
<svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24"><path fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18v-3m4 3v-6m4 6V9m4 9V6"/></svg>
/src/images/bird.png
<Binary content...>
/src/index.css
.css {
  color: rgb(0,0,255);
}
/src/index.js
import alias from '@/alias'

console.log('log')

fetch(`/postman/get?text=hello%20proxy`).then(async response => {
  const json = await response.json()
  const fetchNode = document.createElement('div')
  document.body.appendChild(fetchNode)
  fetchNode.textContent = json.args.text
})

fetch(`/mock-api/ping`).then(async response => {
  const json = await response.json()
  const mockGetNode = document.createElement('div')
  document.body.appendChild(mockGetNode)
  mockGetNode.textContent = `hello ${json.data}`
})

const helloNode = document.createElement('div')
helloNode.textContent = 'hello world'
document.body.appendChild(helloNode)

const obj = {}
const optionalChainingNode = document.createElement('div')
optionalChainingNode.textContent = obj?.field || 'fallback'
document.body.appendChild(optionalChainingNode)

const aliasNode = document.createElement('div')
aliasNode.textContent = alias
document.body.appendChild(aliasNode)
/src/index.less
.less {
  color: rgb(0, 255, 0);
}
/src/index.module.less
.lessModules {
  color: rgb(255, 0, 0);
}
/src/index.ts
export default function (): string {
  return 'hello ts'
}
/src/version.js
const versionElement = document.createElement('div')
versionElement.textContent = `hello ${process.env.__VERSION__}`
document.body.appendChild(versionElement)
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/parcel@0.0.1 test
> npx @web-bench/test-util 2
 test/task-1.spec test/task-2.spec 
[WebServer] 
[WebServer] > dev
[WebServer] > cross-env PROJECT_PORT=${PROJECT_PORT:-1234} parcel serve index.html --dist-dir dist-serve --port $PROJECT_PORT
[WebServer] 
Error: Process from config.webServer was not able to start. Exit code: 1


			  
			  
