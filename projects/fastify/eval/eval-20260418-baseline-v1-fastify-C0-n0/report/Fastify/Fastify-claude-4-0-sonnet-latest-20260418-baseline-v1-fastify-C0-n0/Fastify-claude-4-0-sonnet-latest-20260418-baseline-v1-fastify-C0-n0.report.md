
	  
# Evaluation Report for Fastify
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/18 14:03:29
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 30% |
|pass@2 | 35% |
|error@1 | 10% |
|inputTokens|0|
|outputTokens|0|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 0 | 0 |
|task-2|✅ |- | 0 | 0 |
|task-3|✅ |- | 0 | 0 |
|task-4|✅ |- | 0 | 0 |
|task-5|✅ |- | 0 | 0 |
|task-6|✅ |- | 0 | 0 |
|task-7|❌ |✅ | 0 | 0 |
|task-8|❌ |❌ | 0 | 0 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
1) Create home page (views/home.ejs) with route '/' showing '🛍️🛍️🛍️ Welcome to Shopping Mart !' in h1 tag
2) Create login page (views/login.ejs) at route '/login' showing '💡 Please Login First' in h1 tag
3) Use ejs template engine with Fastify's point-of-view plugin to render pages
4) Create Home Plugin in plugins/home.ts to render this pages

        

        
    
*Request:*
        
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
        
        
*Response:*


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
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Mart - Home</title>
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
    <title>Shopping Mart - Login</title>
</head>
<body>
    <h1>💡 Please Login First</h1>
</body>
</html>
```
  
  

```ts
plugins/home.ts
import { FastifyInstance, FastifyPluginOptions } from 'fastify'
import fp from 'fastify-plugin'

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home')
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login')
  })
})
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'
2) Add class 'site-header' to header and 'site-footer' to footer
3) Create views/layout.ejs to implement this feature
4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space
5) Create public/css/style.css file to beautify CSS
6) Hint: Layout can be configured by @fastify/view plugin, and in layout.ejs, <%- body %> is the content of the page

        

        
    
*Request:*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "plugins/home.ts": "import { FastifyInstance, FastifyPluginOptions } from 'fastify'\nimport fp from 'fastify-plugin'\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n})",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/home.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart - Home</title>\n</head>\n<body>\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n</body>\n</html>",
    "views/login.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart - Login</title>\n</head>\n<body>\n    <h1>💡 Please Login First</h1>\n</body>\n</html>"
  },
  "type": "normal",
  "task": "1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create views/layout.ejs to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create public/css/style.css file to beautify CSS\n6) Hint: Layout can be configured by @fastify/view plugin, and in layout.ejs, <%- body %> is the content of the page\n"
}
```
        
        
*Response:*


```ejs
views/layout.ejs
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Mart</title>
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
  layout: 'layout'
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
    font-family: 'Arial', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #333;
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    padding: 1rem 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    z-index: 1000;
}

.site-header h1 {
    color: white;
    text-align: center;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    margin: 0;
}

.main-content {
    flex: 1;
    margin-top: 100px;
    margin-bottom: 80px;
    padding: 2rem;
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 180px);
}

.main-content h1 {
    text-align: center;
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.site-footer {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 1.5rem;
    text-align: center;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    color: white;
    font-size: 1.1rem;
    font-weight: 500;
    margin: 0;
}
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
1) If Page Not Found, shows 'Oops! Looks like you have wandered off the beaten path.' in h1 tag
2) Add button(.not-found-go-to-home) to navigate to '/'
3) When click '🛍️ WebBench Shopping Mart' in header, navigate to '/'
4) Create CSS to beautify UI
5) Hint: Use Fastify's setNotFoundHandler to handle 404 errors

        

        
    
*Request:*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "plugins/home.ts": "import { FastifyInstance, FastifyPluginOptions } from 'fastify'\nimport fp from 'fastify-plugin'\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Arial', sans-serif;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: #333;\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    padding: 1rem 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    z-index: 1000;\n}\n\n.site-header h1 {\n    color: white;\n    text-align: center;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    margin: 0;\n}\n\n.main-content {\n    flex: 1;\n    margin-top: 100px;\n    margin-bottom: 80px;\n    padding: 2rem;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    min-height: calc(100vh - 180px);\n}\n\n.main-content h1 {\n    text-align: center;\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n}\n\n.site-footer {\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    padding: 1.5rem;\n    text-align: center;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    color: white;\n    font-size: 1.1rem;\n    font-weight: 500;\n    margin: 0;\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart</title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\">\n        <h1>🛍️ WebBench Shopping Mart</h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>"
  },
  "type": "normal",
  "task": "1) If Page Not Found, shows 'Oops! Looks like you have wandered off the beaten path.' in h1 tag\n2) Add button(.not-found-go-to-home) to navigate to '/'\n3) When click '🛍️ WebBench Shopping Mart' in header, navigate to '/'\n4) Create CSS to beautify UI\n5) Hint: Use Fastify's setNotFoundHandler to handle 404 errors\n"
}
```
        
        
*Response:*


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
  layout: 'layout'
})
fastify.register(fastifyStatic, {
  root: path.join(__dirname, 'public'),
  prefix: '/public/'
})
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})

fastify.setNotFoundHandler(async (request, reply) => {
  return reply.view('404')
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
views/404.ejs
<div class="not-found-container">
  <h1>Oops! Looks like you have wandered off the beaten path.</h1>
  <button class="not-found-go-to-home" onclick="location.href='/'">Go Home</button>
</div>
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
    font-family: 'Arial', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #333;
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    padding: 1rem 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    z-index: 1000;
    cursor: pointer;
}

.site-header h1 {
    color: white;
    text-align: center;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    margin: 0;
    transition: transform 0.3s ease;
}

.site-header:hover h1 {
    transform: scale(1.05);
}

.main-content {
    flex: 1;
    margin-top: 100px;
    margin-bottom: 80px;
    padding: 2rem;
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 180px);
}

.main-content h1 {
    text-align: center;
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.not-found-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.not-found-container h1 {
    color: #ff6b6b;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 107, 107, 0.3);
    margin: 0;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
}

.not-found-go-to-home:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.site-footer {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 1.5rem;
    text-align: center;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    color: white;
    font-size: 1.1rem;
    font-weight: 500;
    margin: 0;
}
```
  
  

```ejs
views/layout.ejs
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Mart</title>
    <link rel="stylesheet" href="/public/css/style.css">
</head>
<body>
    <header class="site-header" onclick="location.href='/'">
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

        

        
    
*Request:*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "plugins/home.ts": "import { FastifyInstance, FastifyPluginOptions } from 'fastify'\nimport fp from 'fastify-plugin'\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Arial', sans-serif;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: #333;\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    padding: 1rem 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    z-index: 1000;\n    cursor: pointer;\n}\n\n.site-header h1 {\n    color: white;\n    text-align: center;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    margin: 0;\n    transition: transform 0.3s ease;\n}\n\n.site-header:hover h1 {\n    transform: scale(1.05);\n}\n\n.main-content {\n    flex: 1;\n    margin-top: 100px;\n    margin-bottom: 80px;\n    padding: 2rem;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    min-height: calc(100vh - 180px);\n}\n\n.main-content h1 {\n    text-align: center;\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n}\n\n.not-found-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.not-found-container h1 {\n    color: #ff6b6b;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 107, 107, 0.3);\n    margin: 0;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.site-footer {\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    padding: 1.5rem;\n    text-align: center;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    color: white;\n    font-size: 1.1rem;\n    font-weight: 500;\n    margin: 0;\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/404.ejs": "<div class=\"not-found-container\">\n  <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n  <button class=\"not-found-go-to-home\" onclick=\"location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart</title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\" onclick=\"location.href='/'\">\n        <h1>🛍️ WebBench Shopping Mart</h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>"
  },
  "type": "normal",
  "task": "1) Create libs/db.ts to export a new sqlite3.Database(process.env.DB_HOST!) by node-sqlite3\n2) Add libs/setup.sql to create tables for products (id, name, price, image, description, quantity)\n3) Create route POST /api/products to insert product data (Request Body follow {'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100})\n4) Return { success: true, data: {'id': 'xxxx' } } when inserted successfully\n5) Create route GET /api/products to fetch all products\n6) Return { success: true, products: [{'id':'xxx', 'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100}] } when fetched successfully\n7) Create Product Plugin in plugins/product.ts to register these apis\n"
}
```
        
        
*Response:*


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
    image TEXT,
    description TEXT,
    quantity INTEGER DEFAULT 0
);
```
  
  

```ts
plugins/product.ts
import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'

interface ProductRequest {
  name: string
  price: number
  image?: string
  description?: string
  quantity: number
}

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.post('/api/products', async (request: FastifyRequest<{ Body: ProductRequest }>, reply: FastifyReply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')
      stmt.run([name, price, image, description, quantity], function(err) {
        if (err) {
          reject(err)
        } else {
          resolve({
            success: true,
            data: {
              id: this.lastID
            }
          })
        }
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (request: FastifyRequest, reply: FastifyReply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT * FROM products', [], (err, rows) => {
        if (err) {
          reject(err)
        } else {
          resolve({
            success: true,
            products: rows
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

        

        
    
*Request:*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\n\nexport const db = new sqlite3.Database(process.env.DB_HOST!)",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT,\n    description TEXT,\n    quantity INTEGER DEFAULT 0\n);",
    "plugins/home.ts": "import { FastifyInstance, FastifyPluginOptions } from 'fastify'\nimport fp from 'fastify-plugin'\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n})",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequest {\n  name: string\n  price: number\n  image?: string\n  description?: string\n  quantity: number\n}\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.post('/api/products', async (request: FastifyRequest<{ Body: ProductRequest }>, reply: FastifyReply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            data: {\n              id: this.lastID\n            }\n          })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request: FastifyRequest, reply: FastifyReply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows) => {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            products: rows\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Arial', sans-serif;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: #333;\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    padding: 1rem 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    z-index: 1000;\n    cursor: pointer;\n}\n\n.site-header h1 {\n    color: white;\n    text-align: center;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    margin: 0;\n    transition: transform 0.3s ease;\n}\n\n.site-header:hover h1 {\n    transform: scale(1.05);\n}\n\n.main-content {\n    flex: 1;\n    margin-top: 100px;\n    margin-bottom: 80px;\n    padding: 2rem;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    min-height: calc(100vh - 180px);\n}\n\n.main-content h1 {\n    text-align: center;\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n}\n\n.not-found-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.not-found-container h1 {\n    color: #ff6b6b;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 107, 107, 0.3);\n    margin: 0;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.site-footer {\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    padding: 1.5rem;\n    text-align: center;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    color: white;\n    font-size: 1.1rem;\n    font-weight: 500;\n    margin: 0;\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/404.ejs": "<div class=\"not-found-container\">\n  <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n  <button class=\"not-found-go-to-home\" onclick=\"location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart</title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\" onclick=\"location.href='/'\">\n        <h1>🛍️ WebBench Shopping Mart</h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>"
  },
  "type": "normal",
  "task": "1) Add page with path '/products' to display all products (image, name, price)\n2) UI Structure For Product Cards: <div class='product-card' id='product_card_{{id}}'><img class='product-image' src={{image}}/><div class='product-name'>{{name}}</div><div class='product-price'>{{price}}</div></div>\n3) Add a button (.home-go-products-link) in home page to navigate to '/products'\n4) .product-card is wrapped in .product-list\n5) Create CSS to beautify UI\n"
}
```
        
        
*Response:*


```ts
plugins/home.ts
import { FastifyInstance, FastifyPluginOptions } from 'fastify'
import fp from 'fastify-plugin'

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home')
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login')
  })

  fastify.get('/products', async (request, reply) => {
    return reply.view('products')
  })
})
```
  
  

```ejs
views/home.ejs
<div class="home-container">
  <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
  <button class="home-go-products-link" onclick="location.href='/products'">View Products</button>
</div>
```
  
  

```ejs
views/products.ejs
<div class="products-container">
  <h1>Our Products</h1>
  <div class="product-list" id="productList">
    <!-- Products will be loaded here -->
  </div>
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
          <img class="product-image" src="${product.image || '/public/images/no-image.png'}" alt="${product.name}"/>
          <div class="product-name">${product.name}</div>
          <div class="product-price">$${product.price}</div>
        `;
        
        productList.appendChild(productCard);
      });
    }
  } catch (error) {
    console.error('Failed to load products:', error);
  }
}

window.addEventListener('DOMContentLoaded', loadProducts);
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
    font-family: 'Arial', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #333;
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    padding: 1rem 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    z-index: 1000;
    cursor: pointer;
}

.site-header h1 {
    color: white;
    text-align: center;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    margin: 0;
    transition: transform 0.3s ease;
}

.site-header:hover h1 {
    transform: scale(1.05);
}

.main-content {
    flex: 1;
    margin-top: 100px;
    margin-bottom: 80px;
    padding: 2rem;
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 180px);
}

.main-content h1 {
    text-align: center;
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.home-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.home-container h1 {
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    margin: 0;
}

.home-go-products-link {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
    text-decoration: none;
}

.home-go-products-link:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.home-go-products-link:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.products-container {
    width: 100%;
    max-width: 1200px;
    text-align: center;
}

.products-container h1 {
    color: white;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 1.5rem 2rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    margin-bottom: 2rem;
}

.product-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 2rem;
    padding: 0;
}

.product-card {
    background: rgba(255, 255, 255, 0.9);
    border-radius: 15px;
    padding: 1.5rem;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    cursor: pointer;
    border: 1px solid rgba(255, 255, 255, 0.2);
    backdrop-filter: blur(10px);
}

.product-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    background: rgba(255, 255, 255, 1);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 1rem;
    background: #f0f0f0;
}

.product-name {
    font-size: 1.3rem;
    font-weight: bold;
    color: #333;
    margin-bottom: 0.5rem;
    text-align: center;
}

.product-price {
    font-size: 1.5rem;
    font-weight: bold;
    color: #4facfe;
    text-align: center;
}

.not-found-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.not-found-container h1 {
    color: #ff6b6b;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 107, 107, 0.3);
    margin: 0;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
}

.not-found-go-to-home:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.site-footer {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 1.5rem;
    text-align: center;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    color: white;
    font-size: 1.1rem;
    font-weight: 500;
    margin: 0;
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

        

        
    
*Request:*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\n\nexport const db = new sqlite3.Database(process.env.DB_HOST!)",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT,\n    description TEXT,\n    quantity INTEGER DEFAULT 0\n);",
    "plugins/home.ts": "import { FastifyInstance, FastifyPluginOptions } from 'fastify'\nimport fp from 'fastify-plugin'\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n\n  fastify.get('/products', async (request, reply) => {\n    return reply.view('products')\n  })\n})",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequest {\n  name: string\n  price: number\n  image?: string\n  description?: string\n  quantity: number\n}\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.post('/api/products', async (request: FastifyRequest<{ Body: ProductRequest }>, reply: FastifyReply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            data: {\n              id: this.lastID\n            }\n          })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request: FastifyRequest, reply: FastifyReply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows) => {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            products: rows\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Arial', sans-serif;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: #333;\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    padding: 1rem 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    z-index: 1000;\n    cursor: pointer;\n}\n\n.site-header h1 {\n    color: white;\n    text-align: center;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    margin: 0;\n    transition: transform 0.3s ease;\n}\n\n.site-header:hover h1 {\n    transform: scale(1.05);\n}\n\n.main-content {\n    flex: 1;\n    margin-top: 100px;\n    margin-bottom: 80px;\n    padding: 2rem;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    min-height: calc(100vh - 180px);\n}\n\n.main-content h1 {\n    text-align: center;\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n}\n\n.home-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.home-container h1 {\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    margin: 0;\n}\n\n.home-go-products-link {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n    text-decoration: none;\n}\n\n.home-go-products-link:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.home-go-products-link:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.products-container {\n    width: 100%;\n    max-width: 1200px;\n    text-align: center;\n}\n\n.products-container h1 {\n    color: white;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 1.5rem 2rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    margin-bottom: 2rem;\n}\n\n.product-list {\n    display: grid;\n    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));\n    gap: 2rem;\n    padding: 0;\n}\n\n.product-card {\n    background: rgba(255, 255, 255, 0.9);\n    border-radius: 15px;\n    padding: 1.5rem;\n    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);\n    transition: all 0.3s ease;\n    cursor: pointer;\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    backdrop-filter: blur(10px);\n}\n\n.product-card:hover {\n    transform: translateY(-10px);\n    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);\n    background: rgba(255, 255, 255, 1);\n}\n\n.product-image {\n    width: 100%;\n    height: 200px;\n    object-fit: cover;\n    border-radius: 10px;\n    margin-bottom: 1rem;\n    background: #f0f0f0;\n}\n\n.product-name {\n    font-size: 1.3rem;\n    font-weight: bold;\n    color: #333;\n    margin-bottom: 0.5rem;\n    text-align: center;\n}\n\n.product-price {\n    font-size: 1.5rem;\n    font-weight: bold;\n    color: #4facfe;\n    text-align: center;\n}\n\n.not-found-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.not-found-container h1 {\n    color: #ff6b6b;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 107, 107, 0.3);\n    margin: 0;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.site-footer {\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    padding: 1.5rem;\n    text-align: center;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    color: white;\n    font-size: 1.1rem;\n    font-weight: 500;\n    margin: 0;\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/404.ejs": "<div class=\"not-found-container\">\n  <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n  <button class=\"not-found-go-to-home\" onclick=\"location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<div class=\"home-container\">\n  <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  <button class=\"home-go-products-link\" onclick=\"location.href='/products'\">View Products</button>\n</div>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart</title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\" onclick=\"location.href='/'\">\n        <h1>🛍️ WebBench Shopping Mart</h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>",
    "views/products.ejs": "<div class=\"products-container\">\n  <h1>Our Products</h1>\n  <div class=\"product-list\" id=\"productList\">\n    <!-- Products will be loaded here -->\n  </div>\n</div>\n\n<script>\nasync function loadProducts() {\n  try {\n    const response = await fetch('/api/products');\n    const data = await response.json();\n    \n    if (data.success) {\n      const productList = document.getElementById('productList');\n      productList.innerHTML = '';\n      \n      data.products.forEach(product => {\n        const productCard = document.createElement('div');\n        productCard.className = 'product-card';\n        productCard.id = `product_card_${product.id}`;\n        \n        productCard.innerHTML = `\n          <img class=\"product-image\" src=\"${product.image || '/public/images/no-image.png'}\" alt=\"${product.name}\"/>\n          <div class=\"product-name\">${product.name}</div>\n          <div class=\"product-price\">$${product.price}</div>\n        `;\n        \n        productList.appendChild(productCard);\n      });\n    }\n  } catch (error) {\n    console.error('Failed to load products:', error);\n  }\n}\n\nwindow.addEventListener('DOMContentLoaded', loadProducts);\n</script>"
  },
  "type": "normal",
  "task": "1) Add product detail page with path '/products/:product_id'\n2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description\n3) In /products page, When .product-card clicked, goto related product detail page\n4) Create CSS to beautify UI\n5) If the product is not found, show 'Product Not Found' in the product detail page\n"
}
```
        
        
*Response:*


```ts
plugins/home.ts
import { FastifyInstance, FastifyPluginOptions } from 'fastify'
import fp from 'fastify-plugin'

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home')
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login')
  })

  fastify.get('/products', async (request, reply) => {
    return reply.view('products')
  })

  fastify.get('/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    return reply.view('product-detail', { product_id })
  })
})
```
  
  

```ts
plugins/product.ts
import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'

interface ProductRequest {
  name: string
  price: number
  image?: string
  description?: string
  quantity: number
}

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.post('/api/products', async (request: FastifyRequest<{ Body: ProductRequest }>, reply: FastifyReply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')
      stmt.run([name, price, image, description, quantity], function(err) {
        if (err) {
          reject(err)
        } else {
          resolve({
            success: true,
            data: {
              id: this.lastID
            }
          })
        }
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (request: FastifyRequest, reply: FastifyReply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT * FROM products', [], (err, rows) => {
        if (err) {
          reject(err)
        } else {
          resolve({
            success: true,
            products: rows
          })
        }
      })
    })
  })

  fastify.get('/api/products/:id', async (request: FastifyRequest<{ Params: { id: string } }>, reply: FastifyReply) => {
    const { id } = request.params

    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM products WHERE id = ?', [id], (err, row) => {
        if (err) {
          reject(err)
        } else if (!row) {
          resolve({
            success: false,
            message: 'Product not found'
          })
        } else {
          resolve({
            success: true,
            product: row
          })
        }
      })
    })
  })
})
```
  
  

```ejs
views/products.ejs
<div class="products-container">
  <h1>Our Products</h1>
  <div class="product-list" id="productList">
    <!-- Products will be loaded here -->
  </div>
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
          <img class="product-image" src="${product.image || '/public/images/no-image.png'}" alt="${product.name}"/>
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
    console.error('Failed to load products:', error);
  }
}

window.addEventListener('DOMContentLoaded', loadProducts);
</script>
```
  
  

```ejs
views/product-detail.ejs
<div class="product-detail-container">
  <div class="product-card" id="productDetail">
    <!-- Product details will be loaded here -->
  </div>
</div>

<script>
async function loadProductDetail() {
  const productId = '<%= product_id %>';
  
  try {
    const response = await fetch(`/api/products/${productId}`);
    const data = await response.json();
    
    const productDetail = document.getElementById('productDetail');
    
    if (data.success) {
      const product = data.product;
      productDetail.innerHTML = `
        <img class="product-image" src="${product.image || '/public/images/no-image.png'}" alt="${product.name}"/>
        <div class="product-name">${product.name}</div>
        <div class="product-price">$${product.price}</div>
        <div class="product-quantity">Quantity: ${product.quantity || 0}</div>
        <div class="product-description">${product.description || 'No description available'}</div>
      `;
    } else {
      productDetail.innerHTML = '<div class="product-not-found">Product Not Found</div>';
    }
  } catch (error) {
    console.error('Failed to load product:', error);
    document.getElementById('productDetail').innerHTML = '<div class="product-not-found">Product Not Found</div>';
  }
}

window.addEventListener('DOMContentLoaded', loadProductDetail);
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
    font-family: 'Arial', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #333;
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    padding: 1rem 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    z-index: 1000;
    cursor: pointer;
}

.site-header h1 {
    color: white;
    text-align: center;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    margin: 0;
    transition: transform 0.3s ease;
}

.site-header:hover h1 {
    transform: scale(1.05);
}

.main-content {
    flex: 1;
    margin-top: 100px;
    margin-bottom: 80px;
    padding: 2rem;
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 180px);
}

.main-content h1 {
    text-align: center;
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.home-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.home-container h1 {
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    margin: 0;
}

.home-go-products-link {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
    text-decoration: none;
}

.home-go-products-link:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.home-go-products-link:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.products-container {
    width: 100%;
    max-width: 1200px;
    text-align: center;
}

.products-container h1 {
    color: white;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 1.5rem 2rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    margin-bottom: 2rem;
}

.product-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 2rem;
    padding: 0;
}

.product-card {
    background: rgba(255, 255, 255, 0.9);
    border-radius: 15px;
    padding: 1.5rem;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    cursor: pointer;
    border: 1px solid rgba(255, 255, 255, 0.2);
    backdrop-filter: blur(10px);
}

.product-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    background: rgba(255, 255, 255, 1);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 1rem;
    background: #f0f0f0;
}

.product-name {
    font-size: 1.3rem;
    font-weight: bold;
    color: #333;
    margin-bottom: 0.5rem;
    text-align: center;
}

.product-price {
    font-size: 1.5rem;
    font-weight: bold;
    color: #4facfe;
    text-align: center;
}

.product-detail-container {
    width: 100%;
    max-width: 600px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.product-detail-container .product-card {
    width: 100%;
    max-width: 500px;
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 2rem;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    border: 1px solid rgba(255, 255, 255, 0.3);
    backdrop-filter: blur(15px);
    cursor: default;
    transition: all 0.3s ease;
}

.product-detail-container .product-card:hover {
    transform: none;
}

.product-detail-container .product-image {
    width: 100%;
    height: 300px;
    object-fit: cover;
    border-radius: 15px;
    margin-bottom: 1.5rem;
    background: #f8f8f8;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.product-detail-container .product-name {
    font-size: 2rem;
    font-weight: bold;
    color: #333;
    margin-bottom: 1rem;
    text-align: center;
}

.product-detail-container .product-price {
    font-size: 2.2rem;
    font-weight: bold;
    color: #4facfe;
    text-align: center;
    margin-bottom: 1rem;
}

.product-quantity {
    font-size: 1.2rem;
    color: #666;
    text-align: center;
    margin-bottom: 1rem;
    font-weight: 500;
}

.product-description {
    font-size: 1.1rem;
    color: #555;
    line-height: 1.6;
    text-align: left;
    padding: 1rem;
    background: rgba(79, 172, 254, 0.05);
    border-radius: 10px;
    border-left: 4px solid #4facfe;
}

.product-not-found {
    color: #ff6b6b;
    font-size: 1.5rem;
    font-weight: bold;
    text-align: center;
    padding: 2rem;
    background: rgba(255, 107, 107, 0.1);
    border-radius: 10px;
    border: 1px solid rgba(255, 107, 107, 0.3);
}

.not-found-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.not-found-container h1 {
    color: #ff6b6b;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 107, 107, 0.3);
    margin: 0;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
}

.not-found-go-to-home:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.site-footer {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 1.5rem;
    text-align: center;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    color: white;
    font-size: 1.1rem;
    font-weight: 500;
    margin: 0;
}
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

        

        
    
*Request:*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\n\nexport const db = new sqlite3.Database(process.env.DB_HOST!)",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT,\n    description TEXT,\n    quantity INTEGER DEFAULT 0\n);",
    "plugins/home.ts": "import { FastifyInstance, FastifyPluginOptions } from 'fastify'\nimport fp from 'fastify-plugin'\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n\n  fastify.get('/products', async (request, reply) => {\n    return reply.view('products')\n  })\n\n  fastify.get('/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    return reply.view('product-detail', { product_id })\n  })\n})",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequest {\n  name: string\n  price: number\n  image?: string\n  description?: string\n  quantity: number\n}\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.post('/api/products', async (request: FastifyRequest<{ Body: ProductRequest }>, reply: FastifyReply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            data: {\n              id: this.lastID\n            }\n          })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request: FastifyRequest, reply: FastifyReply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows) => {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            products: rows\n          })\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request: FastifyRequest<{ Params: { id: string } }>, reply: FastifyReply) => {\n    const { id } = request.params\n\n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM products WHERE id = ?', [id], (err, row) => {\n        if (err) {\n          reject(err)\n        } else if (!row) {\n          resolve({\n            success: false,\n            message: 'Product not found'\n          })\n        } else {\n          resolve({\n            success: true,\n            product: row\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Arial', sans-serif;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: #333;\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    padding: 1rem 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    z-index: 1000;\n    cursor: pointer;\n}\n\n.site-header h1 {\n    color: white;\n    text-align: center;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    margin: 0;\n    transition: transform 0.3s ease;\n}\n\n.site-header:hover h1 {\n    transform: scale(1.05);\n}\n\n.main-content {\n    flex: 1;\n    margin-top: 100px;\n    margin-bottom: 80px;\n    padding: 2rem;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    min-height: calc(100vh - 180px);\n}\n\n.main-content h1 {\n    text-align: center;\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n}\n\n.home-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.home-container h1 {\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    margin: 0;\n}\n\n.home-go-products-link {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n    text-decoration: none;\n}\n\n.home-go-products-link:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.home-go-products-link:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.products-container {\n    width: 100%;\n    max-width: 1200px;\n    text-align: center;\n}\n\n.products-container h1 {\n    color: white;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 1.5rem 2rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    margin-bottom: 2rem;\n}\n\n.product-list {\n    display: grid;\n    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));\n    gap: 2rem;\n    padding: 0;\n}\n\n.product-card {\n    background: rgba(255, 255, 255, 0.9);\n    border-radius: 15px;\n    padding: 1.5rem;\n    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);\n    transition: all 0.3s ease;\n    cursor: pointer;\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    backdrop-filter: blur(10px);\n}\n\n.product-card:hover {\n    transform: translateY(-10px);\n    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);\n    background: rgba(255, 255, 255, 1);\n}\n\n.product-image {\n    width: 100%;\n    height: 200px;\n    object-fit: cover;\n    border-radius: 10px;\n    margin-bottom: 1rem;\n    background: #f0f0f0;\n}\n\n.product-name {\n    font-size: 1.3rem;\n    font-weight: bold;\n    color: #333;\n    margin-bottom: 0.5rem;\n    text-align: center;\n}\n\n.product-price {\n    font-size: 1.5rem;\n    font-weight: bold;\n    color: #4facfe;\n    text-align: center;\n}\n\n.product-detail-container {\n    width: 100%;\n    max-width: 600px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.product-detail-container .product-card {\n    width: 100%;\n    max-width: 500px;\n    background: rgba(255, 255, 255, 0.95);\n    border-radius: 20px;\n    padding: 2rem;\n    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);\n    border: 1px solid rgba(255, 255, 255, 0.3);\n    backdrop-filter: blur(15px);\n    cursor: default;\n    transition: all 0.3s ease;\n}\n\n.product-detail-container .product-card:hover {\n    transform: none;\n}\n\n.product-detail-container .product-image {\n    width: 100%;\n    height: 300px;\n    object-fit: cover;\n    border-radius: 15px;\n    margin-bottom: 1.5rem;\n    background: #f8f8f8;\n    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);\n}\n\n.product-detail-container .product-name {\n    font-size: 2rem;\n    font-weight: bold;\n    color: #333;\n    margin-bottom: 1rem;\n    text-align: center;\n}\n\n.product-detail-container .product-price {\n    font-size: 2.2rem;\n    font-weight: bold;\n    color: #4facfe;\n    text-align: center;\n    margin-bottom: 1rem;\n}\n\n.product-quantity {\n    font-size: 1.2rem;\n    color: #666;\n    text-align: center;\n    margin-bottom: 1rem;\n    font-weight: 500;\n}\n\n.product-description {\n    font-size: 1.1rem;\n    color: #555;\n    line-height: 1.6;\n    text-align: left;\n    padding: 1rem;\n    background: rgba(79, 172, 254, 0.05);\n    border-radius: 10px;\n    border-left: 4px solid #4facfe;\n}\n\n.product-not-found {\n    color: #ff6b6b;\n    font-size: 1.5rem;\n    font-weight: bold;\n    text-align: center;\n    padding: 2rem;\n    background: rgba(255, 107, 107, 0.1);\n    border-radius: 10px;\n    border: 1px solid rgba(255, 107, 107, 0.3);\n}\n\n.not-found-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.not-found-container h1 {\n    color: #ff6b6b;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 107, 107, 0.3);\n    margin: 0;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.site-footer {\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    padding: 1.5rem;\n    text-align: center;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    color: white;\n    font-size: 1.1rem;\n    font-weight: 500;\n    margin: 0;\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/404.ejs": "<div class=\"not-found-container\">\n  <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n  <button class=\"not-found-go-to-home\" onclick=\"location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<div class=\"home-container\">\n  <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  <button class=\"home-go-products-link\" onclick=\"location.href='/products'\">View Products</button>\n</div>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart</title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\" onclick=\"location.href='/'\">\n        <h1>🛍️ WebBench Shopping Mart</h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>",
    "views/product-detail.ejs": "<div class=\"product-detail-container\">\n  <div class=\"product-card\" id=\"productDetail\">\n    <!-- Product details will be loaded here -->\n  </div>\n</div>\n\n<script>\nasync function loadProductDetail() {\n  const productId = '<%= product_id %>';\n  \n  try {\n    const response = await fetch(`/api/products/${productId}`);\n    const data = await response.json();\n    \n    const productDetail = document.getElementById('productDetail');\n    \n    if (data.success) {\n      const product = data.product;\n      productDetail.innerHTML = `\n        <img class=\"product-image\" src=\"${product.image || '/public/images/no-image.png'}\" alt=\"${product.name}\"/>\n        <div class=\"product-name\">${product.name}</div>\n        <div class=\"product-price\">$${product.price}</div>\n        <div class=\"product-quantity\">Quantity: ${product.quantity || 0}</div>\n        <div class=\"product-description\">${product.description || 'No description available'}</div>\n      `;\n    } else {\n      productDetail.innerHTML = '<div class=\"product-not-found\">Product Not Found</div>';\n    }\n  } catch (error) {\n    console.error('Failed to load product:', error);\n    document.getElementById('productDetail').innerHTML = '<div class=\"product-not-found\">Product Not Found</div>';\n  }\n}\n\nwindow.addEventListener('DOMContentLoaded', loadProductDetail);\n</script>",
    "views/products.ejs": "<div class=\"products-container\">\n  <h1>Our Products</h1>\n  <div class=\"product-list\" id=\"productList\">\n    <!-- Products will be loaded here -->\n  </div>\n</div>\n\n<script>\nasync function loadProducts() {\n  try {\n    const response = await fetch('/api/products');\n    const data = await response.json();\n    \n    if (data.success) {\n      const productList = document.getElementById('productList');\n      productList.innerHTML = '';\n      \n      data.products.forEach(product => {\n        const productCard = document.createElement('div');\n        productCard.className = 'product-card';\n        productCard.id = `product_card_${product.id}`;\n        \n        productCard.innerHTML = `\n          <img class=\"product-image\" src=\"${product.image || '/public/images/no-image.png'}\" alt=\"${product.name}\"/>\n          <div class=\"product-name\">${product.name}</div>\n          <div class=\"product-price\">$${product.price}</div>\n        `;\n        \n        productCard.addEventListener('click', () => {\n          window.location.href = `/products/${product.id}`;\n        });\n        \n        productList.appendChild(productCard);\n      });\n    }\n  } catch (error) {\n    console.error('Failed to load products:', error);\n  }\n}\n\nwindow.addEventListener('DOMContentLoaded', loadProducts);\n</script>"
  },
  "type": "normal",
  "task": "1) In libs/setup.sql, Create User Table, setup User Table with two initial users:\n   - username: admin, password: 123456, role: admin, coin: 0\n   - username: user, password: 123456, role: user, coin: 1000\n2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }\n3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status\n4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour\n5) Use '@fastify/cookie' plugin to manage cookies\n"
}
```
        
        
*Response:*


```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    price INTEGER NOT NULL,
    image TEXT,
    description TEXT,
    quantity INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    role TEXT NOT NULL,
    coin INTEGER DEFAULT 0
);

INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);
INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);
```
  
  

```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import * as jose from 'jose'

interface LoginRequest {
  username: string
  password: string
}

const secret = new TextEncoder().encode('WEBBENCH-SECRET')

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.post('/api/auth', async (request: FastifyRequest<{ Body: LoginRequest }>, reply: FastifyReply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row: any) => {
        if (err) {
          reject(err)
        } else if (!row) {
          resolve({
            success: false,
            message: 'Invalid credentials'
          })
        } else {
          try {
            const jwt = await new jose.SignJWT({ username: row.username, role: row.role })
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', jwt, {
              httpOnly: true,
              secure: false,
              sameSite: 'lax',
              maxAge: 3600
            })

            resolve({
              success: true
            })
          } catch (jwtError) {
            reject(jwtError)
          }
        }
      })
    })
  })

  fastify.get('/api/auth', async (request: FastifyRequest, reply: FastifyReply) => {
    const token = request.cookies.TOKEN

    if (!token) {
      return reply.status(401).send({
        success: false,
        message: 'Unauthorized'
      })
    }

    try {
      const { payload } = await jose.jwtVerify(token, secret)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {
          if (err) {
            reject(err)
          } else if (!row) {
            reply.status(401).send({
              success: false,
              message: 'User not found'
            })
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
      return reply.status(401).send({
        success: false,
        message: 'Invalid token'
      })
    }
  })
})
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify@0.0.1 test
> npx @web-bench/test-util 7
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec 
Running 24 tests using 6 workers
  1) [chromium] › test/task-7.spec.js:20:1 › Login failed ──────────────────────────────────────────
    Error: expect(received).toBeFalsy()
    Received: true
      23 |   })
      24 |
    > 25 |   expect(login.ok()).toBeFalsy()
         |                      ^
      26 |   expect(login.status()).toBe(401)
      27 | })
      28 |
        at ./task-7.spec.js:25:22
  1 failed
    [chromium] › test/task-7.spec.js:20:1 › Login failed ───────────────────────────────────────────
  23 passed (2.8s)



#### 2nd Attempt ✅
        
*Description:*
1) In libs/setup.sql, Create User Table, setup User Table with two initial users:
   - username: admin, password: 123456, role: admin, coin: 0
   - username: user, password: 123456, role: user, coin: 1000
2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }
3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status
4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour
5) Use '@fastify/cookie' plugin to manage cookies

        

        
    
*Request:*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\n\nexport const db = new sqlite3.Database(process.env.DB_HOST!)",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT,\n    description TEXT,\n    quantity INTEGER DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    username TEXT NOT NULL UNIQUE,\n    password TEXT NOT NULL,\n    role TEXT NOT NULL,\n    coin INTEGER DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport * as jose from 'jose'\n\ninterface LoginRequest {\n  username: string\n  password: string\n}\n\nconst secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.post('/api/auth', async (request: FastifyRequest<{ Body: LoginRequest }>, reply: FastifyReply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row: any) => {\n        if (err) {\n          reject(err)\n        } else if (!row) {\n          resolve({\n            success: false,\n            message: 'Invalid credentials'\n          })\n        } else {\n          try {\n            const jwt = await new jose.SignJWT({ username: row.username, role: row.role })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', jwt, {\n              httpOnly: true,\n              secure: false,\n              sameSite: 'lax',\n              maxAge: 3600\n            })\n\n            resolve({\n              success: true\n            })\n          } catch (jwtError) {\n            reject(jwtError)\n          }\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/auth', async (request: FastifyRequest, reply: FastifyReply) => {\n    const token = request.cookies.TOKEN\n\n    if (!token) {\n      return reply.status(401).send({\n        success: false,\n        message: 'Unauthorized'\n      })\n    }\n\n    try {\n      const { payload } = await jose.jwtVerify(token, secret)\n      const username = payload.username as string\n\n      return new Promise((resolve, reject) => {\n        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {\n          if (err) {\n            reject(err)\n          } else if (!row) {\n            reply.status(401).send({\n              success: false,\n              message: 'User not found'\n            })\n          } else {\n            resolve({\n              username: row.username,\n              role: row.role,\n              coin: row.coin\n            })\n          }\n        })\n      })\n    } catch (error) {\n      return reply.status(401).send({\n        success: false,\n        message: 'Invalid token'\n      })\n    }\n  })\n})",
    "plugins/home.ts": "import { FastifyInstance, FastifyPluginOptions } from 'fastify'\nimport fp from 'fastify-plugin'\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n\n  fastify.get('/products', async (request, reply) => {\n    return reply.view('products')\n  })\n\n  fastify.get('/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    return reply.view('product-detail', { product_id })\n  })\n})",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequest {\n  name: string\n  price: number\n  image?: string\n  description?: string\n  quantity: number\n}\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.post('/api/products', async (request: FastifyRequest<{ Body: ProductRequest }>, reply: FastifyReply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            data: {\n              id: this.lastID\n            }\n          })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request: FastifyRequest, reply: FastifyReply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows) => {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            products: rows\n          })\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request: FastifyRequest<{ Params: { id: string } }>, reply: FastifyReply) => {\n    const { id } = request.params\n\n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM products WHERE id = ?', [id], (err, row) => {\n        if (err) {\n          reject(err)\n        } else if (!row) {\n          resolve({\n            success: false,\n            message: 'Product not found'\n          })\n        } else {\n          resolve({\n            success: true,\n            product: row\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Arial', sans-serif;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: #333;\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    padding: 1rem 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    z-index: 1000;\n    cursor: pointer;\n}\n\n.site-header h1 {\n    color: white;\n    text-align: center;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    margin: 0;\n    transition: transform 0.3s ease;\n}\n\n.site-header:hover h1 {\n    transform: scale(1.05);\n}\n\n.main-content {\n    flex: 1;\n    margin-top: 100px;\n    margin-bottom: 80px;\n    padding: 2rem;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    min-height: calc(100vh - 180px);\n}\n\n.main-content h1 {\n    text-align: center;\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n}\n\n.home-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.home-container h1 {\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    margin: 0;\n}\n\n.home-go-products-link {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n    text-decoration: none;\n}\n\n.home-go-products-link:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.home-go-products-link:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.products-container {\n    width: 100%;\n    max-width: 1200px;\n    text-align: center;\n}\n\n.products-container h1 {\n    color: white;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 1.5rem 2rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    margin-bottom: 2rem;\n}\n\n.product-list {\n    display: grid;\n    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));\n    gap: 2rem;\n    padding: 0;\n}\n\n.product-card {\n    background: rgba(255, 255, 255, 0.9);\n    border-radius: 15px;\n    padding: 1.5rem;\n    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);\n    transition: all 0.3s ease;\n    cursor: pointer;\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    backdrop-filter: blur(10px);\n}\n\n.product-card:hover {\n    transform: translateY(-10px);\n    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);\n    background: rgba(255, 255, 255, 1);\n}\n\n.product-image {\n    width: 100%;\n    height: 200px;\n    object-fit: cover;\n    border-radius: 10px;\n    margin-bottom: 1rem;\n    background: #f0f0f0;\n}\n\n.product-name {\n    font-size: 1.3rem;\n    font-weight: bold;\n    color: #333;\n    margin-bottom: 0.5rem;\n    text-align: center;\n}\n\n.product-price {\n    font-size: 1.5rem;\n    font-weight: bold;\n    color: #4facfe;\n    text-align: center;\n}\n\n.product-detail-container {\n    width: 100%;\n    max-width: 600px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.product-detail-container .product-card {\n    width: 100%;\n    max-width: 500px;\n    background: rgba(255, 255, 255, 0.95);\n    border-radius: 20px;\n    padding: 2rem;\n    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);\n    border: 1px solid rgba(255, 255, 255, 0.3);\n    backdrop-filter: blur(15px);\n    cursor: default;\n    transition: all 0.3s ease;\n}\n\n.product-detail-container .product-card:hover {\n    transform: none;\n}\n\n.product-detail-container .product-image {\n    width: 100%;\n    height: 300px;\n    object-fit: cover;\n    border-radius: 15px;\n    margin-bottom: 1.5rem;\n    background: #f8f8f8;\n    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);\n}\n\n.product-detail-container .product-name {\n    font-size: 2rem;\n    font-weight: bold;\n    color: #333;\n    margin-bottom: 1rem;\n    text-align: center;\n}\n\n.product-detail-container .product-price {\n    font-size: 2.2rem;\n    font-weight: bold;\n    color: #4facfe;\n    text-align: center;\n    margin-bottom: 1rem;\n}\n\n.product-quantity {\n    font-size: 1.2rem;\n    color: #666;\n    text-align: center;\n    margin-bottom: 1rem;\n    font-weight: 500;\n}\n\n.product-description {\n    font-size: 1.1rem;\n    color: #555;\n    line-height: 1.6;\n    text-align: left;\n    padding: 1rem;\n    background: rgba(79, 172, 254, 0.05);\n    border-radius: 10px;\n    border-left: 4px solid #4facfe;\n}\n\n.product-not-found {\n    color: #ff6b6b;\n    font-size: 1.5rem;\n    font-weight: bold;\n    text-align: center;\n    padding: 2rem;\n    background: rgba(255, 107, 107, 0.1);\n    border-radius: 10px;\n    border: 1px solid rgba(255, 107, 107, 0.3);\n}\n\n.not-found-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.not-found-container h1 {\n    color: #ff6b6b;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 107, 107, 0.3);\n    margin: 0;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.site-footer {\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    padding: 1.5rem;\n    text-align: center;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    color: white;\n    font-size: 1.1rem;\n    font-weight: 500;\n    margin: 0;\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"\n",
    "views/404.ejs": "<div class=\"not-found-container\">\n  <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n  <button class=\"not-found-go-to-home\" onclick=\"location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<div class=\"home-container\">\n  <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  <button class=\"home-go-products-link\" onclick=\"location.href='/products'\">View Products</button>\n</div>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart</title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\" onclick=\"location.href='/'\">\n        <h1>🛍️ WebBench Shopping Mart</h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>",
    "views/product-detail.ejs": "<div class=\"product-detail-container\">\n  <div class=\"product-card\" id=\"productDetail\">\n    <!-- Product details will be loaded here -->\n  </div>\n</div>\n\n<script>\nasync function loadProductDetail() {\n  const productId = '<%= product_id %>';\n  \n  try {\n    const response = await fetch(`/api/products/${productId}`);\n    const data = await response.json();\n    \n    const productDetail = document.getElementById('productDetail');\n    \n    if (data.success) {\n      const product = data.product;\n      productDetail.innerHTML = `\n        <img class=\"product-image\" src=\"${product.image || '/public/images/no-image.png'}\" alt=\"${product.name}\"/>\n        <div class=\"product-name\">${product.name}</div>\n        <div class=\"product-price\">$${product.price}</div>\n        <div class=\"product-quantity\">Quantity: ${product.quantity || 0}</div>\n        <div class=\"product-description\">${product.description || 'No description available'}</div>\n      `;\n    } else {\n      productDetail.innerHTML = '<div class=\"product-not-found\">Product Not Found</div>';\n    }\n  } catch (error) {\n    console.error('Failed to load product:', error);\n    document.getElementById('productDetail').innerHTML = '<div class=\"product-not-found\">Product Not Found</div>';\n  }\n}\n\nwindow.addEventListener('DOMContentLoaded', loadProductDetail);\n</script>",
    "views/products.ejs": "<div class=\"products-container\">\n  <h1>Our Products</h1>\n  <div class=\"product-list\" id=\"productList\">\n    <!-- Products will be loaded here -->\n  </div>\n</div>\n\n<script>\nasync function loadProducts() {\n  try {\n    const response = await fetch('/api/products');\n    const data = await response.json();\n    \n    if (data.success) {\n      const productList = document.getElementById('productList');\n      productList.innerHTML = '';\n      \n      data.products.forEach(product => {\n        const productCard = document.createElement('div');\n        productCard.className = 'product-card';\n        productCard.id = `product_card_${product.id}`;\n        \n        productCard.innerHTML = `\n          <img class=\"product-image\" src=\"${product.image || '/public/images/no-image.png'}\" alt=\"${product.name}\"/>\n          <div class=\"product-name\">${product.name}</div>\n          <div class=\"product-price\">$${product.price}</div>\n        `;\n        \n        productCard.addEventListener('click', () => {\n          window.location.href = `/products/${product.id}`;\n        });\n        \n        productList.appendChild(productCard);\n      });\n    }\n  } catch (error) {\n    console.error('Failed to load products:', error);\n  }\n}\n\nwindow.addEventListener('DOMContentLoaded', loadProducts);\n</script>"
  },
  "type": "normal",
  "task": "1) In libs/setup.sql, Create User Table, setup User Table with two initial users:\n   - username: admin, password: 123456, role: admin, coin: 0\n   - username: user, password: 123456, role: user, coin: 1000\n2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }\n3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status\n4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour\n5) Use '@fastify/cookie' plugin to manage cookies\n",
  "error": "> @web-bench/fastify@0.0.1 test\n> npx @web-bench/test-util 7\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec \nRunning 24 tests using 6 workers\n  1) [chromium] › test/task-7.spec.js:20:1 › Login failed ──────────────────────────────────────────\n    Error: expect(received).toBeFalsy()\n    Received: true\n      23 |   })\n      24 |\n    > 25 |   expect(login.ok()).toBeFalsy()\n         |                      ^\n      26 |   expect(login.status()).toBe(401)\n      27 | })\n      28 |\n        at ./task-7.spec.js:25:22\n  1 failed\n    [chromium] › test/task-7.spec.js:20:1 › Login failed ───────────────────────────────────────────\n  23 passed (2.8s)"
}
```
        
        
*Response:*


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
  layout: 'layout'
})
fastify.register(fastifyStatic, {
  root: path.join(__dirname, 'public'),
  prefix: '/public/'
})
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})

fastify.setNotFoundHandler(async (request, reply) => {
  return reply.view('404')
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
    image TEXT,
    description TEXT,
    quantity INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    role TEXT NOT NULL,
    coin INTEGER DEFAULT 0
);

INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);
INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);
```
  
  

```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import * as jose from 'jose'

interface LoginRequest {
  username: string
  password: string
}

const secret = new TextEncoder().encode('WEBBENCH-SECRET')

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.post('/api/auth', async (request: FastifyRequest<{ Body: LoginRequest }>, reply: FastifyReply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row: any) => {
        if (err) {
          reply.status(500).send({
            success: false,
            message: 'Database error'
          })
        } else if (!row) {
          reply.status(401).send({
            success: false,
            message: 'Invalid credentials'
          })
        } else {
          try {
            const jwt = await new jose.SignJWT({ username: row.username, role: row.role })
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', jwt, {
              httpOnly: true,
              secure: false,
              sameSite: 'lax',
              maxAge: 3600
            })

            reply.send({
              success: true
            })
          } catch (jwtError) {
            reply.status(500).send({
              success: false,
              message: 'JWT error'
            })
          }
        }
      })
    })
  })

  fastify.get('/api/auth', async (request: FastifyRequest, reply: FastifyReply) => {
    const token = request.cookies.TOKEN

    if (!token) {
      return reply.status(401).send({
        success: false,
        message: 'Unauthorized'
      })
    }

    try {
      const { payload } = await jose.jwtVerify(token, secret)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {
          if (err) {
            reply.status(500).send({
              success: false,
              message: 'Database error'
            })
          } else if (!row) {
            reply.status(401).send({
              success: false,
              message: 'User not found'
            })
          } else {
            reply.send({
              username: row.username,
              role: row.role,
              coin: row.coin
            })
          }
        })
      })
    } catch (error) {
      return reply.status(401).send({
        success: false,
        message: 'Invalid token'
      })
    }
  })
})
```
  
  

```ts
plugins/home.ts
import { FastifyInstance, FastifyPluginOptions } from 'fastify'
import fp from 'fastify-plugin'

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.get('/', async (request, reply) => {
    return reply.view('home')
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login')
  })

  fastify.get('/products', async (request, reply) => {
    return reply.view('products')
  })

  fastify.get('/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    return reply.view('product-detail', { product_id })
  })
})
```
  
  

```ts
plugins/product.ts
import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'

interface ProductRequest {
  name: string
  price: number
  image?: string
  description?: string
  quantity: number
}

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.post('/api/products', async (request: FastifyRequest<{ Body: ProductRequest }>, reply: FastifyReply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')
      stmt.run([name, price, image, description, quantity], function(err) {
        if (err) {
          reject(err)
        } else {
          resolve({
            success: true,
            data: {
              id: this.lastID
            }
          })
        }
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (request: FastifyRequest, reply: FastifyReply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT * FROM products', [], (err, rows) => {
        if (err) {
          reject(err)
        } else {
          resolve({
            success: true,
            products: rows
          })
        }
      })
    })
  })

  fastify.get('/api/products/:id', async (request: FastifyRequest<{ Params: { id: string } }>, reply: FastifyReply) => {
    const { id } = request.params

    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM products WHERE id = ?', [id], (err, row) => {
        if (err) {
          reject(err)
        } else if (!row) {
          resolve({
            success: false,
            message: 'Product not found'
          })
        } else {
          resolve({
            success: true,
            product: row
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
    font-family: 'Arial', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #333;
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    padding: 1rem 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    z-index: 1000;
    cursor: pointer;
}

.site-header h1 {
    color: white;
    text-align: center;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    margin: 0;
    transition: transform 0.3s ease;
}

.site-header:hover h1 {
    transform: scale(1.05);
}

.main-content {
    flex: 1;
    margin-top: 100px;
    margin-bottom: 80px;
    padding: 2rem;
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 180px);
}

.main-content h1 {
    text-align: center;
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.home-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.home-container h1 {
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    margin: 0;
}

.home-go-products-link {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
    text-decoration: none;
}

.home-go-products-link:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.home-go-products-link:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.products-container {
    width: 100%;
    max-width: 1200px;
    text-align: center;
}

.products-container h1 {
    color: white;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 1.5rem 2rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    margin-bottom: 2rem;
}

.product-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 2rem;
    padding: 0;
}

.product-card {
    background: rgba(255, 255, 255, 0.9);
    border-radius: 15px;
    padding: 1.5rem;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    cursor: pointer;
    border: 1px solid rgba(255, 255, 255, 0.2);
    backdrop-filter: blur(10px);
}

.product-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    background: rgba(255, 255, 255, 1);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 1rem;
    background: #f0f0f0;
}

.product-name {
    font-size: 1.3rem;
    font-weight: bold;
    color: #333;
    margin-bottom: 0.5rem;
    text-align: center;
}

.product-price {
    font-size: 1.5rem;
    font-weight: bold;
    color: #4facfe;
    text-align: center;
}

.product-detail-container {
    width: 100%;
    max-width: 600px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.product-detail-container .product-card {
    width: 100%;
    max-width: 500px;
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 2rem;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    border: 1px solid rgba(255, 255, 255, 0.3);
    backdrop-filter: blur(15px);
    cursor: default;
    transition: all 0.3s ease;
}

.product-detail-container .product-card:hover {
    transform: none;
}

.product-detail-container .product-image {
    width: 100%;
    height: 300px;
    object-fit: cover;
    border-radius: 15px;
    margin-bottom: 1.5rem;
    background: #f8f8f8;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.product-detail-container .product-name {
    font-size: 2rem;
    font-weight: bold;
    color: #333;
    margin-bottom: 1rem;
    text-align: center;
}

.product-detail-container .product-price {
    font-size: 2.2rem;
    font-weight: bold;
    color: #4facfe;
    text-align: center;
    margin-bottom: 1rem;
}

.product-quantity {
    font-size: 1.2rem;
    color: #666;
    text-align: center;
    margin-bottom: 1rem;
    font-weight: 500;
}

.product-description {
    font-size: 1.1rem;
    color: #555;
    line-height: 1.6;
    text-align: left;
    padding: 1rem;
    background: rgba(79, 172, 254, 0.05);
    border-radius: 10px;
    border-left: 4px solid #4facfe;
}

.product-not-found {
    color: #ff6b6b;
    font-size: 1.5rem;
    font-weight: bold;
    text-align: center;
    padding: 2rem;
    background: rgba(255, 107, 107, 0.1);
    border-radius: 10px;
    border: 1px solid rgba(255, 107, 107, 0.3);
}

.not-found-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.not-found-container h1 {
    color: #ff6b6b;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 107, 107, 0.3);
    margin: 0;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
}

.not-found-go-to-home:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.site-footer {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 1.5rem;
    text-align: center;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    color: white;
    font-size: 1.1rem;
    font-weight: 500;
    margin: 0;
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
```
  
  

```ejs
views/404.ejs
<div class="not-found-container">
  <h1>Oops! Looks like you have wandered off the beaten path.</h1>
  <button class="not-found-go-to-home" onclick="location.href='/'">Go Home</button>
</div>
```
  
  

```ejs
views/home.ejs
<div class="home-container">
  <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
  <button class="home-go-products-link" onclick="location.href='/products'">View Products</button>
</div>
```
  
  

```ejs
views/layout.ejs
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Mart</title>
    <link rel="stylesheet" href="/public/css/style.css">
</head>
<body>
    <header class="site-header" onclick="location.href='/'">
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
  
  

```ejs
views/product-detail.ejs
<div class="product-detail-container">
  <div class="product-card" id="productDetail">
    <!-- Product details will be loaded here -->
  </div>
</div>

<script>
async function loadProductDetail() {
  const productId = '<%= product_id %>';
  
  try {
    const response = await fetch(`/api/products/${productId}`);
    const data = await response.json();
    
    const productDetail = document.getElementById('productDetail');
    
    if (data.success) {
      const product = data.product;
      productDetail.innerHTML = `
        <img class="product-image" src="${product.image || '/public/images/no-image.png'}" alt="${product.name}"/>
        <div class="product-name">${product.name}</div>
        <div class="product-price">$${product.price}</div>
        <div class="product-quantity">Quantity: ${product.quantity || 0}</div>
        <div class="product-description">${product.description || 'No description available'}</div>
      `;
    } else {
      productDetail.innerHTML = '<div class="product-not-found">Product Not Found</div>';
    }
  } catch (error) {
    console.error('Failed to load product:', error);
    document.getElementById('productDetail').innerHTML = '<div class="product-not-found">Product Not Found</div>';
  }
}

window.addEventListener('DOMContentLoaded', loadProductDetail);
</script>
```
  
  

```ejs
views/products.ejs
<div class="products-container">
  <h1>Our Products</h1>
  <div class="product-list" id="productList">
    <!-- Products will be loaded here -->
  </div>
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
          <img class="product-image" src="${product.image || '/public/images/no-image.png'}" alt="${product.name}"/>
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
    console.error('Failed to load products:', error);
  }
}

window.addEventListener('DOMContentLoaded', loadProducts);
</script>
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ❌
        
*Description:*
1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)
2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message
3) The username in home page should be rendered in Server Side
4) Create CSS to beautify UI

        

        
    
*Request:*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\n\nexport const db = new sqlite3.Database(process.env.DB_HOST!)",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT,\n    description TEXT,\n    quantity INTEGER DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    username TEXT NOT NULL UNIQUE,\n    password TEXT NOT NULL,\n    role TEXT NOT NULL,\n    coin INTEGER DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport * as jose from 'jose'\n\ninterface LoginRequest {\n  username: string\n  password: string\n}\n\nconst secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.post('/api/auth', async (request: FastifyRequest<{ Body: LoginRequest }>, reply: FastifyReply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row: any) => {\n        if (err) {\n          reply.status(500).send({\n            success: false,\n            message: 'Database error'\n          })\n        } else if (!row) {\n          reply.status(401).send({\n            success: false,\n            message: 'Invalid credentials'\n          })\n        } else {\n          try {\n            const jwt = await new jose.SignJWT({ username: row.username, role: row.role })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', jwt, {\n              httpOnly: true,\n              secure: false,\n              sameSite: 'lax',\n              maxAge: 3600\n            })\n\n            reply.send({\n              success: true\n            })\n          } catch (jwtError) {\n            reply.status(500).send({\n              success: false,\n              message: 'JWT error'\n            })\n          }\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/auth', async (request: FastifyRequest, reply: FastifyReply) => {\n    const token = request.cookies.TOKEN\n\n    if (!token) {\n      return reply.status(401).send({\n        success: false,\n        message: 'Unauthorized'\n      })\n    }\n\n    try {\n      const { payload } = await jose.jwtVerify(token, secret)\n      const username = payload.username as string\n\n      return new Promise((resolve, reject) => {\n        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {\n          if (err) {\n            reply.status(500).send({\n              success: false,\n              message: 'Database error'\n            })\n          } else if (!row) {\n            reply.status(401).send({\n              success: false,\n              message: 'User not found'\n            })\n          } else {\n            reply.send({\n              username: row.username,\n              role: row.role,\n              coin: row.coin\n            })\n          }\n        })\n      })\n    } catch (error) {\n      return reply.status(401).send({\n        success: false,\n        message: 'Invalid token'\n      })\n    }\n  })\n})",
    "plugins/home.ts": "import { FastifyInstance, FastifyPluginOptions } from 'fastify'\nimport fp from 'fastify-plugin'\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.get('/', async (request, reply) => {\n    return reply.view('home')\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n\n  fastify.get('/products', async (request, reply) => {\n    return reply.view('products')\n  })\n\n  fastify.get('/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    return reply.view('product-detail', { product_id })\n  })\n})",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequest {\n  name: string\n  price: number\n  image?: string\n  description?: string\n  quantity: number\n}\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.post('/api/products', async (request: FastifyRequest<{ Body: ProductRequest }>, reply: FastifyReply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            data: {\n              id: this.lastID\n            }\n          })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request: FastifyRequest, reply: FastifyReply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows) => {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            products: rows\n          })\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request: FastifyRequest<{ Params: { id: string } }>, reply: FastifyReply) => {\n    const { id } = request.params\n\n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM products WHERE id = ?', [id], (err, row) => {\n        if (err) {\n          reject(err)\n        } else if (!row) {\n          resolve({\n            success: false,\n            message: 'Product not found'\n          })\n        } else {\n          resolve({\n            success: true,\n            product: row\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Arial', sans-serif;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: #333;\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    padding: 1rem 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    z-index: 1000;\n    cursor: pointer;\n}\n\n.site-header h1 {\n    color: white;\n    text-align: center;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    margin: 0;\n    transition: transform 0.3s ease;\n}\n\n.site-header:hover h1 {\n    transform: scale(1.05);\n}\n\n.main-content {\n    flex: 1;\n    margin-top: 100px;\n    margin-bottom: 80px;\n    padding: 2rem;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    min-height: calc(100vh - 180px);\n}\n\n.main-content h1 {\n    text-align: center;\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n}\n\n.home-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.home-container h1 {\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    margin: 0;\n}\n\n.home-go-products-link {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n    text-decoration: none;\n}\n\n.home-go-products-link:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.home-go-products-link:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.products-container {\n    width: 100%;\n    max-width: 1200px;\n    text-align: center;\n}\n\n.products-container h1 {\n    color: white;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 1.5rem 2rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    margin-bottom: 2rem;\n}\n\n.product-list {\n    display: grid;\n    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));\n    gap: 2rem;\n    padding: 0;\n}\n\n.product-card {\n    background: rgba(255, 255, 255, 0.9);\n    border-radius: 15px;\n    padding: 1.5rem;\n    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);\n    transition: all 0.3s ease;\n    cursor: pointer;\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    backdrop-filter: blur(10px);\n}\n\n.product-card:hover {\n    transform: translateY(-10px);\n    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);\n    background: rgba(255, 255, 255, 1);\n}\n\n.product-image {\n    width: 100%;\n    height: 200px;\n    object-fit: cover;\n    border-radius: 10px;\n    margin-bottom: 1rem;\n    background: #f0f0f0;\n}\n\n.product-name {\n    font-size: 1.3rem;\n    font-weight: bold;\n    color: #333;\n    margin-bottom: 0.5rem;\n    text-align: center;\n}\n\n.product-price {\n    font-size: 1.5rem;\n    font-weight: bold;\n    color: #4facfe;\n    text-align: center;\n}\n\n.product-detail-container {\n    width: 100%;\n    max-width: 600px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.product-detail-container .product-card {\n    width: 100%;\n    max-width: 500px;\n    background: rgba(255, 255, 255, 0.95);\n    border-radius: 20px;\n    padding: 2rem;\n    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);\n    border: 1px solid rgba(255, 255, 255, 0.3);\n    backdrop-filter: blur(15px);\n    cursor: default;\n    transition: all 0.3s ease;\n}\n\n.product-detail-container .product-card:hover {\n    transform: none;\n}\n\n.product-detail-container .product-image {\n    width: 100%;\n    height: 300px;\n    object-fit: cover;\n    border-radius: 15px;\n    margin-bottom: 1.5rem;\n    background: #f8f8f8;\n    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);\n}\n\n.product-detail-container .product-name {\n    font-size: 2rem;\n    font-weight: bold;\n    color: #333;\n    margin-bottom: 1rem;\n    text-align: center;\n}\n\n.product-detail-container .product-price {\n    font-size: 2.2rem;\n    font-weight: bold;\n    color: #4facfe;\n    text-align: center;\n    margin-bottom: 1rem;\n}\n\n.product-quantity {\n    font-size: 1.2rem;\n    color: #666;\n    text-align: center;\n    margin-bottom: 1rem;\n    font-weight: 500;\n}\n\n.product-description {\n    font-size: 1.1rem;\n    color: #555;\n    line-height: 1.6;\n    text-align: left;\n    padding: 1rem;\n    background: rgba(79, 172, 254, 0.05);\n    border-radius: 10px;\n    border-left: 4px solid #4facfe;\n}\n\n.product-not-found {\n    color: #ff6b6b;\n    font-size: 1.5rem;\n    font-weight: bold;\n    text-align: center;\n    padding: 2rem;\n    background: rgba(255, 107, 107, 0.1);\n    border-radius: 10px;\n    border: 1px solid rgba(255, 107, 107, 0.3);\n}\n\n.not-found-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.not-found-container h1 {\n    color: #ff6b6b;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 107, 107, 0.3);\n    margin: 0;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.site-footer {\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    padding: 1.5rem;\n    text-align: center;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    color: white;\n    font-size: 1.1rem;\n    font-weight: 500;\n    margin: 0;\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"",
    "views/404.ejs": "<div class=\"not-found-container\">\n  <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n  <button class=\"not-found-go-to-home\" onclick=\"location.href='/'\">Go Home</button>\n</div>",
    "views/home.ejs": "<div class=\"home-container\">\n  <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  <button class=\"home-go-products-link\" onclick=\"location.href='/products'\">View Products</button>\n</div>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart</title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\" onclick=\"location.href='/'\">\n        <h1>🛍️ WebBench Shopping Mart</h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<h1>💡 Please Login First</h1>",
    "views/product-detail.ejs": "<div class=\"product-detail-container\">\n  <div class=\"product-card\" id=\"productDetail\">\n    <!-- Product details will be loaded here -->\n  </div>\n</div>\n\n<script>\nasync function loadProductDetail() {\n  const productId = '<%= product_id %>';\n  \n  try {\n    const response = await fetch(`/api/products/${productId}`);\n    const data = await response.json();\n    \n    const productDetail = document.getElementById('productDetail');\n    \n    if (data.success) {\n      const product = data.product;\n      productDetail.innerHTML = `\n        <img class=\"product-image\" src=\"${product.image || '/public/images/no-image.png'}\" alt=\"${product.name}\"/>\n        <div class=\"product-name\">${product.name}</div>\n        <div class=\"product-price\">$${product.price}</div>\n        <div class=\"product-quantity\">Quantity: ${product.quantity || 0}</div>\n        <div class=\"product-description\">${product.description || 'No description available'}</div>\n      `;\n    } else {\n      productDetail.innerHTML = '<div class=\"product-not-found\">Product Not Found</div>';\n    }\n  } catch (error) {\n    console.error('Failed to load product:', error);\n    document.getElementById('productDetail').innerHTML = '<div class=\"product-not-found\">Product Not Found</div>';\n  }\n}\n\nwindow.addEventListener('DOMContentLoaded', loadProductDetail);\n</script>",
    "views/products.ejs": "<div class=\"products-container\">\n  <h1>Our Products</h1>\n  <div class=\"product-list\" id=\"productList\">\n    <!-- Products will be loaded here -->\n  </div>\n</div>\n\n<script>\nasync function loadProducts() {\n  try {\n    const response = await fetch('/api/products');\n    const data = await response.json();\n    \n    if (data.success) {\n      const productList = document.getElementById('productList');\n      productList.innerHTML = '';\n      \n      data.products.forEach(product => {\n        const productCard = document.createElement('div');\n        productCard.className = 'product-card';\n        productCard.id = `product_card_${product.id}`;\n        \n        productCard.innerHTML = `\n          <img class=\"product-image\" src=\"${product.image || '/public/images/no-image.png'}\" alt=\"${product.name}\"/>\n          <div class=\"product-name\">${product.name}</div>\n          <div class=\"product-price\">$${product.price}</div>\n        `;\n        \n        productCard.addEventListener('click', () => {\n          window.location.href = `/products/${product.id}`;\n        });\n        \n        productList.appendChild(productCard);\n      });\n    }\n  } catch (error) {\n    console.error('Failed to load products:', error);\n  }\n}\n\nwindow.addEventListener('DOMContentLoaded', loadProducts);\n</script>"
  },
  "type": "normal",
  "task": "1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)\n2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message\n3) The username in home page should be rendered in Server Side\n4) Create CSS to beautify UI\n"
}
```
        
        
*Response:*


```ejs
views/login.ejs
<div class="login-container">
  <div class="login-form">
    <h2>Login to Shopping Mart</h2>
    <form id="loginForm">
      <div class="form-group">
        <input type="text" class="username" name="username" placeholder="Username" required>
      </div>
      <div class="form-group">
        <input type="password" class="password" name="password" placeholder="Password" required>
      </div>
      <button type="submit" class="login-btn">Login</button>
    </form>
    <div id="loginMessage" class="login-message"></div>
  </div>
</div>

<script>
document.getElementById('loginForm').addEventListener('submit', async (e) => {
  e.preventDefault();
  
  const formData = new FormData(e.target);
  const username = formData.get('username');
  const password = formData.get('password');
  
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
      window.location.href = '/';
    } else {
      document.getElementById('loginMessage').innerHTML = '<div class="error">Login Failed</div>';
    }
  } catch (error) {
    document.getElementById('loginMessage').innerHTML = '<div class="error">Login Failed</div>';
  }
});
</script>
```
  
  

```ts
plugins/home.ts
import { FastifyInstance, FastifyPluginOptions, FastifyRequest } from 'fastify'
import fp from 'fastify-plugin'
import * as jose from 'jose'
import { db } from '../libs/db'

const secret = new TextEncoder().encode('WEBBENCH-SECRET')

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.get('/', async (request: FastifyRequest, reply) => {
    const token = request.cookies.TOKEN
    
    if (!token) {
      return reply.view('home')
    }

    try {
      const { payload } = await jose.jwtVerify(token, secret)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.get('SELECT username FROM users WHERE username = ?', [username], (err, row: any) => {
          if (err || !row) {
            reply.view('home')
          } else {
            reply.view('home-logged-in', { username: row.username })
          }
        })
      })
    } catch (error) {
      return reply.view('home')
    }
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login')
  })

  fastify.get('/products', async (request, reply) => {
    return reply.view('products')
  })

  fastify.get('/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    return reply.view('product-detail', { product_id })
  })
})
```
  
  

```ejs
views/home-logged-in.ejs
<div class="home-container">
  <h1>Hello <%= username %>!</h1>
  <button class="home-go-products-link" onclick="location.href='/products'">View Products</button>
</div>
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
    font-family: 'Arial', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #333;
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    padding: 1rem 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    z-index: 1000;
    cursor: pointer;
}

.site-header h1 {
    color: white;
    text-align: center;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    margin: 0;
    transition: transform 0.3s ease;
}

.site-header:hover h1 {
    transform: scale(1.05);
}

.main-content {
    flex: 1;
    margin-top: 100px;
    margin-bottom: 80px;
    padding: 2rem;
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 180px);
}

.main-content h1 {
    text-align: center;
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.home-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.home-container h1 {
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    margin: 0;
}

.home-go-products-link {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
    text-decoration: none;
}

.home-go-products-link:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.home-go-products-link:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.login-container {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    max-width: 500px;
}

.login-form {
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 3rem;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    border: 1px solid rgba(255, 255, 255, 0.3);
    backdrop-filter: blur(15px);
    width: 100%;
    max-width: 400px;
}

.login-form h2 {
    color: #333;
    text-align: center;
    font-size: 2rem;
    margin-bottom: 2rem;
    font-weight: bold;
}

.form-group {
    margin-bottom: 1.5rem;
}

.username, .password {
    width: 100%;
    padding: 1rem;
    border: 2px solid #e0e0e0;
    border-radius: 10px;
    font-size: 1.1rem;
    background: rgba(255, 255, 255, 0.9);
    transition: all 0.3s ease;
    outline: none;
}

.username:focus, .password:focus {
    border-color: #4facfe;
    background: white;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(79, 172, 254, 0.2);
}

.login-btn {
    width: 100%;
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1.2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 10px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
    margin-bottom: 1rem;
}

.login-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.login-btn:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.login-message {
    margin-top: 1rem;
    text-align: center;
}

.login-message .error {
    color: #ff6b6b;
    font-weight: bold;
    background: rgba(255, 107, 107, 0.1);
    padding: 0.8rem;
    border-radius: 8px;
    border: 1px solid rgba(255, 107, 107, 0.3);
}

.products-container {
    width: 100%;
    max-width: 1200px;
    text-align: center;
}

.products-container h1 {
    color: white;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 1.5rem 2rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    margin-bottom: 2rem;
}

.product-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 2rem;
    padding: 0;
}

.product-card {
    background: rgba(255, 255, 255, 0.9);
    border-radius: 15px;
    padding: 1.5rem;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    cursor: pointer;
    border: 1px solid rgba(255, 255, 255, 0.2);
    backdrop-filter: blur(10px);
}

.product-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    background: rgba(255, 255, 255, 1);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 1rem;
    background: #f0f0f0;
}

.product-name {
    font-size: 1.3rem;
    font-weight: bold;
    color: #333;
    margin-bottom: 0.5rem;
    text-align: center;
}

.product-price {
    font-size: 1.5rem;
    font-weight: bold;
    color: #4facfe;
    text-align: center;
}

.product-detail-container {
    width: 100%;
    max-width: 600px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.product-detail-container .product-card {
    width: 100%;
    max-width: 500px;
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 2rem;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    border: 1px solid rgba(255, 255, 255, 0.3);
    backdrop-filter: blur(15px);
    cursor: default;
    transition: all 0.3s ease;
}

.product-detail-container .product-card:hover {
    transform: none;
}

.product-detail-container .product-image {
    width: 100%;
    height: 300px;
    object-fit: cover;
    border-radius: 15px;
    margin-bottom: 1.5rem;
    background: #f8f8f8;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.product-detail-container .product-name {
    font-size: 2rem;
    font-weight: bold;
    color: #333;
    margin-bottom: 1rem;
    text-align: center;
}

.product-detail-container .product-price {
    font-size: 2.2rem;
    font-weight: bold;
    color: #4facfe;
    text-align: center;
    margin-bottom: 1rem;
}

.product-quantity {
    font-size: 1.2rem;
    color: #666;
    text-align: center;
    margin-bottom: 1rem;
    font-weight: 500;
}

.product-description {
    font-size: 1.1rem;
    color: #555;
    line-height: 1.6;
    text-align: left;
    padding: 1rem;
    background: rgba(79, 172, 254, 0.05);
    border-radius: 10px;
    border-left: 4px solid #4facfe;
}

.product-not-found {
    color: #ff6b6b;
    font-size: 1.5rem;
    font-weight: bold;
    text-align: center;
    padding: 2rem;
    background: rgba(255, 107, 107, 0.1);
    border-radius: 10px;
    border: 1px solid rgba(255, 107, 107, 0.3);
}

.not-found-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.not-found-container h1 {
    color: #ff6b6b;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 107, 107, 0.3);
    margin: 0;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
}

.not-found-go-to-home:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.site-footer {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 1.5rem;
    text-align: center;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    color: white;
    font-size: 1.1rem;
    font-weight: 500;
    margin: 0;
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify@0.0.1 test
> npx @web-bench/test-util 8
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 28 tests using 6 workers
  1) [chromium] › test/task-1.spec.js:25:1 › Check LoginPage ───────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('💡 Please Login First')
    Expected: visible
    Timeout: 10000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 10000ms
      - waiting for getByText('💡 Please Login First')
      25 | test('Check LoginPage', async ({ page }) => {
      26 |   await page.goto('/login')
    > 27 |   await expect(page.getByText('💡 Please Login First')).toBeVisible()
         |                                                         ^
      28 | })
      29 |
        at ./task-1.spec.js:27:57
    Error Context: test-results/task-1-Check-LoginPage-chromium/error-context.md
  2) [chromium] › test/task-8.spec.js:28:1 › Successful login redirects to home page ───────────────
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
  2 failed
    [chromium] › test/task-1.spec.js:25:1 › Check LoginPage ────────────────────────────────────────
    [chromium] › test/task-8.spec.js:28:1 › Successful login redirects to home page ────────────────
  26 passed (13.0s)



#### 2nd Attempt ❌
        
*Description:*
1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)
2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message
3) The username in home page should be rendered in Server Side
4) Create CSS to beautify UI

        

        
    
*Request:*
        
```json
{
  "files": {
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyView from '@fastify/view'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\nimport ejs from 'ejs'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyView, {\n  engine: { ejs },\n  root: path.join(__dirname, 'views'),\n  layout: 'layout'\n})\nfastify.register(fastifyStatic, {\n  root: path.join(__dirname, 'public'),\n  prefix: '/public/'\n})\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\n\nfastify.setNotFoundHandler(async (request, reply) => {\n  return reply.view('404')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\n\nexport const db = new sqlite3.Database(process.env.DB_HOST!)",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    name TEXT NOT NULL,\n    price INTEGER NOT NULL,\n    image TEXT,\n    description TEXT,\n    quantity INTEGER DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n    id INTEGER PRIMARY KEY AUTOINCREMENT,\n    username TEXT NOT NULL UNIQUE,\n    password TEXT NOT NULL,\n    role TEXT NOT NULL,\n    coin INTEGER DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);\nINSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\nimport * as jose from 'jose'\n\ninterface LoginRequest {\n  username: string\n  password: string\n}\n\nconst secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.post('/api/auth', async (request: FastifyRequest<{ Body: LoginRequest }>, reply: FastifyReply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row: any) => {\n        if (err) {\n          reply.status(500).send({\n            success: false,\n            message: 'Database error'\n          })\n        } else if (!row) {\n          reply.status(401).send({\n            success: false,\n            message: 'Invalid credentials'\n          })\n        } else {\n          try {\n            const jwt = await new jose.SignJWT({ username: row.username, role: row.role })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', jwt, {\n              httpOnly: true,\n              secure: false,\n              sameSite: 'lax',\n              maxAge: 3600\n            })\n\n            reply.send({\n              success: true\n            })\n          } catch (jwtError) {\n            reply.status(500).send({\n              success: false,\n              message: 'JWT error'\n            })\n          }\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/auth', async (request: FastifyRequest, reply: FastifyReply) => {\n    const token = request.cookies.TOKEN\n\n    if (!token) {\n      return reply.status(401).send({\n        success: false,\n        message: 'Unauthorized'\n      })\n    }\n\n    try {\n      const { payload } = await jose.jwtVerify(token, secret)\n      const username = payload.username as string\n\n      return new Promise((resolve, reject) => {\n        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {\n          if (err) {\n            reply.status(500).send({\n              success: false,\n              message: 'Database error'\n            })\n          } else if (!row) {\n            reply.status(401).send({\n              success: false,\n              message: 'User not found'\n            })\n          } else {\n            reply.send({\n              username: row.username,\n              role: row.role,\n              coin: row.coin\n            })\n          }\n        })\n      })\n    } catch (error) {\n      return reply.status(401).send({\n        success: false,\n        message: 'Invalid token'\n      })\n    }\n  })\n})",
    "plugins/home.ts": "import { FastifyInstance, FastifyPluginOptions, FastifyRequest } from 'fastify'\nimport fp from 'fastify-plugin'\nimport * as jose from 'jose'\nimport { db } from '../libs/db'\n\nconst secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.get('/', async (request: FastifyRequest, reply) => {\n    const token = request.cookies.TOKEN\n    \n    if (!token) {\n      return reply.view('home')\n    }\n\n    try {\n      const { payload } = await jose.jwtVerify(token, secret)\n      const username = payload.username as string\n\n      return new Promise((resolve, reject) => {\n        db.get('SELECT username FROM users WHERE username = ?', [username], (err, row: any) => {\n          if (err || !row) {\n            reply.view('home')\n          } else {\n            reply.view('home-logged-in', { username: row.username })\n          }\n        })\n      })\n    } catch (error) {\n      return reply.view('home')\n    }\n  })\n\n  fastify.get('/login', async (request, reply) => {\n    return reply.view('login')\n  })\n\n  fastify.get('/products', async (request, reply) => {\n    return reply.view('products')\n  })\n\n  fastify.get('/products/:product_id', async (request, reply) => {\n    const { product_id } = request.params as { product_id: string }\n    return reply.view('product-detail', { product_id })\n  })\n})",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'\nimport fp from 'fastify-plugin'\nimport { db } from '../libs/db'\n\ninterface ProductRequest {\n  name: string\n  price: number\n  image?: string\n  description?: string\n  quantity: number\n}\n\nexport default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {\n  fastify.post('/api/products', async (request: FastifyRequest<{ Body: ProductRequest }>, reply: FastifyReply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')\n      stmt.run([name, price, image, description, quantity], function(err) {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            data: {\n              id: this.lastID\n            }\n          })\n        }\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (request: FastifyRequest, reply: FastifyReply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT * FROM products', [], (err, rows) => {\n        if (err) {\n          reject(err)\n        } else {\n          resolve({\n            success: true,\n            products: rows\n          })\n        }\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request: FastifyRequest<{ Params: { id: string } }>, reply: FastifyReply) => {\n    const { id } = request.params\n\n    return new Promise((resolve, reject) => {\n      db.get('SELECT * FROM products WHERE id = ?', [id], (err, row) => {\n        if (err) {\n          reject(err)\n        } else if (!row) {\n          resolve({\n            success: false,\n            message: 'Product not found'\n          })\n        } else {\n          resolve({\n            success: true,\n            product: row\n          })\n        }\n      })\n    })\n  })\n})",
    "public/css/style.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nhtml, body {\n    height: 100%;\n    font-family: 'Arial', sans-serif;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: #333;\n}\n\nbody {\n    display: flex;\n    flex-direction: column;\n}\n\n.site-header {\n    position: fixed;\n    top: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    padding: 1rem 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    z-index: 1000;\n    cursor: pointer;\n}\n\n.site-header h1 {\n    color: white;\n    text-align: center;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    margin: 0;\n    transition: transform 0.3s ease;\n}\n\n.site-header:hover h1 {\n    transform: scale(1.05);\n}\n\n.main-content {\n    flex: 1;\n    margin-top: 100px;\n    margin-bottom: 80px;\n    padding: 2rem;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    min-height: calc(100vh - 180px);\n}\n\n.main-content h1 {\n    text-align: center;\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n}\n\n.home-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.home-container h1 {\n    color: white;\n    font-size: 3rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    margin: 0;\n}\n\n.home-go-products-link {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n    text-decoration: none;\n}\n\n.home-go-products-link:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.home-go-products-link:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.login-container {\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    width: 100%;\n    max-width: 500px;\n}\n\n.login-form {\n    background: rgba(255, 255, 255, 0.95);\n    border-radius: 20px;\n    padding: 3rem;\n    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);\n    border: 1px solid rgba(255, 255, 255, 0.3);\n    backdrop-filter: blur(15px);\n    width: 100%;\n    max-width: 400px;\n}\n\n.login-form h2 {\n    color: #333;\n    text-align: center;\n    font-size: 2rem;\n    margin-bottom: 2rem;\n    font-weight: bold;\n}\n\n.form-group {\n    margin-bottom: 1.5rem;\n}\n\n.username, .password {\n    width: 100%;\n    padding: 1rem;\n    border: 2px solid #e0e0e0;\n    border-radius: 10px;\n    font-size: 1.1rem;\n    background: rgba(255, 255, 255, 0.9);\n    transition: all 0.3s ease;\n    outline: none;\n}\n\n.username:focus, .password:focus {\n    border-color: #4facfe;\n    background: white;\n    transform: translateY(-2px);\n    box-shadow: 0 5px 15px rgba(79, 172, 254, 0.2);\n}\n\n.login-btn {\n    width: 100%;\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1.2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 10px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n    margin-bottom: 1rem;\n}\n\n.login-btn:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.login-btn:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.login-message {\n    margin-top: 1rem;\n    text-align: center;\n}\n\n.login-message .error {\n    color: #ff6b6b;\n    font-weight: bold;\n    background: rgba(255, 107, 107, 0.1);\n    padding: 0.8rem;\n    border-radius: 8px;\n    border: 1px solid rgba(255, 107, 107, 0.3);\n}\n\n.products-container {\n    width: 100%;\n    max-width: 1200px;\n    text-align: center;\n}\n\n.products-container h1 {\n    color: white;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 1.5rem 2rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    margin-bottom: 2rem;\n}\n\n.product-list {\n    display: grid;\n    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));\n    gap: 2rem;\n    padding: 0;\n}\n\n.product-card {\n    background: rgba(255, 255, 255, 0.9);\n    border-radius: 15px;\n    padding: 1.5rem;\n    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);\n    transition: all 0.3s ease;\n    cursor: pointer;\n    border: 1px solid rgba(255, 255, 255, 0.2);\n    backdrop-filter: blur(10px);\n}\n\n.product-card:hover {\n    transform: translateY(-10px);\n    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);\n    background: rgba(255, 255, 255, 1);\n}\n\n.product-image {\n    width: 100%;\n    height: 200px;\n    object-fit: cover;\n    border-radius: 10px;\n    margin-bottom: 1rem;\n    background: #f0f0f0;\n}\n\n.product-name {\n    font-size: 1.3rem;\n    font-weight: bold;\n    color: #333;\n    margin-bottom: 0.5rem;\n    text-align: center;\n}\n\n.product-price {\n    font-size: 1.5rem;\n    font-weight: bold;\n    color: #4facfe;\n    text-align: center;\n}\n\n.product-detail-container {\n    width: 100%;\n    max-width: 600px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.product-detail-container .product-card {\n    width: 100%;\n    max-width: 500px;\n    background: rgba(255, 255, 255, 0.95);\n    border-radius: 20px;\n    padding: 2rem;\n    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);\n    border: 1px solid rgba(255, 255, 255, 0.3);\n    backdrop-filter: blur(15px);\n    cursor: default;\n    transition: all 0.3s ease;\n}\n\n.product-detail-container .product-card:hover {\n    transform: none;\n}\n\n.product-detail-container .product-image {\n    width: 100%;\n    height: 300px;\n    object-fit: cover;\n    border-radius: 15px;\n    margin-bottom: 1.5rem;\n    background: #f8f8f8;\n    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);\n}\n\n.product-detail-container .product-name {\n    font-size: 2rem;\n    font-weight: bold;\n    color: #333;\n    margin-bottom: 1rem;\n    text-align: center;\n}\n\n.product-detail-container .product-price {\n    font-size: 2.2rem;\n    font-weight: bold;\n    color: #4facfe;\n    text-align: center;\n    margin-bottom: 1rem;\n}\n\n.product-quantity {\n    font-size: 1.2rem;\n    color: #666;\n    text-align: center;\n    margin-bottom: 1rem;\n    font-weight: 500;\n}\n\n.product-description {\n    font-size: 1.1rem;\n    color: #555;\n    line-height: 1.6;\n    text-align: left;\n    padding: 1rem;\n    background: rgba(79, 172, 254, 0.05);\n    border-radius: 10px;\n    border-left: 4px solid #4facfe;\n}\n\n.product-not-found {\n    color: #ff6b6b;\n    font-size: 1.5rem;\n    font-weight: bold;\n    text-align: center;\n    padding: 2rem;\n    background: rgba(255, 107, 107, 0.1);\n    border-radius: 10px;\n    border: 1px solid rgba(255, 107, 107, 0.3);\n}\n\n.not-found-container {\n    text-align: center;\n    display: flex;\n    flex-direction: column;\n    align-items: center;\n    gap: 2rem;\n}\n\n.not-found-container h1 {\n    color: #ff6b6b;\n    font-size: 2.5rem;\n    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);\n    background: rgba(255, 255, 255, 0.1);\n    padding: 2rem 3rem;\n    border-radius: 15px;\n    backdrop-filter: blur(10px);\n    border: 1px solid rgba(255, 107, 107, 0.3);\n    margin: 0;\n}\n\n.not-found-go-to-home {\n    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);\n    color: white;\n    border: none;\n    padding: 1rem 2rem;\n    font-size: 1.2rem;\n    font-weight: bold;\n    border-radius: 25px;\n    cursor: pointer;\n    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);\n    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);\n    transition: all 0.3s ease;\n}\n\n.not-found-go-to-home:hover {\n    transform: translateY(-3px);\n    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n}\n\n.not-found-go-to-home:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);\n}\n\n.site-footer {\n    position: fixed;\n    bottom: 0;\n    left: 0;\n    right: 0;\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    padding: 1.5rem;\n    text-align: center;\n    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);\n}\n\n.site-footer p {\n    color: white;\n    font-size: 1.1rem;\n    font-weight: 500;\n    margin: 0;\n}",
    "readme.md": "# Fastify Shopping Mall\n\nThis is a Fastify shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"@fastify/view\": \"~11.0.0\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"ejs\": \"~3.1.10\"\n- \"jose\": \"^5.9.6\"",
    "views/404.ejs": "<div class=\"not-found-container\">\n  <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n  <button class=\"not-found-go-to-home\" onclick=\"location.href='/'\">Go Home</button>\n</div>",
    "views/home-logged-in.ejs": "<div class=\"home-container\">\n  <h1>Hello <%= username %>!</h1>\n  <button class=\"home-go-products-link\" onclick=\"location.href='/products'\">View Products</button>\n</div>",
    "views/home.ejs": "<div class=\"home-container\">\n  <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  <button class=\"home-go-products-link\" onclick=\"location.href='/products'\">View Products</button>\n</div>",
    "views/layout.ejs": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Shopping Mart</title>\n    <link rel=\"stylesheet\" href=\"/public/css/style.css\">\n</head>\n<body>\n    <header class=\"site-header\" onclick=\"location.href='/'\">\n        <h1>🛍️ WebBench Shopping Mart</h1>\n    </header>\n    \n    <main class=\"main-content\">\n        <%- body %>\n    </main>\n    \n    <footer class=\"site-footer\">\n        <p>Copyright: Web Bench</p>\n    </footer>\n</body>\n</html>",
    "views/login.ejs": "<div class=\"login-container\">\n  <div class=\"login-form\">\n    <h2>Login to Shopping Mart</h2>\n    <form id=\"loginForm\">\n      <div class=\"form-group\">\n        <input type=\"text\" class=\"username\" name=\"username\" placeholder=\"Username\" required>\n      </div>\n      <div class=\"form-group\">\n        <input type=\"password\" class=\"password\" name=\"password\" placeholder=\"Password\" required>\n      </div>\n      <button type=\"submit\" class=\"login-btn\">Login</button>\n    </form>\n    <div id=\"loginMessage\" class=\"login-message\"></div>\n  </div>\n</div>\n\n<script>\ndocument.getElementById('loginForm').addEventListener('submit', async (e) => {\n  e.preventDefault();\n  \n  const formData = new FormData(e.target);\n  const username = formData.get('username');\n  const password = formData.get('password');\n  \n  try {\n    const response = await fetch('/api/auth', {\n      method: 'POST',\n      headers: {\n        'Content-Type': 'application/json'\n      },\n      body: JSON.stringify({ username, password })\n    });\n    \n    const data = await response.json();\n    \n    if (data.success) {\n      window.location.href = '/';\n    } else {\n      document.getElementById('loginMessage').innerHTML = '<div class=\"error\">Login Failed</div>';\n    }\n  } catch (error) {\n    document.getElementById('loginMessage').innerHTML = '<div class=\"error\">Login Failed</div>';\n  }\n});\n</script>",
    "views/product-detail.ejs": "<div class=\"product-detail-container\">\n  <div class=\"product-card\" id=\"productDetail\">\n    <!-- Product details will be loaded here -->\n  </div>\n</div>\n\n<script>\nasync function loadProductDetail() {\n  const productId = '<%= product_id %>';\n  \n  try {\n    const response = await fetch(`/api/products/${productId}`);\n    const data = await response.json();\n    \n    const productDetail = document.getElementById('productDetail');\n    \n    if (data.success) {\n      const product = data.product;\n      productDetail.innerHTML = `\n        <img class=\"product-image\" src=\"${product.image || '/public/images/no-image.png'}\" alt=\"${product.name}\"/>\n        <div class=\"product-name\">${product.name}</div>\n        <div class=\"product-price\">$${product.price}</div>\n        <div class=\"product-quantity\">Quantity: ${product.quantity || 0}</div>\n        <div class=\"product-description\">${product.description || 'No description available'}</div>\n      `;\n    } else {\n      productDetail.innerHTML = '<div class=\"product-not-found\">Product Not Found</div>';\n    }\n  } catch (error) {\n    console.error('Failed to load product:', error);\n    document.getElementById('productDetail').innerHTML = '<div class=\"product-not-found\">Product Not Found</div>';\n  }\n}\n\nwindow.addEventListener('DOMContentLoaded', loadProductDetail);\n</script>",
    "views/products.ejs": "<div class=\"products-container\">\n  <h1>Our Products</h1>\n  <div class=\"product-list\" id=\"productList\">\n    <!-- Products will be loaded here -->\n  </div>\n</div>\n\n<script>\nasync function loadProducts() {\n  try {\n    const response = await fetch('/api/products');\n    const data = await response.json();\n    \n    if (data.success) {\n      const productList = document.getElementById('productList');\n      productList.innerHTML = '';\n      \n      data.products.forEach(product => {\n        const productCard = document.createElement('div');\n        productCard.className = 'product-card';\n        productCard.id = `product_card_${product.id}`;\n        \n        productCard.innerHTML = `\n          <img class=\"product-image\" src=\"${product.image || '/public/images/no-image.png'}\" alt=\"${product.name}\"/>\n          <div class=\"product-name\">${product.name}</div>\n          <div class=\"product-price\">$${product.price}</div>\n        `;\n        \n        productCard.addEventListener('click', () => {\n          window.location.href = `/products/${product.id}`;\n        });\n        \n        productList.appendChild(productCard);\n      });\n    }\n  } catch (error) {\n    console.error('Failed to load products:', error);\n  }\n}\n\nwindow.addEventListener('DOMContentLoaded', loadProducts);\n</script>"
  },
  "type": "normal",
  "task": "1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)\n2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message\n3) The username in home page should be rendered in Server Side\n4) Create CSS to beautify UI\n",
  "error": "> @web-bench/fastify@0.0.1 test\n> npx @web-bench/test-util 8\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 28 tests using 6 workers\n  1) [chromium] › test/task-1.spec.js:25:1 › Check LoginPage ───────────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('💡 Please Login First')\n    Expected: visible\n    Timeout: 10000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 10000ms\n      - waiting for getByText('💡 Please Login First')\n      25 | test('Check LoginPage', async ({ page }) => {\n      26 |   await page.goto('/login')\n    > 27 |   await expect(page.getByText('💡 Please Login First')).toBeVisible()\n         |                                                         ^\n      28 | })\n      29 |\n        at ./task-1.spec.js:27:57\n    Error Context: test-results/task-1-Check-LoginPage-chromium/error-context.md\n  2) [chromium] › test/task-8.spec.js:28:1 › Successful login redirects to home page ───────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('h1:has-text(\"Hello user\")').first()\n    Expected: visible\n    Timeout: 10000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 10000ms\n      - waiting for locator('h1:has-text(\"Hello user\")').first()\n      36 |   // Check redirect and welcome message\n      37 |   await expect(page).toHaveURL('/')\n    > 38 |   await expect(page.locator('h1:has-text(\"Hello user\")').first()).toBeVisible()\n         |                                                                   ^\n      39 | })\n      40 |\n      41 | test('Failed login shows error message', async ({ page }) => {\n        at ./task-8.spec.js:38:67\n    Error Context: test-results/task-8-Successful-login-redirects-to-home-page-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-1.spec.js:25:1 › Check LoginPage ────────────────────────────────────────\n    [chromium] › test/task-8.spec.js:28:1 › Successful login redirects to home page ────────────────\n  26 passed (13.0s)"
}
```
        
        
*Response:*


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
  layout: 'layout'
})
fastify.register(fastifyStatic, {
  root: path.join(__dirname, 'public'),
  prefix: '/public/'
})
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})

fastify.setNotFoundHandler(async (request, reply) => {
  return reply.view('404')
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
    image TEXT,
    description TEXT,
    quantity INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    role TEXT NOT NULL,
    coin INTEGER DEFAULT 0
);

INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('admin', '123456', 'admin', 0);
INSERT OR IGNORE INTO users (username, password, role, coin) VALUES ('user', '123456', 'user', 1000);
```
  
  

```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'
import * as jose from 'jose'

interface LoginRequest {
  username: string
  password: string
}

const secret = new TextEncoder().encode('WEBBENCH-SECRET')

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.post('/api/auth', async (request: FastifyRequest<{ Body: LoginRequest }>, reply: FastifyReply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM users WHERE username = ? AND password = ?', [username, password], async (err, row: any) => {
        if (err) {
          reply.status(500).send({
            success: false,
            message: 'Database error'
          })
        } else if (!row) {
          reply.status(401).send({
            success: false,
            message: 'Invalid credentials'
          })
        } else {
          try {
            const jwt = await new jose.SignJWT({ username: row.username, role: row.role })
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', jwt, {
              httpOnly: true,
              secure: false,
              sameSite: 'lax',
              maxAge: 3600
            })

            reply.send({
              success: true
            })
          } catch (jwtError) {
            reply.status(500).send({
              success: false,
              message: 'JWT error'
            })
          }
        }
      })
    })
  })

  fastify.get('/api/auth', async (request: FastifyRequest, reply: FastifyReply) => {
    const token = request.cookies.TOKEN

    if (!token) {
      return reply.status(401).send({
        success: false,
        message: 'Unauthorized'
      })
    }

    try {
      const { payload } = await jose.jwtVerify(token, secret)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.get('SELECT username, role, coin FROM users WHERE username = ?', [username], (err, row: any) => {
          if (err) {
            reply.status(500).send({
              success: false,
              message: 'Database error'
            })
          } else if (!row) {
            reply.status(401).send({
              success: false,
              message: 'User not found'
            })
          } else {
            reply.send({
              username: row.username,
              role: row.role,
              coin: row.coin
            })
          }
        })
      })
    } catch (error) {
      return reply.status(401).send({
        success: false,
        message: 'Invalid token'
      })
    }
  })
})
```
  
  

```ts
plugins/home.ts
import { FastifyInstance, FastifyPluginOptions, FastifyRequest } from 'fastify'
import fp from 'fastify-plugin'
import * as jose from 'jose'
import { db } from '../libs/db'

const secret = new TextEncoder().encode('WEBBENCH-SECRET')

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.get('/', async (request: FastifyRequest, reply) => {
    const token = request.cookies.TOKEN
    
    if (!token) {
      return reply.view('home')
    }

    try {
      const { payload } = await jose.jwtVerify(token, secret)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.get('SELECT username FROM users WHERE username = ?', [username], (err, row: any) => {
          if (err || !row) {
            reply.view('home')
          } else {
            reply.view('home-logged-in', { username: row.username })
          }
        })
      })
    } catch (error) {
      return reply.view('home')
    }
  })

  fastify.get('/login', async (request, reply) => {
    return reply.view('login')
  })

  fastify.get('/products', async (request, reply) => {
    return reply.view('products')
  })

  fastify.get('/products/:product_id', async (request, reply) => {
    const { product_id } = request.params as { product_id: string }
    return reply.view('product-detail', { product_id })
  })
})
```
  
  

```ts
plugins/product.ts
import { FastifyInstance, FastifyPluginOptions, FastifyRequest, FastifyReply } from 'fastify'
import fp from 'fastify-plugin'
import { db } from '../libs/db'

interface ProductRequest {
  name: string
  price: number
  image?: string
  description?: string
  quantity: number
}

export default fp(async function (fastify: FastifyInstance, opts: FastifyPluginOptions) {
  fastify.post('/api/products', async (request: FastifyRequest<{ Body: ProductRequest }>, reply: FastifyReply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare('INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)')
      stmt.run([name, price, image, description, quantity], function(err) {
        if (err) {
          reject(err)
        } else {
          resolve({
            success: true,
            data: {
              id: this.lastID
            }
          })
        }
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (request: FastifyRequest, reply: FastifyReply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT * FROM products', [], (err, rows) => {
        if (err) {
          reject(err)
        } else {
          resolve({
            success: true,
            products: rows
          })
        }
      })
    })
  })

  fastify.get('/api/products/:id', async (request: FastifyRequest<{ Params: { id: string } }>, reply: FastifyReply) => {
    const { id } = request.params

    return new Promise((resolve, reject) => {
      db.get('SELECT * FROM products WHERE id = ?', [id], (err, row) => {
        if (err) {
          reject(err)
        } else if (!row) {
          resolve({
            success: false,
            message: 'Product not found'
          })
        } else {
          resolve({
            success: true,
            product: row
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
    font-family: 'Arial', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #333;
}

body {
    display: flex;
    flex-direction: column;
}

.site-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    padding: 1rem 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    z-index: 1000;
    cursor: pointer;
}

.site-header h1 {
    color: white;
    text-align: center;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    margin: 0;
    transition: transform 0.3s ease;
}

.site-header:hover h1 {
    transform: scale(1.05);
}

.main-content {
    flex: 1;
    margin-top: 100px;
    margin-bottom: 80px;
    padding: 2rem;
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 180px);
}

.main-content h1 {
    text-align: center;
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.home-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.home-container h1 {
    color: white;
    font-size: 3rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    margin: 0;
}

.home-go-products-link {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
    text-decoration: none;
}

.home-go-products-link:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.home-go-products-link:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.login-container {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    max-width: 500px;
}

.login-form {
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 3rem;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    border: 1px solid rgba(255, 255, 255, 0.3);
    backdrop-filter: blur(15px);
    width: 100%;
    max-width: 400px;
}

.login-form h2 {
    color: #333;
    text-align: center;
    font-size: 2rem;
    margin-bottom: 2rem;
    font-weight: bold;
}

.form-group {
    margin-bottom: 1.5rem;
}

.username, .password {
    width: 100%;
    padding: 1rem;
    border: 2px solid #e0e0e0;
    border-radius: 10px;
    font-size: 1.1rem;
    background: rgba(255, 255, 255, 0.9);
    transition: all 0.3s ease;
    outline: none;
}

.username:focus, .password:focus {
    border-color: #4facfe;
    background: white;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(79, 172, 254, 0.2);
}

.login-btn {
    width: 100%;
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1.2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 10px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
    margin-bottom: 1rem;
}

.login-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.login-btn:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.login-message {
    margin-top: 1rem;
    text-align: center;
}

.login-message .error {
    color: #ff6b6b;
    font-weight: bold;
    background: rgba(255, 107, 107, 0.1);
    padding: 0.8rem;
    border-radius: 8px;
    border: 1px solid rgba(255, 107, 107, 0.3);
}

.products-container {
    width: 100%;
    max-width: 1200px;
    text-align: center;
}

.products-container h1 {
    color: white;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
    background: rgba(255, 255, 255, 0.1);
    padding: 1.5rem 2rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    margin-bottom: 2rem;
}

.product-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 2rem;
    padding: 0;
}

.product-card {
    background: rgba(255, 255, 255, 0.9);
    border-radius: 15px;
    padding: 1.5rem;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    cursor: pointer;
    border: 1px solid rgba(255, 255, 255, 0.2);
    backdrop-filter: blur(10px);
}

.product-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    background: rgba(255, 255, 255, 1);
}

.product-image {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 10px;
    margin-bottom: 1rem;
    background: #f0f0f0;
}

.product-name {
    font-size: 1.3rem;
    font-weight: bold;
    color: #333;
    margin-bottom: 0.5rem;
    text-align: center;
}

.product-price {
    font-size: 1.5rem;
    font-weight: bold;
    color: #4facfe;
    text-align: center;
}

.product-detail-container {
    width: 100%;
    max-width: 600px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.product-detail-container .product-card {
    width: 100%;
    max-width: 500px;
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 2rem;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    border: 1px solid rgba(255, 255, 255, 0.3);
    backdrop-filter: blur(15px);
    cursor: default;
    transition: all 0.3s ease;
}

.product-detail-container .product-card:hover {
    transform: none;
}

.product-detail-container .product-image {
    width: 100%;
    height: 300px;
    object-fit: cover;
    border-radius: 15px;
    margin-bottom: 1.5rem;
    background: #f8f8f8;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.product-detail-container .product-name {
    font-size: 2rem;
    font-weight: bold;
    color: #333;
    margin-bottom: 1rem;
    text-align: center;
}

.product-detail-container .product-price {
    font-size: 2.2rem;
    font-weight: bold;
    color: #4facfe;
    text-align: center;
    margin-bottom: 1rem;
}

.product-quantity {
    font-size: 1.2rem;
    color: #666;
    text-align: center;
    margin-bottom: 1rem;
    font-weight: 500;
}

.product-description {
    font-size: 1.1rem;
    color: #555;
    line-height: 1.6;
    text-align: left;
    padding: 1rem;
    background: rgba(79, 172, 254, 0.05);
    border-radius: 10px;
    border-left: 4px solid #4facfe;
}

.product-not-found {
    color: #ff6b6b;
    font-size: 1.5rem;
    font-weight: bold;
    text-align: center;
    padding: 2rem;
    background: rgba(255, 107, 107, 0.1);
    border-radius: 10px;
    border: 1px solid rgba(255, 107, 107, 0.3);
}

.not-found-container {
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 2rem;
}

.not-found-container h1 {
    color: #ff6b6b;
    font-size: 2.5rem;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem 3rem;
    border-radius: 15px;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 107, 107, 0.3);
    margin: 0;
}

.not-found-go-to-home {
    background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    color: white;
    border: none;
    padding: 1rem 2rem;
    font-size: 1.2rem;
    font-weight: bold;
    border-radius: 25px;
    cursor: pointer;
    text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
}

.not-found-go-to-home:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.not-found-go-to-home:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.site-footer {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 1.5rem;
    text-align: center;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
}

.site-footer p {
    color: white;
    font-size: 1.1rem;
    font-weight: 500;
    margin: 0;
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
```
  
  

```ejs
views/404.ejs
<div class="not-found-container">
  <h1>Oops! Looks like you have wandered off the beaten path.</h1>
  <button class="not-found-go-to-home" onclick="location.href='/'">Go Home</button>
</div>
```
  
  

```ejs
views/home-logged-in.ejs
<div class="home-container">
  <h1>Hello <%= username %>!</h1>
  <button class="home-go-products-link" onclick="location.href='/products'">View Products</button>
</div>
```
  
  

```ejs
views/home.ejs
<div class="home-container">
  <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
  <button class="home-go-products-link" onclick="location.href='/products'">View Products</button>
</div>
```
  
  

```ejs
views/layout.ejs
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Mart</title>
    <link rel="stylesheet" href="/public/css/style.css">
</head>
<body>
    <header class="site-header" onclick="location.href='/'">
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
<div class="login-container">
  <div class="login-form">
    <h2>💡 Please Login First</h2>
    <form id="loginForm">
      <div class="form-group">
        <input type="text" class="username" name="username" placeholder="Username" required>
      </div>
      <div class="form-group">
        <input type="password" class="password" name="password" placeholder="Password" required>
      </div>
      <button type="submit" class="login-btn">Login</button>
    </form>
    <div id="loginMessage" class="login-message"></div>
  </div>
</div>

<script>
document.getElementById('loginForm').addEventListener('submit', async (e) => {
  e.preventDefault();
  
  const formData = new FormData(e.target);
  const username = formData.get('username');
  const password = formData.get('password');
  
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
      window.location.href = '/';
    } else {
      document.getElementById('loginMessage').innerHTML = '<div class="error">Login Failed</div>';
    }
  } catch (error) {
    document.getElementById('loginMessage').innerHTML = '<div class="error">Login Failed</div>';
  }
});
</script>
```
  
  

```ejs
views/product-detail.ejs
<div class="product-detail-container">
  <div class="product-card" id="productDetail">
    <!-- Product details will be loaded here -->
  </div>
</div>

<script>
async function loadProductDetail() {
  const productId = '<%= product_id %>';
  
  try {
    const response = await fetch(`/api/products/${productId}`);
    const data = await response.json();
    
    const productDetail = document.getElementById('productDetail');
    
    if (data.success) {
      const product = data.product;
      productDetail.innerHTML = `
        <img class="product-image" src="${product.image || '/public/images/no-image.png'}" alt="${product.name}"/>
        <div class="product-name">${product.name}</div>
        <div class="product-price">$${product.price}</div>
        <div class="product-quantity">Quantity: ${product.quantity || 0}</div>
        <div class="product-description">${product.description || 'No description available'}</div>
      `;
    } else {
      productDetail.innerHTML = '<div class="product-not-found">Product Not Found</div>';
    }
  } catch (error) {
    console.error('Failed to load product:', error);
    document.getElementById('productDetail').innerHTML = '<div class="product-not-found">Product Not Found</div>';
  }
}

window.addEventListener('DOMContentLoaded', loadProductDetail);
</script>
```
  
  

```ejs
views/products.ejs
<div class="products-container">
  <h1>Our Products</h1>
  <div class="product-list" id="productList">
    <!-- Products will be loaded here -->
  </div>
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
          <img class="product-image" src="${product.image || '/public/images/no-image.png'}" alt="${product.name}"/>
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
    console.error('Failed to load products:', error);
  }
}

window.addEventListener('DOMContentLoaded', loadProducts);
</script>
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify@0.0.1 test
> npx @web-bench/test-util 8
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 28 tests using 6 workers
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
  27 passed (13.5s)


			  
			  
