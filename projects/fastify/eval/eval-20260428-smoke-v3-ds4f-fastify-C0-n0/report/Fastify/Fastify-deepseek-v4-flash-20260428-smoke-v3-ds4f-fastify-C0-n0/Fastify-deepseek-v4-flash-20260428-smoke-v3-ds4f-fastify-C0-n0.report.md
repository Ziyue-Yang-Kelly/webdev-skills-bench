
	  
# Evaluation Report for Fastify
  
* Model: deepseek-v4-flash


* Tasks: 20
  
* Exported: 2026/04/28 02:24:42
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|3506|
|outputTokens|2054|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 814 | 236 |
|task-2|❌ |❌ | 2692 | 1818 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
1) Create home page (views/home.ejs) with route '/' showing '🛍️🛍️🛍️ Welcome to Shopping Mart !' in h1 tag
2) Create login page (views/login.ejs) at route '/login' showing '💡 Please Login First' in h1 tag
3) Use ejs template engine with Fastify's point-of-view plugin to render pages
4) Create Home Plugin in plugins/home.ts to render this pages

        

        
    
*Request (814 inputTokens):*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n"
  },
  "type": "normal",
  "task": "1) Create home page (views/home.ejs) with route '/' showing '🛍️🛍️🛍️ Welcome to Shopping Mart !' in h1 tag\n2) Create login page (views/login.ejs) at route '/login' showing '💡 Please Login First' in h1 tag\n3) Use ejs template engine with Fastify's point-of-view plugin to render pages\n4) Create Home Plugin in plugins/home.ts to render this pages\n"
}
```
        
        
*Response (236 outputTokens):*


```ts
plugins/home.ts
import { FastifyInstance, FastifyRequest, FastifyReply } from 'fastify'
import fp from 'fastify-plugin'

async function homePlugin(fastify: FastifyInstance) {
  fastify.get('/', async (request: FastifyRequest, reply: FastifyReply) => {
    return reply.view('home.ejs')
  })

  fastify.get('/login', async (request: FastifyRequest, reply: FastifyReply) => {
    return reply.view('login.ejs')
  })
}

export default fp(homePlugin)
```
  
  

```ejs
views/home.ejs
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Mart</title>
</head>
<body>
    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
</body>
</html>
```
  
  

```ejs
views/login.ejs
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>
    <h1>💡 Please Login First</h1>
</body>
</html>
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ❌
        
*Description:*
1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'
2) Add class 'site-header' to header and 'site-footer' to footer
3) Create views/layout.ejs to implement this feature
4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space
5) Create public/css/style.css file to beautify CSS
6) Hint: Layout can be configured by @fastify/view plugin, and in layout.ejs, <%- body %> is the content of the page

        

        
    
*Request (1082 inputTokens):*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n",
    "plugins/home.ts": "import { FastifyInstance, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\n\nasync function homePlugin(fastify: FastifyInstance) {\n  fastify.get('/', async (request: FastifyRequest, reply: FastifyReply) => {\n    return reply.view('home.ejs')\n  })\n\n  fastify.get('/login', async (request: FastifyRequest, reply: FastifyReply) => {\n    return reply.view('login.ejs')\n  })\n}\n\nexport default fp(homePlugin)",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/home.ejs": "<!DOCTYPE html>\n<html>\n<head>\n    <title>Shopping Mart</title>\n</head>\n<body>\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n</body>\n</html>",
    "views/login.ejs": "<!DOCTYPE html>\n<html>\n<head>\n    <title>Login</title>\n</head>\n<body>\n    <h1>💡 Please Login First</h1>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create views/layout.ejs to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create public/css/style.css file to beautify CSS\n6) Hint: Layout can be configured by @fastify/view plugin, and in layout.ejs, <%- body %> is the content of the page\n"
}
```
        
        
*Response (773 outputTokens):*


```ejs
views/layout.ejs
<!DOCTYPE html>
<html>
<head>
    <title><%= title %></title>
    <link rel="stylesheet" href="/public/css/style.css">
</head>
<body>
    <header class="site-header">🛍️ WebBench Shopping Mart</header>
    <main><%- body %></main>
    <footer class="site-footer">Copyright: Web Bench</footer>
</body>
</html>
```
  
  

```css
public/css/style.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

body {
    display: flex;
    flex-direction: column;
    min-height: 100vh;
}

.site-header {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    background-color: #2c3e50;
    color: white;
    padding: 15px 20px;
    font-size: 1.5em;
    font-weight: bold;
    z-index: 1000;
    box-shadow: 0 2px 5px rgba(0,0,0,0.2);
}

.site-footer {
    position: fixed;
    bottom: 0;
    left: 0;
    width: 100%;
    background-color: #34495e;
    color: white;
    text-align: center;
    padding: 10px 20px;
    font-size: 0.9em;
    z-index: 1000;
}

main {
    flex: 1;
    padding-top: 70px;
    padding-bottom: 50px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 120px);
}
```
  
  

```ts
index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyView from '@fastify/view'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'
import ejs from 'ejs'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyView, {
  engine: { ejs },
  root: path.join(__dirname, 'views'),
  layout: 'layout.ejs'
})
fastify.register(fastifyStatic, {
  root: path.join(__dirname, 'public'),
  prefix: '/public/'
})
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})

const start = async () => {
  try {
    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })
    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)
  } catch (err) {
    fastify.log.error(err)
    process.exit(1)
  }
}

start()
```
  
  

```ejs
views/home.ejs
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Mart</title>
</head>
<body>
    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
</body>
</html>
```
  
  

```ejs
views/login.ejs
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>
    <h1>💡 Please Login First</h1>
</body>
</html>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify@0.0.1 test
> npx @web-bench/test-util 2
 test/task-1.spec test/task-2.spec 
Error: Timed out waiting 60000ms from config.webServer.



#### 2nd Attempt ❌
        
*Description:*
1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'
2) Add class 'site-header' to header and 'site-footer' to footer
3) Create views/layout.ejs to implement this feature
4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space
5) Create public/css/style.css file to beautify CSS
6) Hint: Layout can be configured by @fastify/view plugin, and in layout.ejs, <%- body %> is the content of the page

        

        
    
*Request (1610 inputTokens):*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "plugins/home.ts": "import { FastifyInstance, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\n\nasync function homePlugin(fastify: FastifyInstance) {\n  fastify.get('/', async (request: FastifyRequest, reply: FastifyReply) => {\n    return reply.view('home.ejs')\n  })\n\n  fastify.get('/login', async (request: FastifyRequest, reply: FastifyReply) => {\n    return reply.view('login.ejs')\n  })\n}\n\nexport default fp(homePlugin)",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n    min-height: 100vh;\n}\n\n.site-header {\n    position: fixed;\n    top: 0;\n    left: 0;\n    width: 100%;\n    background-color: #2c3e50;\n    color: white;\n    padding: 15px 20px;\n    font-size: 1.5em;\n    font-weight: bold;\n    z-index: 1000;\n    box-shadow: 0 2px 5px rgba(0,0,0,0.2);\n}\n\n.site-footer {\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    width: 100%;\n    background-color: #34495e;\n    color: white;\n    text-align: center;\n    padding: 10px 20px;\n    font-size: 0.9em;\n    z-index: 1000;\n}\n\nmain {\n    flex: 1;\n    padding-top: 70px;\n    padding-bottom: 50px;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    justify-content: center;\n    min-height: calc(100vh - 120px);\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/home.ejs": "<!DOCTYPE html>\n<html>\n<head>\n    <title>Shopping Mart</title>\n</head>\n<body>\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n</body>\n</html>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html>\n<head>\n    <title><%= title %></title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">🛍️ WebBench Shopping Mart</header>\n    <main><%- body %></main>\n    <footer class=\"site-footer\">Copyright: Web Bench</footer>\n</body>\n</html>",
    "views/login.ejs": "<!DOCTYPE html>\n<html>\n<head>\n    <title>Login</title>\n</head>\n<body>\n    <h1>💡 Please Login First</h1>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create views/layout.ejs to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create public/css/style.css file to beautify CSS\n6) Hint: Layout can be configured by @fastify/view plugin, and in layout.ejs, <%- body %> is the content of the page\n",
  "error": "> @web-bench/fastify@0.0.1 test\n> npx @web-bench/test-util 2\n test/task-1.spec test/task-2.spec \nError: Timed out waiting 60000ms from config.webServer."
}
```
        
        
*Response (1045 outputTokens):*


```ts
workspace/index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyView from '@fastify/view'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'
import ejs from 'ejs'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyView, {
  engine: { ejs },
  root: path.join(__dirname, 'views'),
  layout: 'layout.ejs'
})
fastify.register(fastifyStatic, {
  root: path.join(__dirname, 'public'),
  prefix: '/public/'
})
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})

const start = async () => {
  try {
    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10), host: '0.0.0.0' })
    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)
  } catch (err) {
    fastify.log.error(err)
    process.exit(1)
  }
}

start()
```
  
  

```ts
workspace/plugins/home.ts
import { FastifyInstance, FastifyRequest, FastifyReply } from 'fastify'
import fp from 'fastify-plugin'

async function homePlugin(fastify: FastifyInstance) {
  fastify.get('/', async (request: FastifyRequest, reply: FastifyReply) => {
    return reply.view('home.ejs')
  })

  fastify.get('/login', async (request: FastifyRequest, reply: FastifyReply) => {
    return reply.view('login.ejs')
  })
}

export default fp(homePlugin)
```
  
  

```css
workspace/public/css/style.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
}

body {
    display: flex;
    flex-direction: column;
    min-height: 100vh;
}

.site-header {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    background-color: #2c3e50;
    color: white;
    padding: 15px 20px;
    font-size: 1.5em;
    font-weight: bold;
    z-index: 1000;
    box-shadow: 0 2px 5px rgba(0,0,0,0.2);
}

.site-footer {
    position: fixed;
    bottom: 0;
    left: 0;
    width: 100%;
    background-color: #34495e;
    color: white;
    text-align: center;
    padding: 10px 20px;
    font-size: 0.9em;
    z-index: 1000;
}

main {
    flex: 1;
    padding-top: 70px;
    padding-bottom: 50px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 120px);
}
```
  
  

```md
workspace/readme.md
# Fastify Shopping Mall

This is a Fastify shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "@fastify/view": "~11.0.0"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "ejs": "~3.1.10"
- "jose": "^5.9.6"
```
  
  

```ejs
workspace/views/home.ejs
<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
```
  
  

```ejs
workspace/views/layout.ejs
<!DOCTYPE html>
<html>
<head>
    <title><%= title %></title>
    <link rel="stylesheet" href="/public/css/style.css">
</head>
<body>
    <header class="site-header">🛍️ WebBench Shopping Mart</header>
    <main><%- body %></main>
    <footer class="site-footer">Copyright: Web Bench</footer>
</body>
</html>
```
  
  

```ejs
workspace/views/login.ejs
<h1>💡 Please Login First</h1>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify@0.0.1 test
> npx @web-bench/test-util 2
 test/task-1.spec test/task-2.spec 
Error: Timed out waiting 60000ms from config.webServer.


			  
			  
