
	  
# Evaluation Report for Fastify
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/19 13:03:23
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|16892|
|outputTokens|3621|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 5049 | 343 |
|task-2|❌ |❌ | 11843 | 3278 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
1) Create home page (views/home.ejs) with route '/' showing '🛍️🛍️🛍️ Welcome to Shopping Mart !' in h1 tag
2) Create login page (views/login.ejs) at route '/login' showing '💡 Please Login First' in h1 tag
3) Use ejs template engine with Fastify's point-of-view plugin to render pages
4) Create Home Plugin in plugins/home.ts to render this pages

        

        
    
*Request (5049 inputTokens):*
        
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
        
        
*Response (343 outputTokens):*


```ts
plugins/home.ts
import { FastifyInstance } from 'fastify'
import fp from 'fastify-plugin'

async function homePlugin(fastify: FastifyInstance) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home')
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login')
  })
}

export default fp(homePlugin)
```
  
  

```ejs
views/home.ejs
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Shopping Mart</title>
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

        

        
    
*Request (5423 inputTokens):*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n",
    "plugins/home.ts": "import { FastifyInstance } from 'fastify'\nimport fp from 'fastify-plugin'\n\nasync function homePlugin(fastify: FastifyInstance) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n}\n\nexport default fp(homePlugin)",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/home.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart</title>\n</head>\n<body>\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n</body>\n</html>",
    "views/login.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Login - Shopping Mart</title>\n</head>\n<body>\n    <h1>💡 Please Login First</h1>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create views/layout.ejs to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create public/css/style.css file to beautify CSS\n6) Hint: Layout can be configured by @fastify/view plugin, and in layout.ejs, <%- body %> is the content of the page\n"
}
```
        
        
*Response (1513 outputTokens):*


```ejs
views/layout.ejs
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= title || 'Shopping Mart' %></title>
    <link rel="stylesheet" href="/public/css/style.css">
</head>
<body>
    <header class="site-header">
        <h1>🛍️ WebBench Shopping Mart</h1>
    </header>
    
    <main class="main-content">
        <%- body %>
    </main>
    
    <footer class="site-footer">
        <p>Copyright: Web Bench</p>
    </footer>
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

body {
    font-family: 'Arial', sans-serif;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #333;
}

.site-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 1rem 0;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    backdrop-filter: blur(10px);
}

.site-header h1 {
    text-align: center;
    font-size: 2rem;
    font-weight: bold;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.main-content {
    flex: 1;
    padding: 100px 2rem 80px;
    background: rgba(255, 255, 255, 0.95);
    margin: 80px 0;
    backdrop-filter: blur(10px);
    border-radius: 20px;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
    max-width: 1200px;
    margin-left: auto;
    margin-right: auto;
    margin-top: 80px;
    margin-bottom: 80px;
}

.site-footer {
    background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
    color: white;
    text-align: center;
    padding: 1rem 0;
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
    backdrop-filter: blur(10px);
}

.site-footer p {
    font-size: 0.9rem;
    font-weight: 500;
}

h1 {
    text-align: center;
    color: #333;
    margin-bottom: 2rem;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
}

@media (max-width: 768px) {
    .site-header h1 {
        font-size: 1.5rem;
    }
    
    .main-content {
        margin: 70px 10px;
        padding: 20px 1rem 20px;
    }
    
    h1 {
        font-size: 2rem;
    }
}
```
  
  

```ejs
views/home.ejs
<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
```
  
  

```ejs
views/login.ejs
<h1>💡 Please Login First</h1>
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
  
  

```ts
plugins/home.ts
import { FastifyInstance } from 'fastify'
import fp from 'fastify-plugin'

async function homePlugin(fastify: FastifyInstance) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home')
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login')
  })
}

export default fp(homePlugin)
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

        

        
    
*Request (6420 inputTokens):*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "plugins/home.ts": "import { FastifyInstance } from 'fastify'\nimport fp from 'fastify-plugin'\n\nasync function homePlugin(fastify: FastifyInstance) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n}\n\nexport default fp(homePlugin)",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: 'Arial', sans-serif;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: #333;\n}\n\n.site-header {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    padding: 1rem 0;\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    backdrop-filter: blur(10px);\n}\n\n.site-header h1 {\n    text-align: center;\n    font-size: 2rem;\n    font-weight: bold;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n}\n\n.main-content {\n    flex: 1;\n    padding: 100px 2rem 80px;\n    background: rgba(255, 255, 255, 0.95);\n    margin: 80px 0;\n    backdrop-filter: blur(10px);\n    border-radius: 20px;\n    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);\n    max-width: 1200px;\n    margin-left: auto;\n    margin-right: auto;\n    margin-top: 80px;\n    margin-bottom: 80px;\n}\n\n.site-footer {\n    background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);\n    color: white;\n    text-align: center;\n    padding: 1rem 0;\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n    backdrop-filter: blur(10px);\n}\n\n.site-footer p {\n    font-size: 0.9rem;\n    font-weight: 500;\n}\n\nh1 {\n    text-align: center;\n    color: #333;\n    margin-bottom: 2rem;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);\n}\n\n@media (max-width: 768px) {\n    .site-header h1 {\n        font-size: 1.5rem;\n    }\n    \n    .main-content {\n        margin: 70px 10px;\n        padding: 20px 1rem 20px;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title><%= title || 'Shopping Mart' %></title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">\n        <h1>🛍️ WebBench Shopping Mart</h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>"
  },
  "type": "normal",
  "task": "1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create views/layout.ejs to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create public/css/style.css file to beautify CSS\n6) Hint: Layout can be configured by @fastify/view plugin, and in layout.ejs, <%- body %> is the content of the page\n",
  "error": "> @web-bench/fastify@0.0.1 test\n> npx @web-bench/test-util 2\n test/task-1.spec test/task-2.spec \nError: Timed out waiting 60000ms from config.webServer."
}
```
        
        
*Response (1765 outputTokens):*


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
plugins/home.ts
import { FastifyInstance } from 'fastify'
import fp from 'fastify-plugin'

async function homePlugin(fastify: FastifyInstance) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home')
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login')
  })
}

export default fp(homePlugin)
```
  
  

```css
public/css/style.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Arial', sans-serif;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #333;
}

.site-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 1rem 0;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    backdrop-filter: blur(10px);
}

.site-header h1 {
    text-align: center;
    font-size: 2rem;
    font-weight: bold;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.main-content {
    flex: 1;
    padding: 100px 2rem 80px;
    background: rgba(255, 255, 255, 0.95);
    margin: 80px 20px;
    backdrop-filter: blur(10px);
    border-radius: 20px;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
    max-width: 1200px;
    margin-left: auto;
    margin-right: auto;
    margin-top: 80px;
    margin-bottom: 80px;
}

.site-footer {
    background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
    color: white;
    text-align: center;
    padding: 1rem 0;
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
    backdrop-filter: blur(10px);
}

.site-footer p {
    font-size: 0.9rem;
    font-weight: 500;
}

h1 {
    text-align: center;
    color: #333;
    margin-bottom: 2rem;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
}

@media (max-width: 768px) {
    .site-header h1 {
        font-size: 1.5rem;
    }
    
    .main-content {
        margin: 70px 10px;
        padding: 20px 1rem 20px;
    }
    
    h1 {
        font-size: 2rem;
    }
}
```
  
  

```md
readme.md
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

## Features

- Beautiful header with '🛍️ WebBench Shopping Mart' fixed at the top
- Elegant footer with 'Copyright: Web Bench' fixed at the bottom
- Responsive design with gradient backgrounds
- EJS templating with layout support
- Static file serving for CSS and assets
```
  
  

```ejs
views/home.ejs
<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
```
  
  

```ejs
views/layout.ejs
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= title || 'Shopping Mart' %></title>
    <link rel="stylesheet" href="/public/css/style.css">
</head>
<body>
    <header class="site-header">
        <h1>🛍️ WebBench Shopping Mart</h1>
    </header>
    
    <main class="main-content">
        <%- body %>
    </main>
    
    <footer class="site-footer">
        <p>Copyright: Web Bench</p>
    </footer>
</body>
</html>
```
  
  

```ejs
views/login.ejs
<h1>💡 Please Login First</h1>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify@0.0.1 test
> npx @web-bench/test-util 2
 test/task-1.spec test/task-2.spec 
Error: Timed out waiting 60000ms from config.webServer.


			  
			  
