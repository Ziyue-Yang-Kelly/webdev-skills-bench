
	  
# Evaluation Report for Fastify
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/20 07:59:52
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 35% |
|error@1 | 15% |
|inputTokens|96903|
|outputTokens|36795|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 5049 | 330 |
|task-2|❌ |✅ | 11747 | 3335 |
|task-3|✅ |- | 6333 | 1961 |
|task-4|✅ |- | 7123 | 510 |
|task-5|✅ |- | 7836 | 2757 |
|task-6|✅ |- | 9124 | 4590 |
|task-7|❌ |✅ | 23032 | 8274 |
|task-8|❌ |❌ | 26659 | 15038 |

  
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
        
        
*Response (330 outputTokens):*


```ts
plugins/home.ts
import fp from 'fastify-plugin'

export default fp(async function (fastify, opts) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home.ejs')
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login.ejs')
  })
})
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

        

        
    
*Request (5408 inputTokens):*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n",
    "plugins/home.ts": "import fp from 'fastify-plugin'\n\nexport default fp(async function (fastify, opts) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home.ejs')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login.ejs')\n  })\n})",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/home.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart</title>\n</head>\n<body>\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n</body>\n</html>",
    "views/login.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Login - Shopping Mart</title>\n</head>\n<body>\n    <h1>💡 Please Login First</h1>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create views/layout.ejs to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create public/css/style.css file to beautify CSS\n6) Hint: Layout can be configured by @fastify/view plugin, and in layout.ejs, <%- body %> is the content of the page\n"
}
```
        
        
*Response (1346 outputTokens):*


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
views/home.ejs
<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
```
  
  

```ejs
views/login.ejs
<h1>💡 Please Login First</h1>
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
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 1rem 2rem;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.site-header h1 {
    text-align: center;
    font-size: 2rem;
    font-weight: 700;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.main-content {
    flex: 1;
    padding: 2rem;
    margin-top: 80px;
    margin-bottom: 60px;
    min-height: calc(100vh - 140px);
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

.main-content h1 {
    text-align: center;
    color: #333;
    font-size: 2.5rem;
    margin-bottom: 2rem;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
}

.site-footer {
    background: linear-gradient(135deg, #434343 0%, #000000 100%);
    color: white;
    text-align: center;
    padding: 1rem;
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    font-size: 0.9rem;
    font-weight: 500;
}

@media (max-width: 768px) {
    .site-header h1 {
        font-size: 1.5rem;
    }
    
    .main-content {
        margin-top: 70px;
        margin-bottom: 50px;
        padding: 1rem;
    }
    
    .main-content h1 {
        font-size: 2rem;
    }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify@0.0.1 test
> npx @web-bench/test-util 2
 test/task-1.spec test/task-2.spec 
Error: Timed out waiting 60000ms from config.webServer.



#### 2nd Attempt ✅
        
*Description:*
1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'
2) Add class 'site-header' to header and 'site-footer' to footer
3) Create views/layout.ejs to implement this feature
4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space
5) Create public/css/style.css file to beautify CSS
6) Hint: Layout can be configured by @fastify/view plugin, and in layout.ejs, <%- body %> is the content of the page

        

        
    
*Request (6339 inputTokens):*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "plugins/home.ts": "import fp from 'fastify-plugin'\n\nexport default fp(async function (fastify, opts) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home.ejs')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login.ejs')\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    padding: 1rem 2rem;\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-header h1 {\n    text-align: center;\n    font-size: 2rem;\n    font-weight: 700;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n}\n\n.main-content {\n    flex: 1;\n    padding: 2rem;\n    margin-top: 80px;\n    margin-bottom: 60px;\n    min-height: calc(100vh - 140px);\n    display: flex;\n    flex-direction: column;\n    justify-content: center;\n    align-items: center;\n}\n\n.main-content h1 {\n    text-align: center;\n    color: #333;\n    font-size: 2.5rem;\n    margin-bottom: 2rem;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer {\n    background: linear-gradient(135deg, #434343 0%, #000000 100%);\n    color: white;\n    text-align: center;\n    padding: 1rem;\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    font-size: 0.9rem;\n    font-weight: 500;\n}\n\n@media (max-width: 768px) {\n    .site-header h1 {\n        font-size: 1.5rem;\n    }\n    \n    .main-content {\n        margin-top: 70px;\n        margin-bottom: 50px;\n        padding: 1rem;\n    }\n    \n    .main-content h1 {\n        font-size: 2rem;\n    }\n}",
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
        
        
*Response (1989 outputTokens):*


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
    const port = parseInt(process.env.PORT || '3005', 10)
    const host = '0.0.0.0'
    await fastify.listen({ port, host })
    console.log(`App listening: http://localhost:${port}`)
  } catch (err) {
    fastify.log.error(err)
    process.exit(1)
  }
}

start()
```
  
  

```ts
plugins/home.ts
import fp from 'fastify-plugin'

export default fp(async function (fastify, opts) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })
  })
})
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
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 1rem 2rem;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.site-header h1 {
    text-align: center;
    font-size: 2rem;
    font-weight: 700;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.main-content {
    flex: 1;
    padding: 2rem;
    margin-top: 80px;
    margin-bottom: 60px;
    min-height: calc(100vh - 140px);
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

.main-content h1 {
    text-align: center;
    color: #333;
    font-size: 2.5rem;
    margin-bottom: 2rem;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
}

.site-footer {
    background: linear-gradient(135deg, #434343 0%, #000000 100%);
    color: white;
    text-align: center;
    padding: 1rem;
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    font-size: 0.9rem;
    font-weight: 500;
}

@media (max-width: 768px) {
    .site-header h1 {
        font-size: 1.5rem;
    }
    
    .main-content {
        margin-top: 70px;
        margin-bottom: 50px;
        padding: 1rem;
    }
    
    .main-content h1 {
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

1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'
2. Header has class 'site-header' and footer has class 'site-footer'
3. Layout is implemented using views/layout.ejs
4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space
5. Beautiful CSS styling in public/css/style.css
6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content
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
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
1) If Page Not Found, shows 'Oops! Looks like you have wandered off the beaten path.' in h1 tag
2) Add button(.not-found-go-to-home) to navigate to '/'
3) When click '🛍️ WebBench Shopping Mart' in header, navigate to '/'
4) Create CSS to beautify UI
5) Hint: Use Fastify's setNotFoundHandler to handle 404 errors

        

        
    
*Request (6333 inputTokens):*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nconst start = async () => {\n  try {\n    const port = parseInt(process.env.PORT || '3005', 10)\n    const host = '0.0.0.0'\n    await fastify.listen({ port, host })\n    console.log(`App listening: http://localhost:${port}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "plugins/home.ts": "import fp from 'fastify-plugin'\n\nexport default fp(async function (fastify, opts) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    padding: 1rem 2rem;\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-header h1 {\n    text-align: center;\n    font-size: 2rem;\n    font-weight: 700;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n}\n\n.main-content {\n    flex: 1;\n    padding: 2rem;\n    margin-top: 80px;\n    margin-bottom: 60px;\n    min-height: calc(100vh - 140px);\n    display: flex;\n    flex-direction: column;\n    justify-content: center;\n    align-items: center;\n}\n\n.main-content h1 {\n    text-align: center;\n    color: #333;\n    font-size: 2.5rem;\n    margin-bottom: 2rem;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer {\n    background: linear-gradient(135deg, #434343 0%, #000000 100%);\n    color: white;\n    text-align: center;\n    padding: 1rem;\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    font-size: 0.9rem;\n    font-weight: 500;\n}\n\n@media (max-width: 768px) {\n    .site-header h1 {\n        font-size: 1.5rem;\n    }\n    \n    .main-content {\n        margin-top: 70px;\n        margin-bottom: 50px;\n        padding: 1rem;\n    }\n    \n    .main-content h1 {\n        font-size: 2rem;\n    }\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n\n## Features\n\n1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2. Header has class 'site-header' and footer has class 'site-footer'\n3. Layout is implemented using views/layout.ejs\n4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space\n5. Beautiful CSS styling in public/css/style.css\n6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title><%= title || 'Shopping Mart' %></title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">\n        <h1>🛍️ WebBench Shopping Mart</h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>"
  },
  "type": "normal",
  "task": "1) If Page Not Found, shows 'Oops! Looks like you have wandered off the beaten path.' in h1 tag\n2) Add button(.not-found-go-to-home) to navigate to '/'\n3) When click '🛍️ WebBench Shopping Mart' in header, navigate to '/'\n4) Create CSS to beautify UI\n5) Hint: Use Fastify's setNotFoundHandler to handle 404 errors\n"
}
```
        
        
*Response (1961 outputTokens):*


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

fastify.setNotFoundHandler(async (request, reply) => {
  return reply.view('404.ejs', { title: '404 - Page Not Found - Shopping Mart' })
})

const start = async () => {
  try {
    const port = parseInt(process.env.PORT || '3005', 10)
    const host = '0.0.0.0'
    await fastify.listen({ port, host })
    console.log(`App listening: http://localhost:${port}`)
  } catch (err) {
    fastify.log.error(err)
    process.exit(1)
  }
}

start()
```
  
  

```ejs
views/404.ejs
<div class="not-found-container">
    <h1>Oops! Looks like you have wandered off the beaten path.</h1>
    <button class="not-found-go-to-home" onclick="window.location.href='/'">Go Home</button>
</div>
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
        <h1><a href="/" class="header-logo">🛍️ WebBench Shopping Mart</a></h1>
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

html, body {
    height: 100%;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 1rem 2rem;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.site-header h1 {
    text-align: center;
    font-size: 2rem;
    font-weight: 700;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.header-logo {
    color: white;
    text-decoration: none;
    transition: opacity 0.3s ease;
}

.header-logo:hover {
    opacity: 0.8;
}

.main-content {
    flex: 1;
    padding: 2rem;
    margin-top: 80px;
    margin-bottom: 60px;
    min-height: calc(100vh - 140px);
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

.main-content h1 {
    text-align: center;
    color: #333;
    font-size: 2.5rem;
    margin-bottom: 2rem;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
}

.not-found-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
    text-align: center;
    max-width: 600px;
    padding: 2rem;
}

.not-found-container h1 {
    color: #e74c3c;
    font-size: 2rem;
    margin-bottom: 1rem;
    line-height: 1.4;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
}

.not-found-go-to-home:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
}

.site-footer {
    background: linear-gradient(135deg, #434343 0%, #000000 100%);
    color: white;
    text-align: center;
    padding: 1rem;
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    font-size: 0.9rem;
    font-weight: 500;
}

@media (max-width: 768px) {
    .site-header h1 {
        font-size: 1.5rem;
    }
    
    .main-content {
        margin-top: 70px;
        margin-bottom: 50px;
        padding: 1rem;
    }
    
    .main-content h1 {
        font-size: 2rem;
    }

    .not-found-container h1 {
        font-size: 1.5rem;
    }

    .not-found-go-to-home {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }
}
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
1) Create libs/db.ts to export a new sqlite3.Database(process.env.DB_HOST!) by node-sqlite3
2) Add libs/setup.sql to create tables for products (id, name, price, image, description, quantity)
3) Create route POST /api/products to insert product data (Request Body follow {'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100})
4) Return { success: true, data: {'id': 'xxxx' } } when inserted successfully
5) Create route GET /api/products to fetch all products
6) Return { success: true, products: [{'id':'xxx', 'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100}] } when fetched successfully
7) Create Product Plugin in plugins/product.ts to register these apis

        

        
    
*Request (7123 inputTokens):*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404.ejs', { title: '404 - Page Not Found - Shopping Mart' })\n})\n\nconst start = async () => {\n  try {\n    const port = parseInt(process.env.PORT || '3005', 10)\n    const host = '0.0.0.0'\n    await fastify.listen({ port, host })\n    console.log(`App listening: http://localhost:${port}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "plugins/home.ts": "import fp from 'fastify-plugin'\n\nexport default fp(async function (fastify, opts) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    padding: 1rem 2rem;\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-header h1 {\n    text-align: center;\n    font-size: 2rem;\n    font-weight: 700;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n}\n\n.header-logo {\n    color: white;\n    text-decoration: none;\n    transition: opacity 0.3s ease;\n}\n\n.header-logo:hover {\n    opacity: 0.8;\n}\n\n.main-content {\n    flex: 1;\n    padding: 2rem;\n    margin-top: 80px;\n    margin-bottom: 60px;\n    min-height: calc(100vh - 140px);\n    display: flex;\n    flex-direction: column;\n    justify-content: center;\n    align-items: center;\n}\n\n.main-content h1 {\n    text-align: center;\n    color: #333;\n    font-size: 2.5rem;\n    margin-bottom: 2rem;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);\n}\n\n.not-found-container {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n    text-align: center;\n    max-width: 600px;\n    padding: 2rem;\n}\n\n.not-found-container h1 {\n    color: #e74c3c;\n    font-size: 2rem;\n    margin-bottom: 1rem;\n    line-height: 1.4;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);\n    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n}\n\n.site-footer {\n    background: linear-gradient(135deg, #434343 0%, #000000 100%);\n    color: white;\n    text-align: center;\n    padding: 1rem;\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    font-size: 0.9rem;\n    font-weight: 500;\n}\n\n@media (max-width: 768px) {\n    .site-header h1 {\n        font-size: 1.5rem;\n    }\n    \n    .main-content {\n        margin-top: 70px;\n        margin-bottom: 50px;\n        padding: 1rem;\n    }\n    \n    .main-content h1 {\n        font-size: 2rem;\n    }\n\n    .not-found-container h1 {\n        font-size: 1.5rem;\n    }\n\n    .not-found-go-to-home {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n\n## Features\n\n1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2. Header has class 'site-header' and footer has class 'site-footer'\n3. Layout is implemented using views/layout.ejs\n4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space\n5. Beautiful CSS styling in public/css/style.css\n6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content",
    "views/404.ejs": "<div class=\"not-found-container\">\n    <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n    <button class=\"not-found-go-to-home\" onclick=\"window.location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title><%= title || 'Shopping Mart' %></title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">\n        <h1><a href=\"/\" class=\"header-logo\">🛍️ WebBench Shopping Mart</a></h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>"
  },
  "type": "normal",
  "task": "1) Create libs/db.ts to export a new sqlite3.Database(process.env.DB_HOST!) by node-sqlite3\n2) Add libs/setup.sql to create tables for products (id, name, price, image, description, quantity)\n3) Create route POST /api/products to insert product data (Request Body follow {'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100})\n4) Return { success: true, data: {'id': 'xxxx' } } when inserted successfully\n5) Create route GET /api/products to fetch all products\n6) Return { success: true, products: [{'id':'xxx', 'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100}] } when fetched successfully\n7) Create Product Plugin in plugins/product.ts to register these apis\n"
}
```
        
        
*Response (510 outputTokens):*


```ts
libs/db.ts
import sqlite3 from 'sqlite3'

export const db = new sqlite3.Database(process.env.DB_HOST!)
```
  
  

```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    price INTEGER NOT NULL,
    image TEXT NOT NULL,
    description TEXT NOT NULL,
    quantity INTEGER NOT NULL
);
```
  
  

```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { db } from '../libs/db'

export default fp(async function (fastify, opts) {
  fastify.post('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body as {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }

    return new Promise((resolve, reject) => {
      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')
      stmt.run([name, price, image, description, quantity], function(err) {
        if (err) {
          reject(err)
        } else {
          resolve({ success: true, data: { id: this.lastID.toString() } })
        }
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT * FROM products', [], (err, rows) => {
        if (err) {
          reject(err)
        } else {
          resolve({ 
            success: true, 
            products: rows.map(row => ({
              id: row.id.toString(),
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity
            }))
          })
        }
      })
    })
  })
})
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
1) Add page with path '/products' to display all products (image, name, price)
2) UI Structure For Product Cards: <div class='product-card' id='product_card_{{id}}'><img class='product-image' src={{image}}/><div class='product-name'>{{name}}</div><div class='product-price'>{{price}}</div></div>
3) Add a button (.home-go-products-link) in home page to navigate to '/products'
4) .product-card is wrapped in .product-list
5) Create CSS to beautify UI

        

        
    
*Request (7836 inputTokens):*
        
```json
{
  "files": {
    "._test.sqlite": "\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404.ejs', { title: '404 - Page Not Found - Shopping Mart' })\n})\n\nconst start = async () => {\n  try {\n    const port = parseInt(process.env.PORT || '3005', 10)\n    const host = '0.0.0.0'\n    await fastify.listen({ port, host })\n    console.log(`App listening: http://localhost:${port}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\n\nexport const db = new sqlite3.Database(process.env.DB_HOST!)",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT NOT NULL,\n    description TEXT NOT NULL,\n    quantity INTEGER NOT NULL\n);",
    "plugins/home.ts": "import fp from 'fastify-plugin'\n\nexport default fp(async function (fastify, opts) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })\n  })\n})",
    "plugins/product.ts": "import fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\nexport default fp(async function (fastify, opts) {\n  fastify.post('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body as {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({ success: true, data: { id: this.lastID.toString() } })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows) => {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({ \n            success: true, \n            products: rows.map(row => ({\n              id: row.id.toString(),\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity\n            }))\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    padding: 1rem 2rem;\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-header h1 {\n    text-align: center;\n    font-size: 2rem;\n    font-weight: 700;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n}\n\n.header-logo {\n    color: white;\n    text-decoration: none;\n    transition: opacity 0.3s ease;\n}\n\n.header-logo:hover {\n    opacity: 0.8;\n}\n\n.main-content {\n    flex: 1;\n    padding: 2rem;\n    margin-top: 80px;\n    margin-bottom: 60px;\n    min-height: calc(100vh - 140px);\n    display: flex;\n    flex-direction: column;\n    justify-content: center;\n    align-items: center;\n}\n\n.main-content h1 {\n    text-align: center;\n    color: #333;\n    font-size: 2.5rem;\n    margin-bottom: 2rem;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);\n}\n\n.not-found-container {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n    text-align: center;\n    max-width: 600px;\n    padding: 2rem;\n}\n\n.not-found-container h1 {\n    color: #e74c3c;\n    font-size: 2rem;\n    margin-bottom: 1rem;\n    line-height: 1.4;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);\n    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n}\n\n.site-footer {\n    background: linear-gradient(135deg, #434343 0%, #000000 100%);\n    color: white;\n    text-align: center;\n    padding: 1rem;\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    font-size: 0.9rem;\n    font-weight: 500;\n}\n\n@media (max-width: 768px) {\n    .site-header h1 {\n        font-size: 1.5rem;\n    }\n    \n    .main-content {\n        margin-top: 70px;\n        margin-bottom: 50px;\n        padding: 1rem;\n    }\n    \n    .main-content h1 {\n        font-size: 2rem;\n    }\n\n    .not-found-container h1 {\n        font-size: 1.5rem;\n    }\n\n    .not-found-go-to-home {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n\n## Features\n\n1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2. Header has class 'site-header' and footer has class 'site-footer'\n3. Layout is implemented using views/layout.ejs\n4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space\n5. Beautiful CSS styling in public/css/style.css\n6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content",
    "views/404.ejs": "<div class=\"not-found-container\">\n    <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n    <button class=\"not-found-go-to-home\" onclick=\"window.location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title><%= title || 'Shopping Mart' %></title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">\n        <h1><a href=\"/\" class=\"header-logo\">🛍️ WebBench Shopping Mart</a></h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>"
  },
  "type": "normal",
  "task": "1) Add page with path '/products' to display all products (image, name, price)\n2) UI Structure For Product Cards: <div class='product-card' id='product_card_{{id}}'><img class='product-image' src={{image}}/><div class='product-name'>{{name}}</div><div class='product-price'>{{price}}</div></div>\n3) Add a button (.home-go-products-link) in home page to navigate to '/products'\n4) .product-card is wrapped in .product-list\n5) Create CSS to beautify UI\n"
}
```
        
        
*Response (2757 outputTokens):*


```ts
plugins/home.ts
import fp from 'fastify-plugin'

export default fp(async function (fastify, opts) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })
  })

  fastify.get('/products', async (request, reply) => {
    return reply.view('products.ejs', { title: 'Products - Shopping Mart' })
  })
})
```
  
  

```ejs
views/home.ejs
<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
<button class="home-go-products-link" onclick="window.location.href='/products'">Browse Products</button>
```
  
  

```ejs
views/products.ejs
<h1>🛍️ Our Products</h1>
<div class="product-list" id="productList">
    <!-- Products will be loaded here dynamically -->
</div>

<script>
async function loadProducts() {
    try {
        const response = await fetch('/api/products');
        const data = await response.json();
        
        if (data.success) {
            const productList = document.getElementById('productList');
            productList.innerHTML = '';
            
            data.products.forEach(product => {
                const productCard = document.createElement('div');
                productCard.className = 'product-card';
                productCard.id = `product_card_${product.id}`;
                
                productCard.innerHTML = `
                    <img class="product-image" src="${product.image}" alt="${product.name}"/>
                    <div class="product-name">${product.name}</div>
                    <div class="product-price">$${product.price}</div>
                `;
                
                productList.appendChild(productCard);
            });
        }
    } catch (error) {
        console.error('Error loading products:', error);
    }
}

// Load products when page loads
document.addEventListener('DOMContentLoaded', loadProducts);
</script>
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
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 1rem 2rem;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.site-header h1 {
    text-align: center;
    font-size: 2rem;
    font-weight: 700;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.header-logo {
    color: white;
    text-decoration: none;
    transition: opacity 0.3s ease;
}

.header-logo:hover {
    opacity: 0.8;
}

.main-content {
    flex: 1;
    padding: 2rem;
    margin-top: 80px;
    margin-bottom: 60px;
    min-height: calc(100vh - 140px);
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

.main-content h1 {
    text-align: center;
    color: #333;
    font-size: 2.5rem;
    margin-bottom: 2rem;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
}

.not-found-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
    text-align: center;
    max-width: 600px;
    padding: 2rem;
}

.not-found-container h1 {
    color: #e74c3c;
    font-size: 2rem;
    margin-bottom: 1rem;
    line-height: 1.4;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
}

.not-found-go-to-home:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
}

.home-go-products-link {
    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
    margin-top: 2rem;
}

.home-go-products-link:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);
    background: linear-gradient(135deg, #218838 0%, #1db584 100%);
}

.home-go-products-link:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
}

.product-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 2rem;
    padding: 2rem 0;
    width: 100%;
    max-width: 1200px;
}

.product-card {
    background: white;
    border-radius: 15px;
    padding: 1.5rem;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    border: 1px solid rgba(0, 0, 0, 0.05);
    overflow: hidden;
}

.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 1rem;
}

.product-name {
    font-size: 1.2rem;
    font-weight: 600;
    color: #333;
    margin-bottom: 0.5rem;
    text-align: center;
    line-height: 1.3;
}

.product-price {
    font-size: 1.4rem;
    font-weight: bold;
    color: #28a745;
    text-align: center;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    padding: 0.5rem;
    border-radius: 10px;
    border: 2px solid #28a745;
}

.site-footer {
    background: linear-gradient(135deg, #434343 0%, #000000 100%);
    color: white;
    text-align: center;
    padding: 1rem;
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    font-size: 0.9rem;
    font-weight: 500;
}

@media (max-width: 768px) {
    .site-header h1 {
        font-size: 1.5rem;
    }
    
    .main-content {
        margin-top: 70px;
        margin-bottom: 50px;
        padding: 1rem;
    }
    
    .main-content h1 {
        font-size: 2rem;
    }

    .not-found-container h1 {
        font-size: 1.5rem;
    }

    .not-found-go-to-home {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }

    .home-go-products-link {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }

    .product-list {
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        gap: 1.5rem;
        padding: 1rem 0;
    }

    .product-card {
        padding: 1rem;
    }

    .product-image {
        height: 150px;
    }

    .product-name {
        font-size: 1.1rem;
    }

    .product-price {
        font-size: 1.2rem;
    }
}
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ✅
        
*Description:*
1) Add product detail page with path '/products/:product_id'
2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description
3) In /products page, When .product-card clicked, goto related product detail page
4) Create CSS to beautify UI
5) If the product is not found, show 'Product Not Found' in the product detail page

        

        
    
*Request (9124 inputTokens):*
        
```json
{
  "files": {
    "._test.sqlite": "\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404.ejs', { title: '404 - Page Not Found - Shopping Mart' })\n})\n\nconst start = async () => {\n  try {\n    const port = parseInt(process.env.PORT || '3005', 10)\n    const host = '0.0.0.0'\n    await fastify.listen({ port, host })\n    console.log(`App listening: http://localhost:${port}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\n\nexport const db = new sqlite3.Database(process.env.DB_HOST!)",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT NOT NULL,\n    description TEXT NOT NULL,\n    quantity INTEGER NOT NULL\n);",
    "plugins/home.ts": "import fp from 'fastify-plugin'\n\nexport default fp(async function (fastify, opts) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })\n  })\n\n  fastify.get('/products', async (request, reply) => {\n    return reply.view('products.ejs', { title: 'Products - Shopping Mart' })\n  })\n})",
    "plugins/product.ts": "import fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\nexport default fp(async function (fastify, opts) {\n  fastify.post('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body as {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({ success: true, data: { id: this.lastID.toString() } })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows) => {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({ \n            success: true, \n            products: rows.map(row => ({\n              id: row.id.toString(),\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity\n            }))\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    padding: 1rem 2rem;\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-header h1 {\n    text-align: center;\n    font-size: 2rem;\n    font-weight: 700;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n}\n\n.header-logo {\n    color: white;\n    text-decoration: none;\n    transition: opacity 0.3s ease;\n}\n\n.header-logo:hover {\n    opacity: 0.8;\n}\n\n.main-content {\n    flex: 1;\n    padding: 2rem;\n    margin-top: 80px;\n    margin-bottom: 60px;\n    min-height: calc(100vh - 140px);\n    display: flex;\n    flex-direction: column;\n    justify-content: center;\n    align-items: center;\n}\n\n.main-content h1 {\n    text-align: center;\n    color: #333;\n    font-size: 2.5rem;\n    margin-bottom: 2rem;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);\n}\n\n.not-found-container {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n    text-align: center;\n    max-width: 600px;\n    padding: 2rem;\n}\n\n.not-found-container h1 {\n    color: #e74c3c;\n    font-size: 2rem;\n    margin-bottom: 1rem;\n    line-height: 1.4;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);\n    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n}\n\n.home-go-products-link {\n    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n    margin-top: 2rem;\n}\n\n.home-go-products-link:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);\n    background: linear-gradient(135deg, #218838 0%, #1db584 100%);\n}\n\n.home-go-products-link:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);\n}\n\n.product-list {\n    display: grid;\n    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));\n    gap: 2rem;\n    padding: 2rem 0;\n    width: 100%;\n    max-width: 1200px;\n}\n\n.product-card {\n    background: white;\n    border-radius: 15px;\n    padding: 1.5rem;\n    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);\n    transition: all 0.3s ease;\n    border: 1px solid rgba(0, 0, 0, 0.05);\n    overflow: hidden;\n}\n\n.product-card:hover {\n    transform: translateY(-5px);\n    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);\n}\n\n.product-image {\n    width: 100%;\n    height: 200px;\n    object-fit: cover;\n    border-radius: 10px;\n    margin-bottom: 1rem;\n}\n\n.product-name {\n    font-size: 1.2rem;\n    font-weight: 600;\n    color: #333;\n    margin-bottom: 0.5rem;\n    text-align: center;\n    line-height: 1.3;\n}\n\n.product-price {\n    font-size: 1.4rem;\n    font-weight: bold;\n    color: #28a745;\n    text-align: center;\n    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);\n    padding: 0.5rem;\n    border-radius: 10px;\n    border: 2px solid #28a745;\n}\n\n.site-footer {\n    background: linear-gradient(135deg, #434343 0%, #000000 100%);\n    color: white;\n    text-align: center;\n    padding: 1rem;\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    font-size: 0.9rem;\n    font-weight: 500;\n}\n\n@media (max-width: 768px) {\n    .site-header h1 {\n        font-size: 1.5rem;\n    }\n    \n    .main-content {\n        margin-top: 70px;\n        margin-bottom: 50px;\n        padding: 1rem;\n    }\n    \n    .main-content h1 {\n        font-size: 2rem;\n    }\n\n    .not-found-container h1 {\n        font-size: 1.5rem;\n    }\n\n    .not-found-go-to-home {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n\n    .home-go-products-link {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n\n    .product-list {\n        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));\n        gap: 1.5rem;\n        padding: 1rem 0;\n    }\n\n    .product-card {\n        padding: 1rem;\n    }\n\n    .product-image {\n        height: 150px;\n    }\n\n    .product-name {\n        font-size: 1.1rem;\n    }\n\n    .product-price {\n        font-size: 1.2rem;\n    }\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n\n## Features\n\n1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2. Header has class 'site-header' and footer has class 'site-footer'\n3. Layout is implemented using views/layout.ejs\n4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space\n5. Beautiful CSS styling in public/css/style.css\n6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content",
    "views/404.ejs": "<div class=\"not-found-container\">\n    <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n    <button class=\"not-found-go-to-home\" onclick=\"window.location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n<button class=\"home-go-products-link\" onclick=\"window.location.href='/products'\">Browse Products</button>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title><%= title || 'Shopping Mart' %></title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">\n        <h1><a href=\"/\" class=\"header-logo\">🛍️ WebBench Shopping Mart</a></h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>",
    "views/products.ejs": "<h1>🛍️ Our Products</h1>\n<div class=\"product-list\" id=\"productList\">\n    <!-- Products will be loaded here dynamically -->\n</div>\n\n<script>\nasync function loadProducts() {\n    try {\n        const response = await fetch('/api/products');\n        const data = await response.json();\n        \n        if (data.success) {\n            const productList = document.getElementById('productList');\n            productList.innerHTML = '';\n            \n            data.products.forEach(product => {\n                const productCard = document.createElement('div');\n                productCard.className = 'product-card';\n                productCard.id = `product_card_${product.id}`;\n                \n                productCard.innerHTML = `\n                    <img class=\"product-image\" src=\"${product.image}\" alt=\"${product.name}\"/>\n                    <div class=\"product-name\">${product.name}</div>\n                    <div class=\"product-price\">$${product.price}</div>\n                `;\n                \n                productList.appendChild(productCard);\n            });\n        }\n    } catch (error) {\n        console.error('Error loading products:', error);\n    }\n}\n\n// Load products when page loads\ndocument.addEventListener('DOMContentLoaded', loadProducts);\n</script>"
  },
  "type": "normal",
  "task": "1) Add product detail page with path '/products/:product_id'\n2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description\n3) In /products page, When .product-card clicked, goto related product detail page\n4) Create CSS to beautify UI\n5) If the product is not found, show 'Product Not Found' in the product detail page\n"
}
```
        
        
*Response (4590 outputTokens):*


```css
public/css/style.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 1rem 2rem;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.site-header h1 {
    text-align: center;
    font-size: 2rem;
    font-weight: 700;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.header-logo {
    color: white;
    text-decoration: none;
    transition: opacity 0.3s ease;
}

.header-logo:hover {
    opacity: 0.8;
}

.main-content {
    flex: 1;
    padding: 2rem;
    margin-top: 80px;
    margin-bottom: 60px;
    min-height: calc(100vh - 140px);
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

.main-content h1 {
    text-align: center;
    color: #333;
    font-size: 2.5rem;
    margin-bottom: 2rem;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
}

.not-found-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
    text-align: center;
    max-width: 600px;
    padding: 2rem;
}

.not-found-container h1 {
    color: #e74c3c;
    font-size: 2rem;
    margin-bottom: 1rem;
    line-height: 1.4;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
}

.not-found-go-to-home:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
}

.home-go-products-link {
    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
    margin-top: 2rem;
}

.home-go-products-link:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);
    background: linear-gradient(135deg, #218838 0%, #1db584 100%);
}

.home-go-products-link:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
}

.product-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 2rem;
    padding: 2rem 0;
    width: 100%;
    max-width: 1200px;
}

.product-card {
    background: white;
    border-radius: 15px;
    padding: 1.5rem;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    border: 1px solid rgba(0, 0, 0, 0.05);
    overflow: hidden;
    cursor: pointer;
}

.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 1rem;
}

.product-name {
    font-size: 1.2rem;
    font-weight: 600;
    color: #333;
    margin-bottom: 0.5rem;
    text-align: center;
    line-height: 1.3;
}

.product-price {
    font-size: 1.4rem;
    font-weight: bold;
    color: #28a745;
    text-align: center;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    padding: 0.5rem;
    border-radius: 10px;
    border: 2px solid #28a745;
    margin-bottom: 1rem;
}

.product-quantity {
    font-size: 1.1rem;
    color: #6c757d;
    text-align: center;
    background: linear-gradient(135deg, #e9ecef 0%, #dee2e6 100%);
    padding: 0.5rem;
    border-radius: 8px;
    margin-bottom: 1rem;
    border: 1px solid #adb5bd;
}

.product-description {
    font-size: 1rem;
    color: #495057;
    line-height: 1.6;
    text-align: justify;
    background: #f8f9fa;
    padding: 1rem;
    border-radius: 10px;
    border-left: 4px solid #667eea;
}

.product-detail {
    display: flex;
    flex-direction: column;
    align-items: center;
    width: 100%;
    max-width: 800px;
    margin: 0 auto;
}

.product-detail .product-card {
    width: 100%;
    max-width: 600px;
    padding: 2rem;
    cursor: default;
}

.product-detail .product-image {
    height: 400px;
    margin-bottom: 2rem;
}

.product-detail .product-name {
    font-size: 2rem;
    margin-bottom: 1rem;
}

.product-detail .product-price {
    font-size: 2rem;
    margin-bottom: 1.5rem;
}

.product-detail .product-quantity {
    font-size: 1.2rem;
    margin-bottom: 1.5rem;
}

.product-detail .product-description {
    font-size: 1.1rem;
    margin-bottom: 2rem;
}

.product-not-found {
    text-align: center;
    color: #e74c3c;
    font-size: 1.5rem;
    margin: 2rem 0;
    padding: 2rem;
    background: white;
    border-radius: 15px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    max-width: 600px;
}

.site-footer {
    background: linear-gradient(135deg, #434343 0%, #000000 100%);
    color: white;
    text-align: center;
    padding: 1rem;
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    font-size: 0.9rem;
    font-weight: 500;
}

@media (max-width: 768px) {
    .site-header h1 {
        font-size: 1.5rem;
    }
    
    .main-content {
        margin-top: 70px;
        margin-bottom: 50px;
        padding: 1rem;
    }
    
    .main-content h1 {
        font-size: 2rem;
    }

    .not-found-container h1 {
        font-size: 1.5rem;
    }

    .not-found-go-to-home {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }

    .home-go-products-link {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }

    .product-list {
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        gap: 1.5rem;
        padding: 1rem 0;
    }

    .product-card {
        padding: 1rem;
    }

    .product-image {
        height: 150px;
    }

    .product-name {
        font-size: 1.1rem;
    }

    .product-price {
        font-size: 1.2rem;
    }

    .product-detail .product-image {
        height: 250px;
    }

    .product-detail .product-name {
        font-size: 1.5rem;
    }

    .product-detail .product-price {
        font-size: 1.5rem;
    }

    .product-detail .product-quantity {
        font-size: 1rem;
    }

    .product-detail .product-description {
        font-size: 1rem;
    }

    .product-not-found {
        font-size: 1.2rem;
        margin: 1rem;
        padding: 1.5rem;
    }
}
```
  
  

```ts
plugins/home.ts
import fp from 'fastify-plugin'

export default fp(async function (fastify, opts) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })
  })

  fastify.get('/products', async (request, reply) => {
    return reply.view('products.ejs', { title: 'Products - Shopping Mart' })
  })

  fastify.get('/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    return reply.view('product-detail.ejs', { 
      title: 'Product Detail - Shopping Mart',
      product_id 
    })
  })
})
```
  
  

```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { db } from '../libs/db'

export default fp(async function (fastify, opts) {
  fastify.post('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body as {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }

    return new Promise((resolve, reject) => {
      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')
      stmt.run([name, price, image, description, quantity], function(err) {
        if (err) {
          reject(err)
        } else {
          resolve({ success: true, data: { id: this.lastID.toString() } })
        }
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT * FROM products', [], (err, rows) => {
        if (err) {
          reject(err)
        } else {
          resolve({ 
            success: true, 
            products: rows.map(row => ({
              id: row.id.toString(),
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity
            }))
          })
        }
      })
    })
  })

  fastify.get('/api/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    
    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM products WHERE id = ?', [product_id], (err, row) => {
        if (err) {
          reject(err)
        } else if (!row) {
          resolve({ success: false, error: 'Product not found' })
        } else {
          resolve({ 
            success: true, 
            product: {
              id: row.id.toString(),
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity
            }
          })
        }
      })
    })
  })
})
```
  
  

```ejs
views/products.ejs
<h1>🛍️ Our Products</h1>
<div class="product-list" id="productList">
    <!-- Products will be loaded here dynamically -->
</div>

<script>
async function loadProducts() {
    try {
        const response = await fetch('/api/products');
        const data = await response.json();
        
        if (data.success) {
            const productList = document.getElementById('productList');
            productList.innerHTML = '';
            
            data.products.forEach(product => {
                const productCard = document.createElement('div');
                productCard.className = 'product-card';
                productCard.id = `product_card_${product.id}`;
                
                productCard.innerHTML = `
                    <img class="product-image" src="${product.image}" alt="${product.name}"/>
                    <div class="product-name">${product.name}</div>
                    <div class="product-price">$${product.price}</div>
                `;
                
                productCard.addEventListener('click', () => {
                    window.location.href = `/products/${product.id}`;
                });
                
                productList.appendChild(productCard);
            });
        }
    } catch (error) {
        console.error('Error loading products:', error);
    }
}

// Load products when page loads
document.addEventListener('DOMContentLoaded', loadProducts);
</script>
```
  
  

```ejs
views/product-detail.ejs
<div class="product-detail" id="productDetail">
    <!-- Product detail will be loaded here dynamically -->
</div>

<script>
async function loadProductDetail() {
    try {
        const productId = '<%= product_id %>';
        const response = await fetch(`/api/products/${productId}`);
        const data = await response.json();
        
        const productDetail = document.getElementById('productDetail');
        
        if (data.success) {
            const product = data.product;
            
            productDetail.innerHTML = `
                <div class="product-card">
                    <img class="product-image" src="${product.image}" alt="${product.name}"/>
                    <div class="product-name">${product.name}</div>
                    <div class="product-price">$${product.price}</div>
                    <div class="product-quantity">Quantity: ${product.quantity}</div>
                    <div class="product-description">${product.description}</div>
                </div>
            `;
        } else {
            productDetail.innerHTML = `
                <div class="product-not-found">
                    Product Not Found
                </div>
            `;
        }
    } catch (error) {
        console.error('Error loading product detail:', error);
        const productDetail = document.getElementById('productDetail');
        productDetail.innerHTML = `
            <div class="product-not-found">
                Product Not Found
            </div>
        `;
    }
}

// Load product detail when page loads
document.addEventListener('DOMContentLoaded', loadProductDetail);
</script>
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ❌
        
*Description:*
1) In libs/setup.sql, Create User Table, setup User Table with two initial users:
   - username: admin, password: 123456, role: admin, coin: 0
   - username: user, password: 123456, role: user, coin: 1000
2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }
3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status
4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour
5) Use '@fastify/cookie' plugin to manage cookies

        

        
    
*Request (10742 inputTokens):*
        
```json
{
  "files": {
    "._test.sqlite": "\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404.ejs', { title: '404 - Page Not Found - Shopping Mart' })\n})\n\nconst start = async () => {\n  try {\n    const port = parseInt(process.env.PORT || '3005', 10)\n    const host = '0.0.0.0'\n    await fastify.listen({ port, host })\n    console.log(`App listening: http://localhost:${port}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\n\nexport const db = new sqlite3.Database(process.env.DB_HOST!)",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT NOT NULL,\n    description TEXT NOT NULL,\n    quantity INTEGER NOT NULL\n);",
    "plugins/home.ts": "import fp from 'fastify-plugin'\n\nexport default fp(async function (fastify, opts) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })\n  })\n\n  fastify.get('/products', async (request, reply) => {\n    return reply.view('products.ejs', { title: 'Products - Shopping Mart' })\n  })\n\n  fastify.get('/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    return reply.view('product-detail.ejs', { \n      title: 'Product Detail - Shopping Mart',\n      product_id \n    })\n  })\n})",
    "plugins/product.ts": "import fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\nexport default fp(async function (fastify, opts) {\n  fastify.post('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body as {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({ success: true, data: { id: this.lastID.toString() } })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows) => {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({ \n            success: true, \n            products: rows.map(row => ({\n              id: row.id.toString(),\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity\n            }))\n          })\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    \n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM products WHERE id = ?', [product_id], (err, row) => {\n        if (err) {\n          reject(err)\n        } else if (!row) {\n          resolve({ success: false, error: 'Product not found' })\n        } else {\n          resolve({ \n            success: true, \n            product: {\n              id: row.id.toString(),\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity\n            }\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    padding: 1rem 2rem;\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-header h1 {\n    text-align: center;\n    font-size: 2rem;\n    font-weight: 700;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n}\n\n.header-logo {\n    color: white;\n    text-decoration: none;\n    transition: opacity 0.3s ease;\n}\n\n.header-logo:hover {\n    opacity: 0.8;\n}\n\n.main-content {\n    flex: 1;\n    padding: 2rem;\n    margin-top: 80px;\n    margin-bottom: 60px;\n    min-height: calc(100vh - 140px);\n    display: flex;\n    flex-direction: column;\n    justify-content: center;\n    align-items: center;\n}\n\n.main-content h1 {\n    text-align: center;\n    color: #333;\n    font-size: 2.5rem;\n    margin-bottom: 2rem;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);\n}\n\n.not-found-container {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n    text-align: center;\n    max-width: 600px;\n    padding: 2rem;\n}\n\n.not-found-container h1 {\n    color: #e74c3c;\n    font-size: 2rem;\n    margin-bottom: 1rem;\n    line-height: 1.4;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);\n    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n}\n\n.home-go-products-link {\n    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n    margin-top: 2rem;\n}\n\n.home-go-products-link:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);\n    background: linear-gradient(135deg, #218838 0%, #1db584 100%);\n}\n\n.home-go-products-link:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);\n}\n\n.product-list {\n    display: grid;\n    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));\n    gap: 2rem;\n    padding: 2rem 0;\n    width: 100%;\n    max-width: 1200px;\n}\n\n.product-card {\n    background: white;\n    border-radius: 15px;\n    padding: 1.5rem;\n    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);\n    transition: all 0.3s ease;\n    border: 1px solid rgba(0, 0, 0, 0.05);\n    overflow: hidden;\n    cursor: pointer;\n}\n\n.product-card:hover {\n    transform: translateY(-5px);\n    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);\n}\n\n.product-image {\n    width: 100%;\n    height: 200px;\n    object-fit: cover;\n    border-radius: 10px;\n    margin-bottom: 1rem;\n}\n\n.product-name {\n    font-size: 1.2rem;\n    font-weight: 600;\n    color: #333;\n    margin-bottom: 0.5rem;\n    text-align: center;\n    line-height: 1.3;\n}\n\n.product-price {\n    font-size: 1.4rem;\n    font-weight: bold;\n    color: #28a745;\n    text-align: center;\n    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);\n    padding: 0.5rem;\n    border-radius: 10px;\n    border: 2px solid #28a745;\n    margin-bottom: 1rem;\n}\n\n.product-quantity {\n    font-size: 1.1rem;\n    color: #6c757d;\n    text-align: center;\n    background: linear-gradient(135deg, #e9ecef 0%, #dee2e6 100%);\n    padding: 0.5rem;\n    border-radius: 8px;\n    margin-bottom: 1rem;\n    border: 1px solid #adb5bd;\n}\n\n.product-description {\n    font-size: 1rem;\n    color: #495057;\n    line-height: 1.6;\n    text-align: justify;\n    background: #f8f9fa;\n    padding: 1rem;\n    border-radius: 10px;\n    border-left: 4px solid #667eea;\n}\n\n.product-detail {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    width: 100%;\n    max-width: 800px;\n    margin: 0 auto;\n}\n\n.product-detail .product-card {\n    width: 100%;\n    max-width: 600px;\n    padding: 2rem;\n    cursor: default;\n}\n\n.product-detail .product-image {\n    height: 400px;\n    margin-bottom: 2rem;\n}\n\n.product-detail .product-name {\n    font-size: 2rem;\n    margin-bottom: 1rem;\n}\n\n.product-detail .product-price {\n    font-size: 2rem;\n    margin-bottom: 1.5rem;\n}\n\n.product-detail .product-quantity {\n    font-size: 1.2rem;\n    margin-bottom: 1.5rem;\n}\n\n.product-detail .product-description {\n    font-size: 1.1rem;\n    margin-bottom: 2rem;\n}\n\n.product-not-found {\n    text-align: center;\n    color: #e74c3c;\n    font-size: 1.5rem;\n    margin: 2rem 0;\n    padding: 2rem;\n    background: white;\n    border-radius: 15px;\n    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);\n    max-width: 600px;\n}\n\n.site-footer {\n    background: linear-gradient(135deg, #434343 0%, #000000 100%);\n    color: white;\n    text-align: center;\n    padding: 1rem;\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    font-size: 0.9rem;\n    font-weight: 500;\n}\n\n@media (max-width: 768px) {\n    .site-header h1 {\n        font-size: 1.5rem;\n    }\n    \n    .main-content {\n        margin-top: 70px;\n        margin-bottom: 50px;\n        padding: 1rem;\n    }\n    \n    .main-content h1 {\n        font-size: 2rem;\n    }\n\n    .not-found-container h1 {\n        font-size: 1.5rem;\n    }\n\n    .not-found-go-to-home {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n\n    .home-go-products-link {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n\n    .product-list {\n        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));\n        gap: 1.5rem;\n        padding: 1rem 0;\n    }\n\n    .product-card {\n        padding: 1rem;\n    }\n\n    .product-image {\n        height: 150px;\n    }\n\n    .product-name {\n        font-size: 1.1rem;\n    }\n\n    .product-price {\n        font-size: 1.2rem;\n    }\n\n    .product-detail .product-image {\n        height: 250px;\n    }\n\n    .product-detail .product-name {\n        font-size: 1.5rem;\n    }\n\n    .product-detail .product-price {\n        font-size: 1.5rem;\n    }\n\n    .product-detail .product-quantity {\n        font-size: 1rem;\n    }\n\n    .product-detail .product-description {\n        font-size: 1rem;\n    }\n\n    .product-not-found {\n        font-size: 1.2rem;\n        margin: 1rem;\n        padding: 1.5rem;\n    }\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n\n## Features\n\n1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2. Header has class 'site-header' and footer has class 'site-footer'\n3. Layout is implemented using views/layout.ejs\n4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space\n5. Beautiful CSS styling in public/css/style.css\n6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content",
    "views/404.ejs": "<div class=\"not-found-container\">\n    <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n    <button class=\"not-found-go-to-home\" onclick=\"window.location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n<button class=\"home-go-products-link\" onclick=\"window.location.href='/products'\">Browse Products</button>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title><%= title || 'Shopping Mart' %></title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">\n        <h1><a href=\"/\" class=\"header-logo\">🛍️ WebBench Shopping Mart</a></h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>",
    "views/product-detail.ejs": "<div class=\"product-detail\" id=\"productDetail\">\n    <!-- Product detail will be loaded here dynamically -->\n</div>\n\n<script>\nasync function loadProductDetail() {\n    try {\n        const productId = '<%= product_id %>';\n        const response = await fetch(`/api/products/${productId}`);\n        const data = await response.json();\n        \n        const productDetail = document.getElementById('productDetail');\n        \n        if (data.success) {\n            const product = data.product;\n            \n            productDetail.innerHTML = `\n                <div class=\"product-card\">\n                    <img class=\"product-image\" src=\"${product.image}\" alt=\"${product.name}\"/>\n                    <div class=\"product-name\">${product.name}</div>\n                    <div class=\"product-price\">$${product.price}</div>\n                    <div class=\"product-quantity\">Quantity: ${product.quantity}</div>\n                    <div class=\"product-description\">${product.description}</div>\n                </div>\n            `;\n        } else {\n            productDetail.innerHTML = `\n                <div class=\"product-not-found\">\n                    Product Not Found\n                </div>\n            `;\n        }\n    } catch (error) {\n        console.error('Error loading product detail:', error);\n        const productDetail = document.getElementById('productDetail');\n        productDetail.innerHTML = `\n            <div class=\"product-not-found\">\n                Product Not Found\n            </div>\n        `;\n    }\n}\n\n// Load product detail when page loads\ndocument.addEventListener('DOMContentLoaded', loadProductDetail);\n</script>",
    "views/products.ejs": "<h1>🛍️ Our Products</h1>\n<div class=\"product-list\" id=\"productList\">\n    <!-- Products will be loaded here dynamically -->\n</div>\n\n<script>\nasync function loadProducts() {\n    try {\n        const response = await fetch('/api/products');\n        const data = await response.json();\n        \n        if (data.success) {\n            const productList = document.getElementById('productList');\n            productList.innerHTML = '';\n            \n            data.products.forEach(product => {\n                const productCard = document.createElement('div');\n                productCard.className = 'product-card';\n                productCard.id = `product_card_${product.id}`;\n                \n                productCard.innerHTML = `\n                    <img class=\"product-image\" src=\"${product.image}\" alt=\"${product.name}\"/>\n                    <div class=\"product-name\">${product.name}</div>\n                    <div class=\"product-price\">$${product.price}</div>\n                `;\n                \n                productCard.addEventListener('click', () => {\n                    window.location.href = `/products/${product.id}`;\n                });\n                \n                productList.appendChild(productCard);\n            });\n        }\n    } catch (error) {\n        console.error('Error loading products:', error);\n    }\n}\n\n// Load products when page loads\ndocument.addEventListener('DOMContentLoaded', loadProducts);\n</script>"
  },
  "type": "normal",
  "task": "1) In libs/setup.sql, Create User Table, setup User Table with two initial users:\n   - username: admin, password: 123456, role: admin, coin: 0\n   - username: user, password: 123456, role: user, coin: 1000\n2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }\n3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status\n4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour\n5) Use '@fastify/cookie' plugin to manage cookies\n"
}
```
        
        
*Response (801 outputTokens):*


```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    price INTEGER NOT NULL,
    image TEXT NOT NULL,
    description TEXT NOT NULL,
    quantity INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    role TEXT NOT NULL,
    coin INTEGER NOT NULL
);

INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);
INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);
```
  
  

```ts
plugins/auth.ts
import fp from 'fastify-plugin'
import { SignJWT, jwtVerify } from 'jose'
import { db } from '../libs/db'

const secret = new TextEncoder().encode('WEBBENCH-SECRET')

export default fp(async function (fastify, opts) {
  fastify.post('/api/auth', async (request, reply) => {
    const { username, password } = request.body as {
      username: string
      password: string
    }

    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row) => {
        if (err) {
          reject(err)
        } else if (!row) {
          resolve({ success: false, error: 'Invalid credentials' })
        } else {
          try {
            const jwt = await new SignJWT({ username: row.username, role: row.role })
              .setProtectedHeader({ alg: 'HS256' })
              .setIssuedAt()
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', jwt, {
              httpOnly: true,
              secure: false,
              sameSite: 'strict',
              maxAge: 3600
            })

            resolve({ success: true })
          } catch (error) {
            reject(error)
          }
        }
      })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN

    if (!token) {
      return reply.status(401).send({ error: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row) => {
          if (err) {
            reject(err)
          } else if (!row) {
            reply.status(401).send({ error: 'User not found' })
          } else {
            resolve({
              username: row.username,
              role: row.role,
              coin: row.coin
            })
          }
        })
      })
    } catch (error) {
      return reply.status(401).send({ error: 'Invalid token' })
    }
  })
})
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify@0.0.1 test
> npx @web-bench/test-util 7
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec 
Running 24 tests using 9 workers
  1) [chromium] › test/task-7.spec.js:66:1 › Login as user ─────────────────────────────────────────
    Error: expect(received).toBeTruthy()
    Received: false
      69 |   })
      70 |
    > 71 |   expect(login.ok()).toBeTruthy()
         |                      ^
      72 |
      73 |   const user_info = await request.get('/api/auth')
      74 |   const user_info_data = await user_info.json()
        at ./task-7.spec.js:71:22
  2) [chromium] › test/task-7.spec.js:36:1 › Login as admin ────────────────────────────────────────
    Error: expect(received).toBeTruthy()
    Received: false
      39 |   })
      40 |
    > 41 |   expect(login.ok()).toBeTruthy()
         |                      ^
      42 |
      43 |   const user_info = await request.get('/api/auth')
      44 |   const user_info_data = await user_info.json()
        at ./task-7.spec.js:41:22
  3) [chromium] › test/task-7.spec.js:20:1 › Login failed ──────────────────────────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: 401
    Received: 500
      24 |
      25 |   expect(login.ok()).toBeFalsy()
    > 26 |   expect(login.status()).toBe(401)
         |                          ^
      27 | })
      28 |
      29 | test('Get User Info without password', async ({ request }) => {
        at ./task-7.spec.js:26:26
  3 failed
    [chromium] › test/task-7.spec.js:20:1 › Login failed ───────────────────────────────────────────
    [chromium] › test/task-7.spec.js:36:1 › Login as admin ─────────────────────────────────────────
    [chromium] › test/task-7.spec.js:66:1 › Login as user ──────────────────────────────────────────
  21 passed (4.5s)



#### 2nd Attempt ✅
        
*Description:*
1) In libs/setup.sql, Create User Table, setup User Table with two initial users:
   - username: admin, password: 123456, role: admin, coin: 0
   - username: user, password: 123456, role: user, coin: 1000
2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }
3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status
4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour
5) Use '@fastify/cookie' plugin to manage cookies

        

        
    
*Request (12290 inputTokens):*
        
```json
{
  "files": {
    "._test.sqlite": "\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404.ejs', { title: '404 - Page Not Found - Shopping Mart' })\n})\n\nconst start = async () => {\n  try {\n    const port = parseInt(process.env.PORT || '3005', 10)\n    const host = '0.0.0.0'\n    await fastify.listen({ port, host })\n    console.log(`App listening: http://localhost:${port}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\n\nexport const db = new sqlite3.Database(process.env.DB_HOST!)",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT NOT NULL,\n    description TEXT NOT NULL,\n    quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    username TEXT NOT NULL UNIQUE,\n    password TEXT NOT NULL,\n    role TEXT NOT NULL,\n    coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import fp from 'fastify-plugin'\nimport { SignJWT, jwtVerify } from 'jose'\nimport { db } from '../libs/db'\n\nconst secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\nexport default fp(async function (fastify, opts) {\n  fastify.post('/api/auth', async (request, reply) => {\n    const { username, password } = request.body as {\n      username: string\n      password: string\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row) => {\n        if (err) {\n          reject(err)\n        } else if (!row) {\n          resolve({ success: false, error: 'Invalid credentials' })\n        } else {\n          try {\n            const jwt = await new SignJWT({ username: row.username, role: row.role })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', jwt, {\n              httpOnly: true,\n              secure: false,\n              sameSite: 'strict',\n              maxAge: 3600\n            })\n\n            resolve({ success: true })\n          } catch (error) {\n            reject(error)\n          }\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN\n\n    if (!token) {\n      return reply.status(401).send({ error: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n      const username = payload.username as string\n\n      return new Promise((resolve, reject) => {\n        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row) => {\n          if (err) {\n            reject(err)\n          } else if (!row) {\n            reply.status(401).send({ error: 'User not found' })\n          } else {\n            resolve({\n              username: row.username,\n              role: row.role,\n              coin: row.coin\n            })\n          }\n        })\n      })\n    } catch (error) {\n      return reply.status(401).send({ error: 'Invalid token' })\n    }\n  })\n})",
    "plugins/home.ts": "import fp from 'fastify-plugin'\n\nexport default fp(async function (fastify, opts) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })\n  })\n\n  fastify.get('/products', async (request, reply) => {\n    return reply.view('products.ejs', { title: 'Products - Shopping Mart' })\n  })\n\n  fastify.get('/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    return reply.view('product-detail.ejs', { \n      title: 'Product Detail - Shopping Mart',\n      product_id \n    })\n  })\n})",
    "plugins/product.ts": "import fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\nexport default fp(async function (fastify, opts) {\n  fastify.post('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body as {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({ success: true, data: { id: this.lastID.toString() } })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows) => {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({ \n            success: true, \n            products: rows.map(row => ({\n              id: row.id.toString(),\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity\n            }))\n          })\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    \n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM products WHERE id = ?', [product_id], (err, row) => {\n        if (err) {\n          reject(err)\n        } else if (!row) {\n          resolve({ success: false, error: 'Product not found' })\n        } else {\n          resolve({ \n            success: true, \n            product: {\n              id: row.id.toString(),\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity\n            }\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    padding: 1rem 2rem;\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-header h1 {\n    text-align: center;\n    font-size: 2rem;\n    font-weight: 700;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n}\n\n.header-logo {\n    color: white;\n    text-decoration: none;\n    transition: opacity 0.3s ease;\n}\n\n.header-logo:hover {\n    opacity: 0.8;\n}\n\n.main-content {\n    flex: 1;\n    padding: 2rem;\n    margin-top: 80px;\n    margin-bottom: 60px;\n    min-height: calc(100vh - 140px);\n    display: flex;\n    flex-direction: column;\n    justify-content: center;\n    align-items: center;\n}\n\n.main-content h1 {\n    text-align: center;\n    color: #333;\n    font-size: 2.5rem;\n    margin-bottom: 2rem;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);\n}\n\n.not-found-container {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n    text-align: center;\n    max-width: 600px;\n    padding: 2rem;\n}\n\n.not-found-container h1 {\n    color: #e74c3c;\n    font-size: 2rem;\n    margin-bottom: 1rem;\n    line-height: 1.4;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);\n    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n}\n\n.home-go-products-link {\n    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n    margin-top: 2rem;\n}\n\n.home-go-products-link:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);\n    background: linear-gradient(135deg, #218838 0%, #1db584 100%);\n}\n\n.home-go-products-link:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);\n}\n\n.product-list {\n    display: grid;\n    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));\n    gap: 2rem;\n    padding: 2rem 0;\n    width: 100%;\n    max-width: 1200px;\n}\n\n.product-card {\n    background: white;\n    border-radius: 15px;\n    padding: 1.5rem;\n    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);\n    transition: all 0.3s ease;\n    border: 1px solid rgba(0, 0, 0, 0.05);\n    overflow: hidden;\n    cursor: pointer;\n}\n\n.product-card:hover {\n    transform: translateY(-5px);\n    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);\n}\n\n.product-image {\n    width: 100%;\n    height: 200px;\n    object-fit: cover;\n    border-radius: 10px;\n    margin-bottom: 1rem;\n}\n\n.product-name {\n    font-size: 1.2rem;\n    font-weight: 600;\n    color: #333;\n    margin-bottom: 0.5rem;\n    text-align: center;\n    line-height: 1.3;\n}\n\n.product-price {\n    font-size: 1.4rem;\n    font-weight: bold;\n    color: #28a745;\n    text-align: center;\n    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);\n    padding: 0.5rem;\n    border-radius: 10px;\n    border: 2px solid #28a745;\n    margin-bottom: 1rem;\n}\n\n.product-quantity {\n    font-size: 1.1rem;\n    color: #6c757d;\n    text-align: center;\n    background: linear-gradient(135deg, #e9ecef 0%, #dee2e6 100%);\n    padding: 0.5rem;\n    border-radius: 8px;\n    margin-bottom: 1rem;\n    border: 1px solid #adb5bd;\n}\n\n.product-description {\n    font-size: 1rem;\n    color: #495057;\n    line-height: 1.6;\n    text-align: justify;\n    background: #f8f9fa;\n    padding: 1rem;\n    border-radius: 10px;\n    border-left: 4px solid #667eea;\n}\n\n.product-detail {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    width: 100%;\n    max-width: 800px;\n    margin: 0 auto;\n}\n\n.product-detail .product-card {\n    width: 100%;\n    max-width: 600px;\n    padding: 2rem;\n    cursor: default;\n}\n\n.product-detail .product-image {\n    height: 400px;\n    margin-bottom: 2rem;\n}\n\n.product-detail .product-name {\n    font-size: 2rem;\n    margin-bottom: 1rem;\n}\n\n.product-detail .product-price {\n    font-size: 2rem;\n    margin-bottom: 1.5rem;\n}\n\n.product-detail .product-quantity {\n    font-size: 1.2rem;\n    margin-bottom: 1.5rem;\n}\n\n.product-detail .product-description {\n    font-size: 1.1rem;\n    margin-bottom: 2rem;\n}\n\n.product-not-found {\n    text-align: center;\n    color: #e74c3c;\n    font-size: 1.5rem;\n    margin: 2rem 0;\n    padding: 2rem;\n    background: white;\n    border-radius: 15px;\n    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);\n    max-width: 600px;\n}\n\n.site-footer {\n    background: linear-gradient(135deg, #434343 0%, #000000 100%);\n    color: white;\n    text-align: center;\n    padding: 1rem;\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    font-size: 0.9rem;\n    font-weight: 500;\n}\n\n@media (max-width: 768px) {\n    .site-header h1 {\n        font-size: 1.5rem;\n    }\n    \n    .main-content {\n        margin-top: 70px;\n        margin-bottom: 50px;\n        padding: 1rem;\n    }\n    \n    .main-content h1 {\n        font-size: 2rem;\n    }\n\n    .not-found-container h1 {\n        font-size: 1.5rem;\n    }\n\n    .not-found-go-to-home {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n\n    .home-go-products-link {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n\n    .product-list {\n        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));\n        gap: 1.5rem;\n        padding: 1rem 0;\n    }\n\n    .product-card {\n        padding: 1rem;\n    }\n\n    .product-image {\n        height: 150px;\n    }\n\n    .product-name {\n        font-size: 1.1rem;\n    }\n\n    .product-price {\n        font-size: 1.2rem;\n    }\n\n    .product-detail .product-image {\n        height: 250px;\n    }\n\n    .product-detail .product-name {\n        font-size: 1.5rem;\n    }\n\n    .product-detail .product-price {\n        font-size: 1.5rem;\n    }\n\n    .product-detail .product-quantity {\n        font-size: 1rem;\n    }\n\n    .product-detail .product-description {\n        font-size: 1rem;\n    }\n\n    .product-not-found {\n        font-size: 1.2rem;\n        margin: 1rem;\n        padding: 1.5rem;\n    }\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n\n## Features\n\n1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2. Header has class 'site-header' and footer has class 'site-footer'\n3. Layout is implemented using views/layout.ejs\n4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space\n5. Beautiful CSS styling in public/css/style.css\n6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content",
    "views/404.ejs": "<div class=\"not-found-container\">\n    <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n    <button class=\"not-found-go-to-home\" onclick=\"window.location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n<button class=\"home-go-products-link\" onclick=\"window.location.href='/products'\">Browse Products</button>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title><%= title || 'Shopping Mart' %></title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">\n        <h1><a href=\"/\" class=\"header-logo\">🛍️ WebBench Shopping Mart</a></h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>",
    "views/product-detail.ejs": "<div class=\"product-detail\" id=\"productDetail\">\n    <!-- Product detail will be loaded here dynamically -->\n</div>\n\n<script>\nasync function loadProductDetail() {\n    try {\n        const productId = '<%= product_id %>';\n        const response = await fetch(`/api/products/${productId}`);\n        const data = await response.json();\n        \n        const productDetail = document.getElementById('productDetail');\n        \n        if (data.success) {\n            const product = data.product;\n            \n            productDetail.innerHTML = `\n                <div class=\"product-card\">\n                    <img class=\"product-image\" src=\"${product.image}\" alt=\"${product.name}\"/>\n                    <div class=\"product-name\">${product.name}</div>\n                    <div class=\"product-price\">$${product.price}</div>\n                    <div class=\"product-quantity\">Quantity: ${product.quantity}</div>\n                    <div class=\"product-description\">${product.description}</div>\n                </div>\n            `;\n        } else {\n            productDetail.innerHTML = `\n                <div class=\"product-not-found\">\n                    Product Not Found\n                </div>\n            `;\n        }\n    } catch (error) {\n        console.error('Error loading product detail:', error);\n        const productDetail = document.getElementById('productDetail');\n        productDetail.innerHTML = `\n            <div class=\"product-not-found\">\n                Product Not Found\n            </div>\n        `;\n    }\n}\n\n// Load product detail when page loads\ndocument.addEventListener('DOMContentLoaded', loadProductDetail);\n</script>",
    "views/products.ejs": "<h1>🛍️ Our Products</h1>\n<div class=\"product-list\" id=\"productList\">\n    <!-- Products will be loaded here dynamically -->\n</div>\n\n<script>\nasync function loadProducts() {\n    try {\n        const response = await fetch('/api/products');\n        const data = await response.json();\n        \n        if (data.success) {\n            const productList = document.getElementById('productList');\n            productList.innerHTML = '';\n            \n            data.products.forEach(product => {\n                const productCard = document.createElement('div');\n                productCard.className = 'product-card';\n                productCard.id = `product_card_${product.id}`;\n                \n                productCard.innerHTML = `\n                    <img class=\"product-image\" src=\"${product.image}\" alt=\"${product.name}\"/>\n                    <div class=\"product-name\">${product.name}</div>\n                    <div class=\"product-price\">$${product.price}</div>\n                `;\n                \n                productCard.addEventListener('click', () => {\n                    window.location.href = `/products/${product.id}`;\n                });\n                \n                productList.appendChild(productCard);\n            });\n        }\n    } catch (error) {\n        console.error('Error loading products:', error);\n    }\n}\n\n// Load products when page loads\ndocument.addEventListener('DOMContentLoaded', loadProducts);\n</script>"
  },
  "type": "normal",
  "task": "1) In libs/setup.sql, Create User Table, setup User Table with two initial users:\n   - username: admin, password: 123456, role: admin, coin: 0\n   - username: user, password: 123456, role: user, coin: 1000\n2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }\n3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status\n4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour\n5) Use '@fastify/cookie' plugin to manage cookies\n",
  "error": "> @web-bench/fastify@0.0.1 test\n> npx @web-bench/test-util 7\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec \nRunning 24 tests using 9 workers\n  1) [chromium] › test/task-7.spec.js:66:1 › Login as user ─────────────────────────────────────────\n    Error: expect(received).toBeTruthy()\n    Received: false\n      69 |   })\n      70 |\n    > 71 |   expect(login.ok()).toBeTruthy()\n         |                      ^\n      72 |\n      73 |   const user_info = await request.get('/api/auth')\n      74 |   const user_info_data = await user_info.json()\n        at ./task-7.spec.js:71:22\n  2) [chromium] › test/task-7.spec.js:36:1 › Login as admin ────────────────────────────────────────\n    Error: expect(received).toBeTruthy()\n    Received: false\n      39 |   })\n      40 |\n    > 41 |   expect(login.ok()).toBeTruthy()\n         |                      ^\n      42 |\n      43 |   const user_info = await request.get('/api/auth')\n      44 |   const user_info_data = await user_info.json()\n        at ./task-7.spec.js:41:22\n  3) [chromium] › test/task-7.spec.js:20:1 › Login failed ──────────────────────────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: 401\n    Received: 500\n      24 |\n      25 |   expect(login.ok()).toBeFalsy()\n    > 26 |   expect(login.status()).toBe(401)\n         |                          ^\n      27 | })\n      28 |\n      29 | test('Get User Info without password', async ({ request }) => {\n        at ./task-7.spec.js:26:26\n  3 failed\n    [chromium] › test/task-7.spec.js:20:1 › Login failed ───────────────────────────────────────────\n    [chromium] › test/task-7.spec.js:36:1 › Login as admin ─────────────────────────────────────────\n    [chromium] › test/task-7.spec.js:66:1 › Login as user ──────────────────────────────────────────\n  21 passed (4.5s)"
}
```
        
        
*Response (7473 outputTokens):*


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

fastify.setNotFoundHandler(async (request, reply) => {
  return reply.view('404.ejs', { title: '404 - Page Not Found - Shopping Mart' })
})

const start = async () => {
  try {
    const port = parseInt(process.env.PORT || '3005', 10)
    const host = '0.0.0.0'
    await fastify.listen({ port, host })
    console.log(`App listening: http://localhost:${port}`)
  } catch (err) {
    fastify.log.error(err)
    process.exit(1)
  }
}

start()
```
  
  

```ts
libs/db.ts
import sqlite3 from 'sqlite3'
import fs from 'fs'
import path from 'path'

const dbPath = process.env.DB_HOST || path.join(__dirname, '../_test.sqlite')

export const db = new sqlite3.Database(dbPath, (err) => {
  if (err) {
    console.error('Error opening database:', err.message)
  } else {
    console.log('Connected to SQLite database.')
    
    // Read and execute setup SQL
    const setupSql = fs.readFileSync(path.join(__dirname, 'setup.sql'), 'utf8')
    db.exec(setupSql, (err) => {
      if (err) {
        console.error('Error executing setup SQL:', err.message)
      } else {
        console.log('Database setup completed.')
      }
    })
  }
})
```
  
  

```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    price INTEGER NOT NULL,
    image TEXT NOT NULL,
    description TEXT NOT NULL,
    quantity INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    role TEXT NOT NULL,
    coin INTEGER NOT NULL
);

INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);
INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);
```
  
  

```ts
plugins/auth.ts
import fp from 'fastify-plugin'
import { SignJWT, jwtVerify } from 'jose'
import { db } from '../libs/db'

const secret = new TextEncoder().encode('WEBBENCH-SECRET')

export default fp(async function (fastify, opts) {
  fastify.post('/api/auth', async (request, reply) => {
    const { username, password } = request.body as {
      username: string
      password: string
    }

    if (!username || !password) {
      return reply.status(401).send({ success: false, error: 'Invalid credentials' })
    }

    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row: any) => {
        if (err) {
          console.error('Database error:', err)
          return reply.status(500).send({ success: false, error: 'Database error' })
        } else if (!row) {
          return reply.status(401).send({ success: false, error: 'Invalid credentials' })
        } else {
          try {
            const jwt = await new SignJWT({ username: row.username, role: row.role })
              .setProtectedHeader({ alg: 'HS256' })
              .setIssuedAt()
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', jwt, {
              httpOnly: true,
              secure: false,
              sameSite: 'strict',
              maxAge: 3600
            })

            return reply.send({ success: true })
          } catch (error) {
            console.error('JWT error:', error)
            return reply.status(500).send({ success: false, error: 'Authentication error' })
          }
        }
      })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN

    if (!token) {
      return reply.status(401).send({ error: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {
          if (err) {
            console.error('Database error:', err)
            return reply.status(500).send({ error: 'Database error' })
          } else if (!row) {
            return reply.status(401).send({ error: 'User not found' })
          } else {
            return reply.send({
              username: row.username,
              role: row.role,
              coin: row.coin
            })
          }
        })
      })
    } catch (error) {
      console.error('JWT verification error:', error)
      return reply.status(401).send({ error: 'Invalid token' })
    }
  })
})
```
  
  

```ts
plugins/home.ts
import fp from 'fastify-plugin'

export default fp(async function (fastify, opts) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })
  })

  fastify.get('/products', async (request, reply) => {
    return reply.view('products.ejs', { title: 'Products - Shopping Mart' })
  })

  fastify.get('/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    return reply.view('product-detail.ejs', { 
      title: 'Product Detail - Shopping Mart',
      product_id 
    })
  })
})
```
  
  

```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { db } from '../libs/db'

export default fp(async function (fastify, opts) {
  fastify.post('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body as {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }

    return new Promise((resolve, reject) => {
      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')
      stmt.run([name, price, image, description, quantity], function(err) {
        if (err) {
          console.error('Database error:', err)
          return reply.status(500).send({ success: false, error: 'Database error' })
        } else {
          return reply.send({ success: true, data: { id: this.lastID.toString() } })
        }
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT * FROM products', [], (err, rows: any[]) => {
        if (err) {
          console.error('Database error:', err)
          return reply.status(500).send({ success: false, error: 'Database error' })
        } else {
          return reply.send({ 
            success: true, 
            products: rows.map(row => ({
              id: row.id.toString(),
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity
            }))
          })
        }
      })
    })
  })

  fastify.get('/api/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    
    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM products WHERE id = ?', [product_id], (err, row: any) => {
        if (err) {
          console.error('Database error:', err)
          return reply.status(500).send({ success: false, error: 'Database error' })
        } else if (!row) {
          return reply.send({ success: false, error: 'Product not found' })
        } else {
          return reply.send({ 
            success: true, 
            product: {
              id: row.id.toString(),
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity
            }
          })
        }
      })
    })
  })
})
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
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 1rem 2rem;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.site-header h1 {
    text-align: center;
    font-size: 2rem;
    font-weight: 700;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.header-logo {
    color: white;
    text-decoration: none;
    transition: opacity 0.3s ease;
}

.header-logo:hover {
    opacity: 0.8;
}

.main-content {
    flex: 1;
    padding: 2rem;
    margin-top: 80px;
    margin-bottom: 60px;
    min-height: calc(100vh - 140px);
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

.main-content h1 {
    text-align: center;
    color: #333;
    font-size: 2.5rem;
    margin-bottom: 2rem;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
}

.not-found-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
    text-align: center;
    max-width: 600px;
    padding: 2rem;
}

.not-found-container h1 {
    color: #e74c3c;
    font-size: 2rem;
    margin-bottom: 1rem;
    line-height: 1.4;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
}

.not-found-go-to-home:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
}

.home-go-products-link {
    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
    margin-top: 2rem;
}

.home-go-products-link:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);
    background: linear-gradient(135deg, #218838 0%, #1db584 100%);
}

.home-go-products-link:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
}

.product-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 2rem;
    padding: 2rem 0;
    width: 100%;
    max-width: 1200px;
}

.product-card {
    background: white;
    border-radius: 15px;
    padding: 1.5rem;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    border: 1px solid rgba(0, 0, 0, 0.05);
    overflow: hidden;
    cursor: pointer;
}

.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 1rem;
}

.product-name {
    font-size: 1.2rem;
    font-weight: 600;
    color: #333;
    margin-bottom: 0.5rem;
    text-align: center;
    line-height: 1.3;
}

.product-price {
    font-size: 1.4rem;
    font-weight: bold;
    color: #28a745;
    text-align: center;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    padding: 0.5rem;
    border-radius: 10px;
    border: 2px solid #28a745;
    margin-bottom: 1rem;
}

.product-quantity {
    font-size: 1.1rem;
    color: #6c757d;
    text-align: center;
    background: linear-gradient(135deg, #e9ecef 0%, #dee2e6 100%);
    padding: 0.5rem;
    border-radius: 8px;
    margin-bottom: 1rem;
    border: 1px solid #adb5bd;
}

.product-description {
    font-size: 1rem;
    color: #495057;
    line-height: 1.6;
    text-align: justify;
    background: #f8f9fa;
    padding: 1rem;
    border-radius: 10px;
    border-left: 4px solid #667eea;
}

.product-detail {
    display: flex;
    flex-direction: column;
    align-items: center;
    width: 100%;
    max-width: 800px;
    margin: 0 auto;
}

.product-detail .product-card {
    width: 100%;
    max-width: 600px;
    padding: 2rem;
    cursor: default;
}

.product-detail .product-image {
    height: 400px;
    margin-bottom: 2rem;
}

.product-detail .product-name {
    font-size: 2rem;
    margin-bottom: 1rem;
}

.product-detail .product-price {
    font-size: 2rem;
    margin-bottom: 1.5rem;
}

.product-detail .product-quantity {
    font-size: 1.2rem;
    margin-bottom: 1.5rem;
}

.product-detail .product-description {
    font-size: 1.1rem;
    margin-bottom: 2rem;
}

.product-not-found {
    text-align: center;
    color: #e74c3c;
    font-size: 1.5rem;
    margin: 2rem 0;
    padding: 2rem;
    background: white;
    border-radius: 15px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    max-width: 600px;
}

.site-footer {
    background: linear-gradient(135deg, #434343 0%, #000000 100%);
    color: white;
    text-align: center;
    padding: 1rem;
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    font-size: 0.9rem;
    font-weight: 500;
}

@media (max-width: 768px) {
    .site-header h1 {
        font-size: 1.5rem;
    }
    
    .main-content {
        margin-top: 70px;
        margin-bottom: 50px;
        padding: 1rem;
    }
    
    .main-content h1 {
        font-size: 2rem;
    }

    .not-found-container h1 {
        font-size: 1.5rem;
    }

    .not-found-go-to-home {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }

    .home-go-products-link {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }

    .product-list {
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        gap: 1.5rem;
        padding: 1rem 0;
    }

    .product-card {
        padding: 1rem;
    }

    .product-image {
        height: 150px;
    }

    .product-name {
        font-size: 1.1rem;
    }

    .product-price {
        font-size: 1.2rem;
    }

    .product-detail .product-image {
        height: 250px;
    }

    .product-detail .product-name {
        font-size: 1.5rem;
    }

    .product-detail .product-price {
        font-size: 1.5rem;
    }

    .product-detail .product-quantity {
        font-size: 1rem;
    }

    .product-detail .product-description {
        font-size: 1rem;
    }

    .product-not-found {
        font-size: 1.2rem;
        margin: 1rem;
        padding: 1.5rem;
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

1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'
2. Header has class 'site-header' and footer has class 'site-footer'
3. Layout is implemented using views/layout.ejs
4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space
5. Beautiful CSS styling in public/css/style.css
6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content
```
  
  

```sqlite
_test.sqlite
    Mac OS X            	   2  �     �                                    ATTR      �   �                     �     com.apple.provenance  �o���~�                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            This resource fork intentionally left blank                                                                                                                                                                                                                            ��
```
  
  

```ejs
views/404.ejs
<div class="not-found-container">
    <h1>Oops! Looks like you have wandered off the beaten path.</h1>
    <button class="not-found-go-to-home" onclick="window.location.href='/'">Go Home</button>
</div>
```
  
  

```ejs
views/home.ejs
<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
<button class="home-go-products-link" onclick="window.location.href='/products'">Browse Products</button>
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
        <h1><a href="/" class="header-logo">🛍️ WebBench Shopping Mart</a></h1>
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
  
  

```ejs
views/product-detail.ejs
<div class="product-detail" id="productDetail">
    <!-- Product detail will be loaded here dynamically -->
</div>

<script>
async function loadProductDetail() {
    try {
        const productId = '<%= product_id %>';
        const response = await fetch(`/api/products/${productId}`);
        const data = await response.json();
        
        const productDetail = document.getElementById('productDetail');
        
        if (data.success) {
            const product = data.product;
            
            productDetail.innerHTML = `
                <div class="product-card">
                    <img class="product-image" src="${product.image}" alt="${product.name}"/>
                    <div class="product-name">${product.name}</div>
                    <div class="product-price">$${product.price}</div>
                    <div class="product-quantity">Quantity: ${product.quantity}</div>
                    <div class="product-description">${product.description}</div>
                </div>
            `;
        } else {
            productDetail.innerHTML = `
                <div class="product-not-found">
                    Product Not Found
                </div>
            `;
        }
    } catch (error) {
        console.error('Error loading product detail:', error);
        const productDetail = document.getElementById('productDetail');
        productDetail.innerHTML = `
            <div class="product-not-found">
                Product Not Found
            </div>
        `;
    }
}

// Load product detail when page loads
document.addEventListener('DOMContentLoaded', loadProductDetail);
</script>
```
  
  

```ejs
views/products.ejs
<h1>🛍️ Our Products</h1>
<div class="product-list" id="productList">
    <!-- Products will be loaded here dynamically -->
</div>

<script>
async function loadProducts() {
    try {
        const response = await fetch('/api/products');
        const data = await response.json();
        
        if (data.success) {
            const productList = document.getElementById('productList');
            productList.innerHTML = '';
            
            data.products.forEach(product => {
                const productCard = document.createElement('div');
                productCard.className = 'product-card';
                productCard.id = `product_card_${product.id}`;
                
                productCard.innerHTML = `
                    <img class="product-image" src="${product.image}" alt="${product.name}"/>
                    <div class="product-name">${product.name}</div>
                    <div class="product-price">$${product.price}</div>
                `;
                
                productCard.addEventListener('click', () => {
                    window.location.href = `/products/${product.id}`;
                });
                
                productList.appendChild(productCard);
            });
        }
    } catch (error) {
        console.error('Error loading products:', error);
    }
}

// Load products when page loads
document.addEventListener('DOMContentLoaded', loadProducts);
</script>
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ❌
        
*Description:*
1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)
2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message
3) The username in home page should be rendered in Server Side
4) Create CSS to beautify UI

        

        
    
*Request (12047 inputTokens):*
        
```json
{
  "files": {
    "._test.sqlite": "\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��",
    "_test.sqlite": "    Mac OS X            \t   2  �     �                                    ATTR      �   �                     �     com.apple.provenance  �o���~�                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            This resource fork intentionally left blank                                                                                                                                                                                                                            ��",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404.ejs', { title: '404 - Page Not Found - Shopping Mart' })\n})\n\nconst start = async () => {\n  try {\n    const port = parseInt(process.env.PORT || '3005', 10)\n    const host = '0.0.0.0'\n    await fastify.listen({ port, host })\n    console.log(`App listening: http://localhost:${port}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport fs from 'fs'\nimport path from 'path'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '../_test.sqlite')\n\nexport const db = new sqlite3.Database(dbPath, (err) => {\n  if (err) {\n    console.error('Error opening database:', err.message)\n  } else {\n    console.log('Connected to SQLite database.')\n    \n    // Read and execute setup SQL\n    const setupSql = fs.readFileSync(path.join(__dirname, 'setup.sql'), 'utf8')\n    db.exec(setupSql, (err) => {\n      if (err) {\n        console.error('Error executing setup SQL:', err.message)\n      } else {\n        console.log('Database setup completed.')\n      }\n    })\n  }\n})",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT NOT NULL,\n    description TEXT NOT NULL,\n    quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    username TEXT NOT NULL UNIQUE,\n    password TEXT NOT NULL,\n    role TEXT NOT NULL,\n    coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import fp from 'fastify-plugin'\nimport { SignJWT, jwtVerify } from 'jose'\nimport { db } from '../libs/db'\n\nconst secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\nexport default fp(async function (fastify, opts) {\n  fastify.post('/api/auth', async (request, reply) => {\n    const { username, password } = request.body as {\n      username: string\n      password: string\n    }\n\n    if (!username || !password) {\n      return reply.status(401).send({ success: false, error: 'Invalid credentials' })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row: any) => {\n        if (err) {\n          console.error('Database error:', err)\n          return reply.status(500).send({ success: false, error: 'Database error' })\n        } else if (!row) {\n          return reply.status(401).send({ success: false, error: 'Invalid credentials' })\n        } else {\n          try {\n            const jwt = await new SignJWT({ username: row.username, role: row.role })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', jwt, {\n              httpOnly: true,\n              secure: false,\n              sameSite: 'strict',\n              maxAge: 3600\n            })\n\n            return reply.send({ success: true })\n          } catch (error) {\n            console.error('JWT error:', error)\n            return reply.status(500).send({ success: false, error: 'Authentication error' })\n          }\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN\n\n    if (!token) {\n      return reply.status(401).send({ error: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n      const username = payload.username as string\n\n      return new Promise((resolve, reject) => {\n        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {\n          if (err) {\n            console.error('Database error:', err)\n            return reply.status(500).send({ error: 'Database error' })\n          } else if (!row) {\n            return reply.status(401).send({ error: 'User not found' })\n          } else {\n            return reply.send({\n              username: row.username,\n              role: row.role,\n              coin: row.coin\n            })\n          }\n        })\n      })\n    } catch (error) {\n      console.error('JWT verification error:', error)\n      return reply.status(401).send({ error: 'Invalid token' })\n    }\n  })\n})",
    "plugins/home.ts": "import fp from 'fastify-plugin'\n\nexport default fp(async function (fastify, opts) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home.ejs', { title: 'Home - Shopping Mart' })\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })\n  })\n\n  fastify.get('/products', async (request, reply) => {\n    return reply.view('products.ejs', { title: 'Products - Shopping Mart' })\n  })\n\n  fastify.get('/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    return reply.view('product-detail.ejs', { \n      title: 'Product Detail - Shopping Mart',\n      product_id \n    })\n  })\n})",
    "plugins/product.ts": "import fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\nexport default fp(async function (fastify, opts) {\n  fastify.post('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body as {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          console.error('Database error:', err)\n          return reply.status(500).send({ success: false, error: 'Database error' })\n        } else {\n          return reply.send({ success: true, data: { id: this.lastID.toString() } })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows: any[]) => {\n        if (err) {\n          console.error('Database error:', err)\n          return reply.status(500).send({ success: false, error: 'Database error' })\n        } else {\n          return reply.send({ \n            success: true, \n            products: rows.map(row => ({\n              id: row.id.toString(),\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity\n            }))\n          })\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    \n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM products WHERE id = ?', [product_id], (err, row: any) => {\n        if (err) {\n          console.error('Database error:', err)\n          return reply.status(500).send({ success: false, error: 'Database error' })\n        } else if (!row) {\n          return reply.send({ success: false, error: 'Product not found' })\n        } else {\n          return reply.send({ \n            success: true, \n            product: {\n              id: row.id.toString(),\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity\n            }\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    padding: 1rem 2rem;\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-header h1 {\n    text-align: center;\n    font-size: 2rem;\n    font-weight: 700;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n}\n\n.header-logo {\n    color: white;\n    text-decoration: none;\n    transition: opacity 0.3s ease;\n}\n\n.header-logo:hover {\n    opacity: 0.8;\n}\n\n.main-content {\n    flex: 1;\n    padding: 2rem;\n    margin-top: 80px;\n    margin-bottom: 60px;\n    min-height: calc(100vh - 140px);\n    display: flex;\n    flex-direction: column;\n    justify-content: center;\n    align-items: center;\n}\n\n.main-content h1 {\n    text-align: center;\n    color: #333;\n    font-size: 2.5rem;\n    margin-bottom: 2rem;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);\n}\n\n.not-found-container {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n    text-align: center;\n    max-width: 600px;\n    padding: 2rem;\n}\n\n.not-found-container h1 {\n    color: #e74c3c;\n    font-size: 2rem;\n    margin-bottom: 1rem;\n    line-height: 1.4;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);\n    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n}\n\n.home-go-products-link {\n    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n    margin-top: 2rem;\n}\n\n.home-go-products-link:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);\n    background: linear-gradient(135deg, #218838 0%, #1db584 100%);\n}\n\n.home-go-products-link:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);\n}\n\n.product-list {\n    display: grid;\n    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));\n    gap: 2rem;\n    padding: 2rem 0;\n    width: 100%;\n    max-width: 1200px;\n}\n\n.product-card {\n    background: white;\n    border-radius: 15px;\n    padding: 1.5rem;\n    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);\n    transition: all 0.3s ease;\n    border: 1px solid rgba(0, 0, 0, 0.05);\n    overflow: hidden;\n    cursor: pointer;\n}\n\n.product-card:hover {\n    transform: translateY(-5px);\n    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);\n}\n\n.product-image {\n    width: 100%;\n    height: 200px;\n    object-fit: cover;\n    border-radius: 10px;\n    margin-bottom: 1rem;\n}\n\n.product-name {\n    font-size: 1.2rem;\n    font-weight: 600;\n    color: #333;\n    margin-bottom: 0.5rem;\n    text-align: center;\n    line-height: 1.3;\n}\n\n.product-price {\n    font-size: 1.4rem;\n    font-weight: bold;\n    color: #28a745;\n    text-align: center;\n    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);\n    padding: 0.5rem;\n    border-radius: 10px;\n    border: 2px solid #28a745;\n    margin-bottom: 1rem;\n}\n\n.product-quantity {\n    font-size: 1.1rem;\n    color: #6c757d;\n    text-align: center;\n    background: linear-gradient(135deg, #e9ecef 0%, #dee2e6 100%);\n    padding: 0.5rem;\n    border-radius: 8px;\n    margin-bottom: 1rem;\n    border: 1px solid #adb5bd;\n}\n\n.product-description {\n    font-size: 1rem;\n    color: #495057;\n    line-height: 1.6;\n    text-align: justify;\n    background: #f8f9fa;\n    padding: 1rem;\n    border-radius: 10px;\n    border-left: 4px solid #667eea;\n}\n\n.product-detail {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    width: 100%;\n    max-width: 800px;\n    margin: 0 auto;\n}\n\n.product-detail .product-card {\n    width: 100%;\n    max-width: 600px;\n    padding: 2rem;\n    cursor: default;\n}\n\n.product-detail .product-image {\n    height: 400px;\n    margin-bottom: 2rem;\n}\n\n.product-detail .product-name {\n    font-size: 2rem;\n    margin-bottom: 1rem;\n}\n\n.product-detail .product-price {\n    font-size: 2rem;\n    margin-bottom: 1.5rem;\n}\n\n.product-detail .product-quantity {\n    font-size: 1.2rem;\n    margin-bottom: 1.5rem;\n}\n\n.product-detail .product-description {\n    font-size: 1.1rem;\n    margin-bottom: 2rem;\n}\n\n.product-not-found {\n    text-align: center;\n    color: #e74c3c;\n    font-size: 1.5rem;\n    margin: 2rem 0;\n    padding: 2rem;\n    background: white;\n    border-radius: 15px;\n    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);\n    max-width: 600px;\n}\n\n.site-footer {\n    background: linear-gradient(135deg, #434343 0%, #000000 100%);\n    color: white;\n    text-align: center;\n    padding: 1rem;\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    font-size: 0.9rem;\n    font-weight: 500;\n}\n\n@media (max-width: 768px) {\n    .site-header h1 {\n        font-size: 1.5rem;\n    }\n    \n    .main-content {\n        margin-top: 70px;\n        margin-bottom: 50px;\n        padding: 1rem;\n    }\n    \n    .main-content h1 {\n        font-size: 2rem;\n    }\n\n    .not-found-container h1 {\n        font-size: 1.5rem;\n    }\n\n    .not-found-go-to-home {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n\n    .home-go-products-link {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n\n    .product-list {\n        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));\n        gap: 1.5rem;\n        padding: 1rem 0;\n    }\n\n    .product-card {\n        padding: 1rem;\n    }\n\n    .product-image {\n        height: 150px;\n    }\n\n    .product-name {\n        font-size: 1.1rem;\n    }\n\n    .product-price {\n        font-size: 1.2rem;\n    }\n\n    .product-detail .product-image {\n        height: 250px;\n    }\n\n    .product-detail .product-name {\n        font-size: 1.5rem;\n    }\n\n    .product-detail .product-price {\n        font-size: 1.5rem;\n    }\n\n    .product-detail .product-quantity {\n        font-size: 1rem;\n    }\n\n    .product-detail .product-description {\n        font-size: 1rem;\n    }\n\n    .product-not-found {\n        font-size: 1.2rem;\n        margin: 1rem;\n        padding: 1.5rem;\n    }\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n\n## Features\n\n1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2. Header has class 'site-header' and footer has class 'site-footer'\n3. Layout is implemented using views/layout.ejs\n4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space\n5. Beautiful CSS styling in public/css/style.css\n6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content",
    "views/404.ejs": "<div class=\"not-found-container\">\n    <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n    <button class=\"not-found-go-to-home\" onclick=\"window.location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n<button class=\"home-go-products-link\" onclick=\"window.location.href='/products'\">Browse Products</button>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title><%= title || 'Shopping Mart' %></title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">\n        <h1><a href=\"/\" class=\"header-logo\">🛍️ WebBench Shopping Mart</a></h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>",
    "views/product-detail.ejs": "<div class=\"product-detail\" id=\"productDetail\">\n    <!-- Product detail will be loaded here dynamically -->\n</div>\n\n<script>\nasync function loadProductDetail() {\n    try {\n        const productId = '<%= product_id %>';\n        const response = await fetch(`/api/products/${productId}`);\n        const data = await response.json();\n        \n        const productDetail = document.getElementById('productDetail');\n        \n        if (data.success) {\n            const product = data.product;\n            \n            productDetail.innerHTML = `\n                <div class=\"product-card\">\n                    <img class=\"product-image\" src=\"${product.image}\" alt=\"${product.name}\"/>\n                    <div class=\"product-name\">${product.name}</div>\n                    <div class=\"product-price\">$${product.price}</div>\n                    <div class=\"product-quantity\">Quantity: ${product.quantity}</div>\n                    <div class=\"product-description\">${product.description}</div>\n                </div>\n            `;\n        } else {\n            productDetail.innerHTML = `\n                <div class=\"product-not-found\">\n                    Product Not Found\n                </div>\n            `;\n        }\n    } catch (error) {\n        console.error('Error loading product detail:', error);\n        const productDetail = document.getElementById('productDetail');\n        productDetail.innerHTML = `\n            <div class=\"product-not-found\">\n                Product Not Found\n            </div>\n        `;\n    }\n}\n\n// Load product detail when page loads\ndocument.addEventListener('DOMContentLoaded', loadProductDetail);\n</script>",
    "views/products.ejs": "<h1>🛍️ Our Products</h1>\n<div class=\"product-list\" id=\"productList\">\n    <!-- Products will be loaded here dynamically -->\n</div>\n\n<script>\nasync function loadProducts() {\n    try {\n        const response = await fetch('/api/products');\n        const data = await response.json();\n        \n        if (data.success) {\n            const productList = document.getElementById('productList');\n            productList.innerHTML = '';\n            \n            data.products.forEach(product => {\n                const productCard = document.createElement('div');\n                productCard.className = 'product-card';\n                productCard.id = `product_card_${product.id}`;\n                \n                productCard.innerHTML = `\n                    <img class=\"product-image\" src=\"${product.image}\" alt=\"${product.name}\"/>\n                    <div class=\"product-name\">${product.name}</div>\n                    <div class=\"product-price\">$${product.price}</div>\n                `;\n                \n                productCard.addEventListener('click', () => {\n                    window.location.href = `/products/${product.id}`;\n                });\n                \n                productList.appendChild(productCard);\n            });\n        }\n    } catch (error) {\n        console.error('Error loading products:', error);\n    }\n}\n\n// Load products when page loads\ndocument.addEventListener('DOMContentLoaded', loadProducts);\n</script>"
  },
  "type": "normal",
  "task": "1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)\n2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message\n3) The username in home page should be rendered in Server Side\n4) Create CSS to beautify UI\n"
}
```
        
        
*Response (5297 outputTokens):*


```css
public/css/style.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    height: 100%;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 1rem 2rem;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.site-header h1 {
    text-align: center;
    font-size: 2rem;
    font-weight: 700;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.header-logo {
    color: white;
    text-decoration: none;
    transition: opacity 0.3s ease;
}

.header-logo:hover {
    opacity: 0.8;
}

.main-content {
    flex: 1;
    padding: 2rem;
    margin-top: 80px;
    margin-bottom: 60px;
    min-height: calc(100vh - 140px);
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

.main-content h1 {
    text-align: center;
    color: #333;
    font-size: 2.5rem;
    margin-bottom: 2rem;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
}

.not-found-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
    text-align: center;
    max-width: 600px;
    padding: 2rem;
}

.not-found-container h1 {
    color: #e74c3c;
    font-size: 2rem;
    margin-bottom: 1rem;
    line-height: 1.4;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
}

.not-found-go-to-home:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
}

.home-go-products-link {
    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
    margin-top: 2rem;
}

.home-go-products-link:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);
    background: linear-gradient(135deg, #218838 0%, #1db584 100%);
}

.home-go-products-link:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
}

.product-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 2rem;
    padding: 2rem 0;
    width: 100%;
    max-width: 1200px;
}

.product-card {
    background: white;
    border-radius: 15px;
    padding: 1.5rem;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    border: 1px solid rgba(0, 0, 0, 0.05);
    overflow: hidden;
    cursor: pointer;
}

.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 1rem;
}

.product-name {
    font-size: 1.2rem;
    font-weight: 600;
    color: #333;
    margin-bottom: 0.5rem;
    text-align: center;
    line-height: 1.3;
}

.product-price {
    font-size: 1.4rem;
    font-weight: bold;
    color: #28a745;
    text-align: center;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    padding: 0.5rem;
    border-radius: 10px;
    border: 2px solid #28a745;
    margin-bottom: 1rem;
}

.product-quantity {
    font-size: 1.1rem;
    color: #6c757d;
    text-align: center;
    background: linear-gradient(135deg, #e9ecef 0%, #dee2e6 100%);
    padding: 0.5rem;
    border-radius: 8px;
    margin-bottom: 1rem;
    border: 1px solid #adb5bd;
}

.product-description {
    font-size: 1rem;
    color: #495057;
    line-height: 1.6;
    text-align: justify;
    background: #f8f9fa;
    padding: 1rem;
    border-radius: 10px;
    border-left: 4px solid #667eea;
}

.product-detail {
    display: flex;
    flex-direction: column;
    align-items: center;
    width: 100%;
    max-width: 800px;
    margin: 0 auto;
}

.product-detail .product-card {
    width: 100%;
    max-width: 600px;
    padding: 2rem;
    cursor: default;
}

.product-detail .product-image {
    height: 400px;
    margin-bottom: 2rem;
}

.product-detail .product-name {
    font-size: 2rem;
    margin-bottom: 1rem;
}

.product-detail .product-price {
    font-size: 2rem;
    margin-bottom: 1.5rem;
}

.product-detail .product-quantity {
    font-size: 1.2rem;
    margin-bottom: 1.5rem;
}

.product-detail .product-description {
    font-size: 1.1rem;
    margin-bottom: 2rem;
}

.product-not-found {
    text-align: center;
    color: #e74c3c;
    font-size: 1.5rem;
    margin: 2rem 0;
    padding: 2rem;
    background: white;
    border-radius: 15px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    max-width: 600px;
}

.login-form {
    background: white;
    border-radius: 20px;
    padding: 3rem 2.5rem;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);
    max-width: 450px;
    width: 100%;
    margin: 2rem auto;
    border: 1px solid rgba(102, 126, 234, 0.1);
    backdrop-filter: blur(10px);
}

.login-form h1 {
    color: #333;
    font-size: 2rem;
    margin-bottom: 2rem;
    text-align: center;
    font-weight: 700;
}

.form-group {
    margin-bottom: 1.5rem;
    position: relative;
}

.form-group label {
    display: block;
    color: #555;
    font-size: 1rem;
    font-weight: 600;
    margin-bottom: 0.5rem;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.username, .password {
    width: 100%;
    padding: 1rem 1.5rem;
    border: 2px solid #e9ecef;
    border-radius: 12px;
    font-size: 1rem;
    font-family: inherit;
    transition: all 0.3s ease;
    background: #f8f9fa;
    color: #495057;
}

.username:focus, .password:focus {
    outline: none;
    border-color: #667eea;
    background: white;
    box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    transform: translateY(-1px);
}

.username::placeholder, .password::placeholder {
    color: #adb5bd;
    font-style: italic;
}

.login-btn {
    width: 100%;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 1.2rem 2rem;
    font-size: 1.1rem;
    font-weight: 700;
    border-radius: 12px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
    margin-top: 1rem;
}

.login-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
}

.login-btn:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
}

.login-btn:disabled {
    background: #6c757d;
    cursor: not-allowed;
    transform: none;
    box-shadow: none;
}

.login-error {
    background: linear-gradient(135deg, #f8d7da 0%, #f5c6cb 100%);
    color: #721c24;
    padding: 1rem 1.5rem;
    border-radius: 10px;
    margin-top: 1rem;
    text-align: center;
    font-weight: 600;
    border: 1px solid #f1aeb5;
    animation: shake 0.5s ease-in-out;
}

@keyframes shake {
    0%, 100% { transform: translateX(0); }
    25% { transform: translateX(-5px); }
    75% { transform: translateX(5px); }
}

.login-success {
    background: linear-gradient(135deg, #d4edda 0%, #c3e6cb 100%);
    color: #155724;
    padding: 1rem 1.5rem;
    border-radius: 10px;
    margin-top: 1rem;
    text-align: center;
    font-weight: 600;
    border: 1px solid #b8daff;
}

.site-footer {
    background: linear-gradient(135deg, #434343 0%, #000000 100%);
    color: white;
    text-align: center;
    padding: 1rem;
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    font-size: 0.9rem;
    font-weight: 500;
}

@media (max-width: 768px) {
    .site-header h1 {
        font-size: 1.5rem;
    }
    
    .main-content {
        margin-top: 70px;
        margin-bottom: 50px;
        padding: 1rem;
    }
    
    .main-content h1 {
        font-size: 2rem;
    }

    .not-found-container h1 {
        font-size: 1.5rem;
    }

    .not-found-go-to-home {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }

    .home-go-products-link {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }

    .product-list {
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        gap: 1.5rem;
        padding: 1rem 0;
    }

    .product-card {
        padding: 1rem;
    }

    .product-image {
        height: 150px;
    }

    .product-name {
        font-size: 1.1rem;
    }

    .product-price {
        font-size: 1.2rem;
    }

    .product-detail .product-image {
        height: 250px;
    }

    .product-detail .product-name {
        font-size: 1.5rem;
    }

    .product-detail .product-price {
        font-size: 1.5rem;
    }

    .product-detail .product-quantity {
        font-size: 1rem;
    }

    .product-detail .product-description {
        font-size: 1rem;
    }

    .product-not-found {
        font-size: 1.2rem;
        margin: 1rem;
        padding: 1.5rem;
    }

    .login-form {
        padding: 2rem 1.5rem;
        margin: 1rem;
        max-width: 100%;
    }

    .login-form h1 {
        font-size: 1.8rem;
    }

    .username, .password {
        padding: 0.9rem 1.2rem;
        font-size: 0.95rem;
    }

    .login-btn {
        padding: 1rem 1.5rem;
        font-size: 1rem;
    }
}
```
  
  

```ejs
views/login.ejs
<div class="login-form">
    <h1>💡 Please Login First</h1>
    <form id="loginForm">
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" class="username" id="username" name="username" placeholder="Enter your username" required>
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" class="password" id="password" name="password" placeholder="Enter your password" required>
        </div>
        <button type="submit" class="login-btn">Login</button>
    </form>
    <div id="loginMessage"></div>
</div>

<script>
document.getElementById('loginForm').addEventListener('submit', async function(e) {
    e.preventDefault();
    
    const username = document.getElementById('username').value;
    const password = document.getElementById('password').value;
    const messageDiv = document.getElementById('loginMessage');
    const loginBtn = document.querySelector('.login-btn');
    
    loginBtn.disabled = true;
    loginBtn.textContent = 'Logging in...';
    
    try {
        const response = await fetch('/api/auth', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({ username, password })
        });
        
        const data = await response.json();
        
        if (data.success) {
            messageDiv.innerHTML = '<div class="login-success">Login successful! Redirecting...</div>';
            setTimeout(() => {
                window.location.href = '/';
            }, 1000);
        } else {
            messageDiv.innerHTML = '<div class="login-error">Login Failed</div>';
            loginBtn.disabled = false;
            loginBtn.textContent = 'Login';
        }
    } catch (error) {
        console.error('Error:', error);
        messageDiv.innerHTML = '<div class="login-error">Login Failed</div>';
        loginBtn.disabled = false;
        loginBtn.textContent = 'Login';
    }
});
</script>
```
  
  

```ts
plugins/home.ts
import fp from 'fastify-plugin'
import { jwtVerify } from 'jose'

const secret = new TextEncoder().encode('WEBBENCH-SECRET')

export default fp(async function (fastify, opts) {
  fastify.get('/', async (request, reply) => {
    const token = request.cookies.TOKEN

    if (!token) {
      return reply.view('home.ejs', { 
        title: 'Home - Shopping Mart',
        user: null
      })
    }

    try {
      const { payload } = await jwtVerify(token, secret)
      const username = payload.username as string

      return reply.view('home.ejs', { 
        title: 'Home - Shopping Mart',
        user: { username }
      })
    } catch (error) {
      return reply.view('home.ejs', { 
        title: 'Home - Shopping Mart',
        user: null
      })
    }
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })
  })

  fastify.get('/products', async (request, reply) => {
    return reply.view('products.ejs', { title: 'Products - Shopping Mart' })
  })

  fastify.get('/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    return reply.view('product-detail.ejs', { 
      title: 'Product Detail - Shopping Mart',
      product_id 
    })
  })
})
```
  
  

```ejs
views/home.ejs
<% if (user) { %>
    <h1>Hello <%= user.username %>!</h1>
<% } else { %>
    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
<% } %>
<button class="home-go-products-link" onclick="window.location.href='/products'">Browse Products</button>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify@0.0.1 test
> npx @web-bench/test-util 8
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 28 tests using 9 workers
  1) [chromium] › test/task-8.spec.js:28:1 › Successful login redirects to home page ───────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('h1:has-text("Hello user")').first()
    Expected: visible
    Timeout: 10000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 10000ms
      - waiting for locator('h1:has-text("Hello user")').first()
      36 |   // Check redirect and welcome message
      37 |   await expect(page).toHaveURL('/')
    > 38 |   await expect(page.locator('h1:has-text("Hello user")').first()).toBeVisible()
         |                                                                   ^
      39 | })
      40 |
      41 | test('Failed login shows error message', async ({ page }) => {
        at ./task-8.spec.js:38:67
    Error Context: test-results/task-8-Successful-login-redirects-to-home-page-chromium/error-context.md
  1 failed
    [chromium] › test/task-8.spec.js:28:1 › Successful login redirects to home page ────────────────
  27 passed (17.2s)



#### 2nd Attempt ❌
        
*Description:*
1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)
2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message
3) The username in home page should be rendered in Server Side
4) Create CSS to beautify UI

        

        
    
*Request (14612 inputTokens):*
        
```json
{
  "files": {
    "._test.sqlite": "\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��",
    "_test.sqlite": "    Mac OS X            \t   2  �     �                                    ATTR      �   �                     �     com.apple.provenance  �o���~�                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            This resource fork intentionally left blank                                                                                                                                                                                                                            ��",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout.ejs'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404.ejs', { title: '404 - Page Not Found - Shopping Mart' })\n})\n\nconst start = async () => {\n  try {\n    const port = parseInt(process.env.PORT || '3005', 10)\n    const host = '0.0.0.0'\n    await fastify.listen({ port, host })\n    console.log(`App listening: http://localhost:${port}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport fs from 'fs'\nimport path from 'path'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '../_test.sqlite')\n\nexport const db = new sqlite3.Database(dbPath, (err) => {\n  if (err) {\n    console.error('Error opening database:', err.message)\n  } else {\n    console.log('Connected to SQLite database.')\n    \n    // Read and execute setup SQL\n    const setupSql = fs.readFileSync(path.join(__dirname, 'setup.sql'), 'utf8')\n    db.exec(setupSql, (err) => {\n      if (err) {\n        console.error('Error executing setup SQL:', err.message)\n      } else {\n        console.log('Database setup completed.')\n      }\n    })\n  }\n})",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT NOT NULL,\n    description TEXT NOT NULL,\n    quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    username TEXT NOT NULL UNIQUE,\n    password TEXT NOT NULL,\n    role TEXT NOT NULL,\n    coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import fp from 'fastify-plugin'\nimport { SignJWT, jwtVerify } from 'jose'\nimport { db } from '../libs/db'\n\nconst secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\nexport default fp(async function (fastify, opts) {\n  fastify.post('/api/auth', async (request, reply) => {\n    const { username, password } = request.body as {\n      username: string\n      password: string\n    }\n\n    if (!username || !password) {\n      return reply.status(401).send({ success: false, error: 'Invalid credentials' })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row: any) => {\n        if (err) {\n          console.error('Database error:', err)\n          return reply.status(500).send({ success: false, error: 'Database error' })\n        } else if (!row) {\n          return reply.status(401).send({ success: false, error: 'Invalid credentials' })\n        } else {\n          try {\n            const jwt = await new SignJWT({ username: row.username, role: row.role })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', jwt, {\n              httpOnly: true,\n              secure: false,\n              sameSite: 'strict',\n              maxAge: 3600\n            })\n\n            return reply.send({ success: true })\n          } catch (error) {\n            console.error('JWT error:', error)\n            return reply.status(500).send({ success: false, error: 'Authentication error' })\n          }\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN\n\n    if (!token) {\n      return reply.status(401).send({ error: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n      const username = payload.username as string\n\n      return new Promise((resolve, reject) => {\n        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {\n          if (err) {\n            console.error('Database error:', err)\n            return reply.status(500).send({ error: 'Database error' })\n          } else if (!row) {\n            return reply.status(401).send({ error: 'User not found' })\n          } else {\n            return reply.send({\n              username: row.username,\n              role: row.role,\n              coin: row.coin\n            })\n          }\n        })\n      })\n    } catch (error) {\n      console.error('JWT verification error:', error)\n      return reply.status(401).send({ error: 'Invalid token' })\n    }\n  })\n})",
    "plugins/home.ts": "import fp from 'fastify-plugin'\nimport { jwtVerify } from 'jose'\n\nconst secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\nexport default fp(async function (fastify, opts) {\n  fastify.get('/', async (request, reply) => {\n    const token = request.cookies.TOKEN\n\n    if (!token) {\n      return reply.view('home.ejs', { \n        title: 'Home - Shopping Mart',\n        user: null\n      })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n      const username = payload.username as string\n\n      return reply.view('home.ejs', { \n        title: 'Home - Shopping Mart',\n        user: { username }\n      })\n    } catch (error) {\n      return reply.view('home.ejs', { \n        title: 'Home - Shopping Mart',\n        user: null\n      })\n    }\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })\n  })\n\n  fastify.get('/products', async (request, reply) => {\n    return reply.view('products.ejs', { title: 'Products - Shopping Mart' })\n  })\n\n  fastify.get('/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    return reply.view('product-detail.ejs', { \n      title: 'Product Detail - Shopping Mart',\n      product_id \n    })\n  })\n})",
    "plugins/product.ts": "import fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\nexport default fp(async function (fastify, opts) {\n  fastify.post('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body as {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          console.error('Database error:', err)\n          return reply.status(500).send({ success: false, error: 'Database error' })\n        } else {\n          return reply.send({ success: true, data: { id: this.lastID.toString() } })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows: any[]) => {\n        if (err) {\n          console.error('Database error:', err)\n          return reply.status(500).send({ success: false, error: 'Database error' })\n        } else {\n          return reply.send({ \n            success: true, \n            products: rows.map(row => ({\n              id: row.id.toString(),\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity\n            }))\n          })\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    \n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM products WHERE id = ?', [product_id], (err, row: any) => {\n        if (err) {\n          console.error('Database error:', err)\n          return reply.status(500).send({ success: false, error: 'Database error' })\n        } else if (!row) {\n          return reply.send({ success: false, error: 'Product not found' })\n        } else {\n          return reply.send({ \n            success: true, \n            product: {\n              id: row.id.toString(),\n              name: row.name,\n              price: row.price,\n              image: row.image,\n              description: row.description,\n              quantity: row.quantity\n            }\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    padding: 1rem 2rem;\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-header h1 {\n    text-align: center;\n    font-size: 2rem;\n    font-weight: 700;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n}\n\n.header-logo {\n    color: white;\n    text-decoration: none;\n    transition: opacity 0.3s ease;\n}\n\n.header-logo:hover {\n    opacity: 0.8;\n}\n\n.main-content {\n    flex: 1;\n    padding: 2rem;\n    margin-top: 80px;\n    margin-bottom: 60px;\n    min-height: calc(100vh - 140px);\n    display: flex;\n    flex-direction: column;\n    justify-content: center;\n    align-items: center;\n}\n\n.main-content h1 {\n    text-align: center;\n    color: #333;\n    font-size: 2.5rem;\n    margin-bottom: 2rem;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);\n}\n\n.not-found-container {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n    text-align: center;\n    max-width: 600px;\n    padding: 2rem;\n}\n\n.not-found-container h1 {\n    color: #e74c3c;\n    font-size: 2rem;\n    margin-bottom: 1rem;\n    line-height: 1.4;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);\n    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n}\n\n.home-go-products-link {\n    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 600;\n    border-radius: 50px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n    margin-top: 2rem;\n}\n\n.home-go-products-link:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);\n    background: linear-gradient(135deg, #218838 0%, #1db584 100%);\n}\n\n.home-go-products-link:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);\n}\n\n.product-list {\n    display: grid;\n    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));\n    gap: 2rem;\n    padding: 2rem 0;\n    width: 100%;\n    max-width: 1200px;\n}\n\n.product-card {\n    background: white;\n    border-radius: 15px;\n    padding: 1.5rem;\n    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);\n    transition: all 0.3s ease;\n    border: 1px solid rgba(0, 0, 0, 0.05);\n    overflow: hidden;\n    cursor: pointer;\n}\n\n.product-card:hover {\n    transform: translateY(-5px);\n    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);\n}\n\n.product-image {\n    width: 100%;\n    height: 200px;\n    object-fit: cover;\n    border-radius: 10px;\n    margin-bottom: 1rem;\n}\n\n.product-name {\n    font-size: 1.2rem;\n    font-weight: 600;\n    color: #333;\n    margin-bottom: 0.5rem;\n    text-align: center;\n    line-height: 1.3;\n}\n\n.product-price {\n    font-size: 1.4rem;\n    font-weight: bold;\n    color: #28a745;\n    text-align: center;\n    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);\n    padding: 0.5rem;\n    border-radius: 10px;\n    border: 2px solid #28a745;\n    margin-bottom: 1rem;\n}\n\n.product-quantity {\n    font-size: 1.1rem;\n    color: #6c757d;\n    text-align: center;\n    background: linear-gradient(135deg, #e9ecef 0%, #dee2e6 100%);\n    padding: 0.5rem;\n    border-radius: 8px;\n    margin-bottom: 1rem;\n    border: 1px solid #adb5bd;\n}\n\n.product-description {\n    font-size: 1rem;\n    color: #495057;\n    line-height: 1.6;\n    text-align: justify;\n    background: #f8f9fa;\n    padding: 1rem;\n    border-radius: 10px;\n    border-left: 4px solid #667eea;\n}\n\n.product-detail {\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    width: 100%;\n    max-width: 800px;\n    margin: 0 auto;\n}\n\n.product-detail .product-card {\n    width: 100%;\n    max-width: 600px;\n    padding: 2rem;\n    cursor: default;\n}\n\n.product-detail .product-image {\n    height: 400px;\n    margin-bottom: 2rem;\n}\n\n.product-detail .product-name {\n    font-size: 2rem;\n    margin-bottom: 1rem;\n}\n\n.product-detail .product-price {\n    font-size: 2rem;\n    margin-bottom: 1.5rem;\n}\n\n.product-detail .product-quantity {\n    font-size: 1.2rem;\n    margin-bottom: 1.5rem;\n}\n\n.product-detail .product-description {\n    font-size: 1.1rem;\n    margin-bottom: 2rem;\n}\n\n.product-not-found {\n    text-align: center;\n    color: #e74c3c;\n    font-size: 1.5rem;\n    margin: 2rem 0;\n    padding: 2rem;\n    background: white;\n    border-radius: 15px;\n    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);\n    max-width: 600px;\n}\n\n.login-form {\n    background: white;\n    border-radius: 20px;\n    padding: 3rem 2.5rem;\n    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);\n    max-width: 450px;\n    width: 100%;\n    margin: 2rem auto;\n    border: 1px solid rgba(102, 126, 234, 0.1);\n    backdrop-filter: blur(10px);\n}\n\n.login-form h1 {\n    color: #333;\n    font-size: 2rem;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-weight: 700;\n}\n\n.form-group {\n    margin-bottom: 1.5rem;\n    position: relative;\n}\n\n.form-group label {\n    display: block;\n    color: #555;\n    font-size: 1rem;\n    font-weight: 600;\n    margin-bottom: 0.5rem;\n    text-transform: uppercase;\n    letter-spacing: 0.5px;\n}\n\n.username, .password {\n    width: 100%;\n    padding: 1rem 1.5rem;\n    border: 2px solid #e9ecef;\n    border-radius: 12px;\n    font-size: 1rem;\n    font-family: inherit;\n    transition: all 0.3s ease;\n    background: #f8f9fa;\n    color: #495057;\n}\n\n.username:focus, .password:focus {\n    outline: none;\n    border-color: #667eea;\n    background: white;\n    box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);\n    transform: translateY(-1px);\n}\n\n.username::placeholder, .password::placeholder {\n    color: #adb5bd;\n    font-style: italic;\n}\n\n.login-btn {\n    width: 100%;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 1.2rem 2rem;\n    font-size: 1.1rem;\n    font-weight: 700;\n    border-radius: 12px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n    text-transform: uppercase;\n    letter-spacing: 1px;\n    margin-top: 1rem;\n}\n\n.login-btn:hover {\n    transform: translateY(-2px);\n    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);\n    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);\n}\n\n.login-btn:active {\n    transform: translateY(0);\n    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);\n}\n\n.login-btn:disabled {\n    background: #6c757d;\n    cursor: not-allowed;\n    transform: none;\n    box-shadow: none;\n}\n\n.login-error {\n    background: linear-gradient(135deg, #f8d7da 0%, #f5c6cb 100%);\n    color: #721c24;\n    padding: 1rem 1.5rem;\n    border-radius: 10px;\n    margin-top: 1rem;\n    text-align: center;\n    font-weight: 600;\n    border: 1px solid #f1aeb5;\n    animation: shake 0.5s ease-in-out;\n}\n\n@keyframes shake {\n    0%, 100% { transform: translateX(0); }\n    25% { transform: translateX(-5px); }\n    75% { transform: translateX(5px); }\n}\n\n.login-success {\n    background: linear-gradient(135deg, #d4edda 0%, #c3e6cb 100%);\n    color: #155724;\n    padding: 1rem 1.5rem;\n    border-radius: 10px;\n    margin-top: 1rem;\n    text-align: center;\n    font-weight: 600;\n    border: 1px solid #b8daff;\n}\n\n.site-footer {\n    background: linear-gradient(135deg, #434343 0%, #000000 100%);\n    color: white;\n    text-align: center;\n    padding: 1rem;\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    z-index: 1000;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    font-size: 0.9rem;\n    font-weight: 500;\n}\n\n@media (max-width: 768px) {\n    .site-header h1 {\n        font-size: 1.5rem;\n    }\n    \n    .main-content {\n        margin-top: 70px;\n        margin-bottom: 50px;\n        padding: 1rem;\n    }\n    \n    .main-content h1 {\n        font-size: 2rem;\n    }\n\n    .not-found-container h1 {\n        font-size: 1.5rem;\n    }\n\n    .not-found-go-to-home {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n\n    .home-go-products-link {\n        font-size: 1rem;\n        padding: 0.8rem 1.5rem;\n    }\n\n    .product-list {\n        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));\n        gap: 1.5rem;\n        padding: 1rem 0;\n    }\n\n    .product-card {\n        padding: 1rem;\n    }\n\n    .product-image {\n        height: 150px;\n    }\n\n    .product-name {\n        font-size: 1.1rem;\n    }\n\n    .product-price {\n        font-size: 1.2rem;\n    }\n\n    .product-detail .product-image {\n        height: 250px;\n    }\n\n    .product-detail .product-name {\n        font-size: 1.5rem;\n    }\n\n    .product-detail .product-price {\n        font-size: 1.5rem;\n    }\n\n    .product-detail .product-quantity {\n        font-size: 1rem;\n    }\n\n    .product-detail .product-description {\n        font-size: 1rem;\n    }\n\n    .product-not-found {\n        font-size: 1.2rem;\n        margin: 1rem;\n        padding: 1.5rem;\n    }\n\n    .login-form {\n        padding: 2rem 1.5rem;\n        margin: 1rem;\n        max-width: 100%;\n    }\n\n    .login-form h1 {\n        font-size: 1.8rem;\n    }\n\n    .username, .password {\n        padding: 0.9rem 1.2rem;\n        font-size: 0.95rem;\n    }\n\n    .login-btn {\n        padding: 1rem 1.5rem;\n        font-size: 1rem;\n    }\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n\n## Features\n\n1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2. Header has class 'site-header' and footer has class 'site-footer'\n3. Layout is implemented using views/layout.ejs\n4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space\n5. Beautiful CSS styling in public/css/style.css\n6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content",
    "views/404.ejs": "<div class=\"not-found-container\">\n    <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n    <button class=\"not-found-go-to-home\" onclick=\"window.location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<% if (user) { %>\n    <h1>Hello <%= user.username %>!</h1>\n<% } else { %>\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n<% } %>\n<button class=\"home-go-products-link\" onclick=\"window.location.href='/products'\">Browse Products</button>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title><%= title || 'Shopping Mart' %></title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">\n        <h1><a href=\"/\" class=\"header-logo\">🛍️ WebBench Shopping Mart</a></h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<div class=\"login-form\">\n    <h1>💡 Please Login First</h1>\n    <form id=\"loginForm\">\n        <div class=\"form-group\">\n            <label for=\"username\">Username</label>\n            <input type=\"text\" class=\"username\" id=\"username\" name=\"username\" placeholder=\"Enter your username\" required>\n        </div>\n        <div class=\"form-group\">\n            <label for=\"password\">Password</label>\n            <input type=\"password\" class=\"password\" id=\"password\" name=\"password\" placeholder=\"Enter your password\" required>\n        </div>\n        <button type=\"submit\" class=\"login-btn\">Login</button>\n    </form>\n    <div id=\"loginMessage\"></div>\n</div>\n\n<script>\ndocument.getElementById('loginForm').addEventListener('submit', async function(e) {\n    e.preventDefault();\n    \n    const username = document.getElementById('username').value;\n    const password = document.getElementById('password').value;\n    const messageDiv = document.getElementById('loginMessage');\n    const loginBtn = document.querySelector('.login-btn');\n    \n    loginBtn.disabled = true;\n    loginBtn.textContent = 'Logging in...';\n    \n    try {\n        const response = await fetch('/api/auth', {\n            method: 'POST',\n            headers: {\n                'Content-Type': 'application/json'\n            },\n            body: JSON.stringify({ username, password })\n        });\n        \n        const data = await response.json();\n        \n        if (data.success) {\n            messageDiv.innerHTML = '<div class=\"login-success\">Login successful! Redirecting...</div>';\n            setTimeout(() => {\n                window.location.href = '/';\n            }, 1000);\n        } else {\n            messageDiv.innerHTML = '<div class=\"login-error\">Login Failed</div>';\n            loginBtn.disabled = false;\n            loginBtn.textContent = 'Login';\n        }\n    } catch (error) {\n        console.error('Error:', error);\n        messageDiv.innerHTML = '<div class=\"login-error\">Login Failed</div>';\n        loginBtn.disabled = false;\n        loginBtn.textContent = 'Login';\n    }\n});\n</script>",
    "views/product-detail.ejs": "<div class=\"product-detail\" id=\"productDetail\">\n    <!-- Product detail will be loaded here dynamically -->\n</div>\n\n<script>\nasync function loadProductDetail() {\n    try {\n        const productId = '<%= product_id %>';\n        const response = await fetch(`/api/products/${productId}`);\n        const data = await response.json();\n        \n        const productDetail = document.getElementById('productDetail');\n        \n        if (data.success) {\n            const product = data.product;\n            \n            productDetail.innerHTML = `\n                <div class=\"product-card\">\n                    <img class=\"product-image\" src=\"${product.image}\" alt=\"${product.name}\"/>\n                    <div class=\"product-name\">${product.name}</div>\n                    <div class=\"product-price\">$${product.price}</div>\n                    <div class=\"product-quantity\">Quantity: ${product.quantity}</div>\n                    <div class=\"product-description\">${product.description}</div>\n                </div>\n            `;\n        } else {\n            productDetail.innerHTML = `\n                <div class=\"product-not-found\">\n                    Product Not Found\n                </div>\n            `;\n        }\n    } catch (error) {\n        console.error('Error loading product detail:', error);\n        const productDetail = document.getElementById('productDetail');\n        productDetail.innerHTML = `\n            <div class=\"product-not-found\">\n                Product Not Found\n            </div>\n        `;\n    }\n}\n\n// Load product detail when page loads\ndocument.addEventListener('DOMContentLoaded', loadProductDetail);\n</script>",
    "views/products.ejs": "<h1>🛍️ Our Products</h1>\n<div class=\"product-list\" id=\"productList\">\n    <!-- Products will be loaded here dynamically -->\n</div>\n\n<script>\nasync function loadProducts() {\n    try {\n        const response = await fetch('/api/products');\n        const data = await response.json();\n        \n        if (data.success) {\n            const productList = document.getElementById('productList');\n            productList.innerHTML = '';\n            \n            data.products.forEach(product => {\n                const productCard = document.createElement('div');\n                productCard.className = 'product-card';\n                productCard.id = `product_card_${product.id}`;\n                \n                productCard.innerHTML = `\n                    <img class=\"product-image\" src=\"${product.image}\" alt=\"${product.name}\"/>\n                    <div class=\"product-name\">${product.name}</div>\n                    <div class=\"product-price\">$${product.price}</div>\n                `;\n                \n                productCard.addEventListener('click', () => {\n                    window.location.href = `/products/${product.id}`;\n                });\n                \n                productList.appendChild(productCard);\n            });\n        }\n    } catch (error) {\n        console.error('Error loading products:', error);\n    }\n}\n\n// Load products when page loads\ndocument.addEventListener('DOMContentLoaded', loadProducts);\n</script>"
  },
  "type": "normal",
  "task": "1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)\n2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message\n3) The username in home page should be rendered in Server Side\n4) Create CSS to beautify UI\n",
  "error": "> @web-bench/fastify@0.0.1 test\n> npx @web-bench/test-util 8\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 28 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:28:1 › Successful login redirects to home page ───────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('h1:has-text(\"Hello user\")').first()\n    Expected: visible\n    Timeout: 10000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 10000ms\n      - waiting for locator('h1:has-text(\"Hello user\")').first()\n      36 |   // Check redirect and welcome message\n      37 |   await expect(page).toHaveURL('/')\n    > 38 |   await expect(page.locator('h1:has-text(\"Hello user\")').first()).toBeVisible()\n         |                                                                   ^\n      39 | })\n      40 |\n      41 | test('Failed login shows error message', async ({ page }) => {\n        at ./task-8.spec.js:38:67\n    Error Context: test-results/task-8-Successful-login-redirects-to-home-page-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-8.spec.js:28:1 › Successful login redirects to home page ────────────────\n  27 passed (17.2s)"
}
```
        
        
*Response (9741 outputTokens):*


```

sqlite
_test.sqlite
    Mac OS X            	   2  �     �                                    ATTR      �   �                     �     com.apple.provenance  �o���~�                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            This resource fork intentionally left blank                                                                                                                                                                                                                            ��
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

fastify.setNotFoundHandler(async (request, reply) => {
  return reply.view('404.ejs', { title: '404 - Page Not Found - Shopping Mart' })
})

const start = async () => {
  try {
    const port = parseInt(process.env.PORT || '3005', 10)
    const host = '0.0.0.0'
    await fastify.listen({ port, host })
    console.log(`App listening: http://localhost:${port}`)
  } catch (err) {
    fastify.log.error(err)
    process.exit(1)
  }
}

start()
```
  
  

```ts
libs/db.ts
import sqlite3 from 'sqlite3'
import fs from 'fs'
import path from 'path'

const dbPath = process.env.DB_HOST || path.join(__dirname, '../_test.sqlite')

export const db = new sqlite3.Database(dbPath, (err) => {
  if (err) {
    console.error('Error opening database:', err.message)
  } else {
    console.log('Connected to SQLite database.')
    
    // Read and execute setup SQL
    const setupSql = fs.readFileSync(path.join(__dirname, 'setup.sql'), 'utf8')
    db.exec(setupSql, (err) => {
      if (err) {
        console.error('Error executing setup SQL:', err.message)
      } else {
        console.log('Database setup completed.')
      }
    })
  }
})
```
  
  

```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    price INTEGER NOT NULL,
    image TEXT NOT NULL,
    description TEXT NOT NULL,
    quantity INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    role TEXT NOT NULL,
    coin INTEGER NOT NULL
);

INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);
INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);
```
  
  

```ts
plugins/auth.ts
import fp from 'fastify-plugin'
import { SignJWT, jwtVerify } from 'jose'
import { db } from '../libs/db'

const secret = new TextEncoder().encode('WEBBENCH-SECRET')

export default fp(async function (fastify, opts) {
  fastify.post('/api/auth', async (request, reply) => {
    const { username, password } = request.body as {
      username: string
      password: string
    }

    if (!username || !password) {
      return reply.status(401).send({ success: false, error: 'Invalid credentials' })
    }

    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row: any) => {
        if (err) {
          console.error('Database error:', err)
          return reply.status(500).send({ success: false, error: 'Database error' })
        } else if (!row) {
          return reply.status(401).send({ success: false, error: 'Invalid credentials' })
        } else {
          try {
            const jwt = await new SignJWT({ username: row.username, role: row.role })
              .setProtectedHeader({ alg: 'HS256' })
              .setIssuedAt()
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', jwt, {
              httpOnly: true,
              secure: false,
              sameSite: 'strict',
              maxAge: 3600
            })

            return reply.send({ success: true })
          } catch (error) {
            console.error('JWT error:', error)
            return reply.status(500).send({ success: false, error: 'Authentication error' })
          }
        }
      })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN

    if (!token) {
      return reply.status(401).send({ error: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {
          if (err) {
            console.error('Database error:', err)
            return reply.status(500).send({ error: 'Database error' })
          } else if (!row) {
            return reply.status(401).send({ error: 'User not found' })
          } else {
            return reply.send({
              username: row.username,
              role: row.role,
              coin: row.coin
            })
          }
        })
      })
    } catch (error) {
      console.error('JWT verification error:', error)
      return reply.status(401).send({ error: 'Invalid token' })
    }
  })
})
```
  
  

```ts
plugins/home.ts
import fp from 'fastify-plugin'
import { jwtVerify } from 'jose'
import { db } from '../libs/db'

const secret = new TextEncoder().encode('WEBBENCH-SECRET')

export default fp(async function (fastify, opts) {
  fastify.get('/', async (request, reply) => {
    const token = request.cookies.TOKEN

    if (!token) {
      return reply.view('home.ejs', { 
        title: 'Home - Shopping Mart',
        user: null
      })
    }

    try {
      const { payload } = await jwtVerify(token, secret)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {
          if (err || !row) {
            return reply.view('home.ejs', { 
              title: 'Home - Shopping Mart',
              user: null
            })
          } else {
            return reply.view('home.ejs', { 
              title: 'Home - Shopping Mart',
              user: { username: row.username }
            })
          }
        })
      })
    } catch (error) {
      return reply.view('home.ejs', { 
        title: 'Home - Shopping Mart',
        user: null
      })
    }
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login.ejs', { title: 'Login - Shopping Mart' })
  })

  fastify.get('/products', async (request, reply) => {
    return reply.view('products.ejs', { title: 'Products - Shopping Mart' })
  })

  fastify.get('/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    return reply.view('product-detail.ejs', { 
      title: 'Product Detail - Shopping Mart',
      product_id 
    })
  })
})
```
  
  

```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { db } from '../libs/db'

export default fp(async function (fastify, opts) {
  fastify.post('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body as {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }

    return new Promise((resolve, reject) => {
      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')
      stmt.run([name, price, image, description, quantity], function(err) {
        if (err) {
          console.error('Database error:', err)
          return reply.status(500).send({ success: false, error: 'Database error' })
        } else {
          return reply.send({ success: true, data: { id: this.lastID.toString() } })
        }
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT * FROM products', [], (err, rows: any[]) => {
        if (err) {
          console.error('Database error:', err)
          return reply.status(500).send({ success: false, error: 'Database error' })
        } else {
          return reply.send({ 
            success: true, 
            products: rows.map(row => ({
              id: row.id.toString(),
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity
            }))
          })
        }
      })
    })
  })

  fastify.get('/api/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    
    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM products WHERE id = ?', [product_id], (err, row: any) => {
        if (err) {
          console.error('Database error:', err)
          return reply.status(500).send({ success: false, error: 'Database error' })
        } else if (!row) {
          return reply.send({ success: false, error: 'Product not found' })
        } else {
          return reply.send({ 
            success: true, 
            product: {
              id: row.id.toString(),
              name: row.name,
              price: row.price,
              image: row.image,
              description: row.description,
              quantity: row.quantity
            }
          })
        }
      })
    })
  })
})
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
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 1rem 2rem;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.site-header h1 {
    text-align: center;
    font-size: 2rem;
    font-weight: 700;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.header-logo {
    color: white;
    text-decoration: none;
    transition: opacity 0.3s ease;
}

.header-logo:hover {
    opacity: 0.8;
}

.main-content {
    flex: 1;
    padding: 2rem;
    margin-top: 80px;
    margin-bottom: 60px;
    min-height: calc(100vh - 140px);
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
}

.main-content h1 {
    text-align: center;
    color: #333;
    font-size: 2.5rem;
    margin-bottom: 2rem;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
}

.not-found-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
    text-align: center;
    max-width: 600px;
    padding: 2rem;
}

.not-found-container h1 {
    color: #e74c3c;
    font-size: 2rem;
    margin-bottom: 1rem;
    line-height: 1.4;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
}

.not-found-go-to-home:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
}

.home-go-products-link {
    background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.1rem;
    font-weight: 600;
    border-radius: 50px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
    margin-top: 2rem;
}

.home-go-products-link:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);
    background: linear-gradient(135deg, #218838 0%, #1db584 100%);
}

.home-go-products-link:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
}

.product-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 2rem;
    padding: 2rem 0;
    width: 100%;
    max-width: 1200px;
}

.product-card {
    background: white;
    border-radius: 15px;
    padding: 1.5rem;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    border: 1px solid rgba(0, 0, 0, 0.05);
    overflow: hidden;
    cursor: pointer;
}

.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 1rem;
}

.product-name {
    font-size: 1.2rem;
    font-weight: 600;
    color: #333;
    margin-bottom: 0.5rem;
    text-align: center;
    line-height: 1.3;
}

.product-price {
    font-size: 1.4rem;
    font-weight: bold;
    color: #28a745;
    text-align: center;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    padding: 0.5rem;
    border-radius: 10px;
    border: 2px solid #28a745;
    margin-bottom: 1rem;
}

.product-quantity {
    font-size: 1.1rem;
    color: #6c757d;
    text-align: center;
    background: linear-gradient(135deg, #e9ecef 0%, #dee2e6 100%);
    padding: 0.5rem;
    border-radius: 8px;
    margin-bottom: 1rem;
    border: 1px solid #adb5bd;
}

.product-description {
    font-size: 1rem;
    color: #495057;
    line-height: 1.6;
    text-align: justify;
    background: #f8f9fa;
    padding: 1rem;
    border-radius: 10px;
    border-left: 4px solid #667eea;
}

.product-detail {
    display: flex;
    flex-direction: column;
    align-items: center;
    width: 100%;
    max-width: 800px;
    margin: 0 auto;
}

.product-detail .product-card {
    width: 100%;
    max-width: 600px;
    padding: 2rem;
    cursor: default;
}

.product-detail .product-image {
    height: 400px;
    margin-bottom: 2rem;
}

.product-detail .product-name {
    font-size: 2rem;
    margin-bottom: 1rem;
}

.product-detail .product-price {
    font-size: 2rem;
    margin-bottom: 1.5rem;
}

.product-detail .product-quantity {
    font-size: 1.2rem;
    margin-bottom: 1.5rem;
}

.product-detail .product-description {
    font-size: 1.1rem;
    margin-bottom: 2rem;
}

.product-not-found {
    text-align: center;
    color: #e74c3c;
    font-size: 1.5rem;
    margin: 2rem 0;
    padding: 2rem;
    background: white;
    border-radius: 15px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    max-width: 600px;
}

.login-form {
    background: white;
    border-radius: 20px;
    padding: 3rem 2.5rem;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);
    max-width: 450px;
    width: 100%;
    margin: 2rem auto;
    border: 1px solid rgba(102, 126, 234, 0.1);
    backdrop-filter: blur(10px);
}

.login-form h1 {
    color: #333;
    font-size: 2rem;
    margin-bottom: 2rem;
    text-align: center;
    font-weight: 700;
}

.form-group {
    margin-bottom: 1.5rem;
    position: relative;
}

.form-group label {
    display: block;
    color: #555;
    font-size: 1rem;
    font-weight: 600;
    margin-bottom: 0.5rem;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.username, .password {
    width: 100%;
    padding: 1rem 1.5rem;
    border: 2px solid #e9ecef;
    border-radius: 12px;
    font-size: 1rem;
    font-family: inherit;
    transition: all 0.3s ease;
    background: #f8f9fa;
    color: #495057;
}

.username:focus, .password:focus {
    outline: none;
    border-color: #667eea;
    background: white;
    box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    transform: translateY(-1px);
}

.username::placeholder, .password::placeholder {
    color: #adb5bd;
    font-style: italic;
}

.login-btn {
    width: 100%;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 1.2rem 2rem;
    font-size: 1.1rem;
    font-weight: 700;
    border-radius: 12px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    text-transform: uppercase;
    letter-spacing: 1px;
    margin-top: 1rem;
}

.login-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
}

.login-btn:active {
    transform: translateY(0);
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
}

.login-btn:disabled {
    background: #6c757d;
    cursor: not-allowed;
    transform: none;
    box-shadow: none;
}

.login-error {
    background: linear-gradient(135deg, #f8d7da 0%, #f5c6cb 100%);
    color: #721c24;
    padding: 1rem 1.5rem;
    border-radius: 10px;
    margin-top: 1rem;
    text-align: center;
    font-weight: 600;
    border: 1px solid #f1aeb5;
    animation: shake 0.5s ease-in-out;
}

@keyframes shake {
    0%, 100% { transform: translateX(0); }
    25% { transform: translateX(-5px); }
    75% { transform: translateX(5px); }
}

.login-success {
    background: linear-gradient(135deg, #d4edda 0%, #c3e6cb 100%);
    color: #155724;
    padding: 1rem 1.5rem;
    border-radius: 10px;
    margin-top: 1rem;
    text-align: center;
    font-weight: 600;
    border: 1px solid #b8daff;
}

.site-footer {
    background: linear-gradient(135deg, #434343 0%, #000000 100%);
    color: white;
    text-align: center;
    padding: 1rem;
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 1000;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    font-size: 0.9rem;
    font-weight: 500;
}

@media (max-width: 768px) {
    .site-header h1 {
        font-size: 1.5rem;
    }
    
    .main-content {
        margin-top: 70px;
        margin-bottom: 50px;
        padding: 1rem;
    }
    
    .main-content h1 {
        font-size: 2rem;
    }

    .not-found-container h1 {
        font-size: 1.5rem;
    }

    .not-found-go-to-home {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }

    .home-go-products-link {
        font-size: 1rem;
        padding: 0.8rem 1.5rem;
    }

    .product-list {
        grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        gap: 1.5rem;
        padding: 1rem 0;
    }

    .product-card {
        padding: 1rem;
    }

    .product-image {
        height: 150px;
    }

    .product-name {
        font-size: 1.1rem;
    }

    .product-price {
        font-size: 1.2rem;
    }

    .product-detail .product-image {
        height: 250px;
    }

    .product-detail .product-name {
        font-size: 1.5rem;
    }

    .product-detail .product-price {
        font-size: 1.5rem;
    }

    .product-detail .product-quantity {
        font-size: 1rem;
    }

    .product-detail .product-description {
        font-size: 1rem;
    }

    .product-not-found {
        font-size: 1.2rem;
        margin: 1rem;
        padding: 1.5rem;
    }

    .login-form {
        padding: 2rem 1.5rem;
        margin: 1rem;
        max-width: 100%;
    }

    .login-form h1 {
        font-size: 1.8rem;
    }

    .username, .password {
        padding: 0.9rem 1.2rem;
        font-size: 0.95rem;
    }

    .login-btn {
        padding: 1rem 1.5rem;
        font-size: 1rem;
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

1. Every page in this app will have an appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'
2. Header has class 'site-header' and footer has class 'site-footer'
3. Layout is implemented using views/layout.ejs
4. Header is fixed at the page top; footer is fixed at the page bottom; main content occupies the remaining space
5. Beautiful CSS styling in public/css/style.css
6. Layout configuration uses @fastify/view plugin, and in layout.ejs, <%- body %> renders the page content
```
  
  

```ejs
views/404.ejs
<div class="not-found-container">
    <h1>Oops! Looks like you have wandered off the beaten path.</h1>
    <button class="not-found-go-to-home" onclick="window.location.href='/'">Go Home</button>
</div>
```
  
  

```ejs
views/home.ejs
<% if (user) { %>
    <h1>Hello <%= user.username %>!</h1>
<% } else { %>
    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
<% } %>
<button class="home-go-products-link" onclick="window.location.href='/products'">Browse Products</button>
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
        <h1><a href="/" class="header-logo">🛍️ WebBench Shopping Mart</a></h1>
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
<div class="login-form">
    <h1>💡 Please Login First</h1>
    <form id="loginForm">
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" class="username" id="username" name="username" placeholder="Enter your username" required>
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" class="password" id="password" name="password" placeholder="Enter your password" required>
        </div>
        <button type="submit" class="login-btn">Login</button>
    </form>
    <div id="loginMessage"></div>
</div>

<script>
document.getElementById('loginForm').addEventListener('submit', async function(e) {
    e.preventDefault();
    
    const username = document.getElementById('username').value;
    const password = document.getElementById('password').value;
    const messageDiv = document.getElementById('loginMessage');
    const loginBtn = document.querySelector('.login-btn');
    
    loginBtn.disabled = true;
    loginBtn.textContent = 'Logging in...';
    
    try {
        const response = await fetch('/api/auth', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({ username, password })
        });
        
        const data = await response.json();
        
        if (data.success) {
            messageDiv.innerHTML = '<div class="login-success">Login successful! Redirecting...</div>';
            setTimeout(() => {
                window.location.href = '/';
            }, 1000);
        } else {
            messageDiv.innerHTML = '<div class="login-error">Login Failed</div>';
            loginBtn.disabled = false;
            loginBtn.textContent = 'Login';
        }
    } catch (error) {
        console.error('Error:', error);
        messageDiv.innerHTML = '<div class="login-error">Login Failed</div>';
        loginBtn.disabled = false;
        loginBtn.textContent = 'Login';
    }
});
</script>
```
  
  

```ejs
views/product-detail.ejs
<div class="product-detail" id="productDetail">
    <!-- Product detail will be loaded here dynamically -->
</div>

<script>
async function loadProductDetail() {
    try {
        const productId = '<%= product_id %>';
        const response = await fetch(`/api/products/${productId}`);
        const data = await response.json();
        
        const productDetail = document.getElementById('productDetail');
        
        if (data.success) {
            const product = data.product;
            
            productDetail.innerHTML = `
                <div class="product-card">
                    <img class="product-image" src="${product.image}" alt="${product.name}"/>
                    <div class="product-name">${product.name}</div>
                    <div class="product-price">$${product.price}</div>
                    <div class="product-quantity">Quantity: ${product.quantity}</div>
                    <div class="product-description">${product.description}</div>
                </div>
            `;
        } else {
            productDetail.innerHTML = `
                <div class="product-not-found">
                    Product Not Found
                </div>
            `;
        }
    } catch (error) {
        console.error('Error loading product detail:', error);
        const productDetail = document.getElementById('productDetail');
        productDetail.innerHTML = `
            <div class="product-not-found">
                Product Not Found
            </div>
        `;
    }
}

// Load product detail when page loads
document.addEventListener('DOMContentLoaded', loadProductDetail);
</script>
```
  
  

```ejs
views/products.ejs
<h1>🛍️ Our Products</h1>
<div class="product-list" id="productList">
    <!-- Products will be loaded here dynamically -->
</div>

<script>
async function loadProducts() {
    try {
        const response = await fetch('/api/products');
        const data = await response.json();
        
        if (data.success) {
            const productList = document.getElementById('productList');
            productList.innerHTML = '';
            
            data.products.forEach(product => {
                const productCard = document.createElement('div');
                productCard.className = 'product-card';
                productCard.id = `product_card_${product.id}`;
                
                productCard.innerHTML = `
                    <img class="product-image" src="${product.image}" alt="${product.name}"/>
                    <div class="product-name">${product.name}</div>
                    <div class="product-price">$${product.price}</div>
                `;
                
                productCard.addEventListener('click', () => {
                    window.location.href = `/products/${product.id}`;
                });
                
                productList.appendChild(productCard);
            });
        }
    } catch (error) {
        console.error('Error loading products:', error);
    }
}

// Load products when page loads
document.addEventListener('DOMContentLoaded', loadProducts);
</script>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify@0.0.1 test
> npx @web-bench/test-util 8
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 28 tests using 9 workers
  1) [chromium] › test/task-8.spec.js:28:1 › Successful login redirects to home page ───────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('h1:has-text("Hello user")').first()
    Expected: visible
    Timeout: 10000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 10000ms
      - waiting for locator('h1:has-text("Hello user")').first()
      36 |   // Check redirect and welcome message
      37 |   await expect(page).toHaveURL('/')
    > 38 |   await expect(page.locator('h1:has-text("Hello user")').first()).toBeVisible()
         |                                                                   ^
      39 | })
      40 |
      41 | test('Failed login shows error message', async ({ page }) => {
        at ./task-8.spec.js:38:67
    Error Context: test-results/task-8-Successful-login-redirects-to-home-page-chromium/error-context.md
  1 failed
    [chromium] › test/task-8.spec.js:28:1 › Successful login redirects to home page ────────────────
  27 passed (1.3m)


			  
			  
