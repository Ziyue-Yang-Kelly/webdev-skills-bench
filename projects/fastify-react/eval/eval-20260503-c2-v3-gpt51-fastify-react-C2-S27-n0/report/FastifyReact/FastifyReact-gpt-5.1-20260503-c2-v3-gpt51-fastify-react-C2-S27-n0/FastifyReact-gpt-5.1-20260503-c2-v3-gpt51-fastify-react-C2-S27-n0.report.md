
	  
# Evaluation Report for FastifyReact
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 12:37:52
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 25% |
|pass@2 | 60% |
|error@1 | 20% |
|inputTokens|174017|
|outputTokens|108410|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 1926 | 330 |
|task-2|✅ |- | 2071 | 1508 |
|task-3|✅ |- | 2692 | 3013 |
|task-4|✅ |- | 4887 | 626 |
|task-5|✅ |- | 5439 | 6271 |
|task-6|❌ |✅ | 16869 | 13894 |
|task-7|✅ |- | 9039 | 803 |
|task-8|✅ |- | 9646 | 5514 |
|task-9|✅ |- | 10685 | 3548 |
|task-10|❌ |✅ | 27389 | 20174 |
|task-11|✅ |- | 14264 | 1378 |
|task-12|❌ |✅ | 32044 | 21188 |
|task-13|❌ |❌ | 37066 | 30163 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
1) Create home page (client/pages/home.tsx) with route '/' showing '🛍️🛍️🛍️ Welcome to Shopping Mart !' in h1 tag
2) Create login page (client/pages/login.tsx) at route '/login' showing '💡 Please Login First' in h1 tag
3) Use React Router (v7.5.0) to render pages (configure in client/routes.tsx)

        

        
    
*Request (1926 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n",
    "client/routes.tsx": "import { createBrowserRouter, Outlet } from 'react-router'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Outlet />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <div>Home</div>,\n      },\n      {\n        path: '/login',\n        element: <div>Login</div>,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])\n",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n"
  },
  "type": "normal",
  "task": "1) Create home page (client/pages/home.tsx) with route '/' showing '🛍️🛍️🛍️ Welcome to Shopping Mart !' in h1 tag\n2) Create login page (client/pages/login.tsx) at route '/login' showing '💡 Please Login First' in h1 tag\n3) Use React Router (v7.5.0) to render pages (configure in client/routes.tsx)\n"
}
```
        
        
*Response (330 outputTokens):*


```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter, Outlet } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Outlet />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '*',
        element: <div>404 Error</div>,
      },
    ],
  },
])
```
  
  

```tsx
client/pages/home.tsx
import React from 'react'

const Home: React.FC = () => {
  return (
    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
  )
}

export default Home
```
  
  

```tsx
client/pages/login.tsx
import React from 'react'

const Login: React.FC = () => {
  return (
    <h1>💡 Please Login First</h1>
  )
}

export default Login
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'
2) Add class 'site-header' to header and 'site-footer' to footer
3) Create client/root.tsx to implement this feature
4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space
5) Create client/root.css file to beautify CSS
6) Hint: RootLayout can be configured by React Router v7.5.0 in client/routes.tsx

        

        
    
*Request (2071 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)",
    "client/pages/home.tsx": "import React from 'react'\n\nconst Home: React.FC = () => {\n  return (\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React from 'react'\n\nconst Login: React.FC = () => {\n  return (\n    <h1>💡 Please Login First</h1>\n  )\n}\n\nexport default Login",
    "client/routes.tsx": "import { createBrowserRouter, Outlet } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Outlet />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n"
  },
  "type": "normal",
  "task": "1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create client/root.tsx to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create client/root.css file to beautify CSS\n6) Hint: RootLayout can be configured by React Router v7.5.0 in client/routes.tsx\n"
}
```
        
        
*Response (1508 outputTokens):*


```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
  
  

```tsx
client/pages/home.tsx
import React from 'react'

const Home: React.FC = () => {
  return (
    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
  )
}

export default Home
```
  
  

```tsx
client/pages/login.tsx
import React from 'react'

const Login: React.FC = () => {
  return (
    <h1>💡 Please Login First</h1>
  )
}

export default Login
```
  
  

```tsx
client/root.tsx
import React from 'react'
import { Outlet } from 'react-router'
import './root.css'

const RootLayout: React.FC = () => {
  return (
    <div className="site-layout">
      <header className="site-header">
        🛍️ WebBench Shopping Mart
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        Copyright: Web Bench
      </footer>
    </div>
  )
}

export default RootLayout
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '*',
        element: <div>404 Error</div>,
      },
    ],
  },
])
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: linear-gradient(180deg, #fefefe 0%, #f5f7fb 50%, #f2f6ff 100%);
  color: #1a1a1a;
}

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(10px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
}

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }
}
```
  
  

```ts
index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})
fastify.register(fastifyStatic, {
  // files in client will be compiled to public
  root: path.join(__dirname, 'public'),
})

fastify.setNotFoundHandler((req, reply) => {
  if(req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }
  // send index.html for all other routes, let react-router in client side to handle the rest
  return reply.sendFile('index.html')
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
  
  

```md
readme.md
# Fastify-React Shopping Mall

This is a Fastify-React shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "jose": "^5.9.6"
- "react": "^18.3.1"
- "react-dom": "^18.3.1"
- "react-router": "~7.5.0"


Project Structure:

- **index.ts**
  - App entry
- **plugins/**
  - Backend API Plugin, plugins will be auto-loaded in App entry
- **client/**
  - Client Side source code written by React.
- **public/**
  - Compiled Client output, will be auto-loaded by @fastify/static in App entry
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
1) If Page Not Found, shows 'Oops! Looks like you have wandered off the beaten path.' in h1 tag
2) Add button(.not-found-go-to-home) to navigate to '/'
3) When click '🛍️ WebBench Shopping Mart' in header, navigate to '/'
4) Create CSS to beautify UI
5) Hint: Use '*' Route to handle 404 errors by React Router v7.5.0

        

        
    
*Request (2692 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)",
    "client/pages/home.tsx": "import React from 'react'\n\nconst Home: React.FC = () => {\n  return (\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React from 'react'\n\nconst Login: React.FC = () => {\n  return (\n    <h1>💡 Please Login First</h1>\n  )\n}\n\nexport default Login",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(180deg, #fefefe 0%, #f5f7fb 50%, #f2f6ff 100%);\n  color: #1a1a1a;\n}\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(10px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n}\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet } from 'react-router'\nimport './root.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        🛍️ WebBench Shopping Mart\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) If Page Not Found, shows 'Oops! Looks like you have wandered off the beaten path.' in h1 tag\n2) Add button(.not-found-go-to-home) to navigate to '/'\n3) When click '🛍️ WebBench Shopping Mart' in header, navigate to '/'\n4) Create CSS to beautify UI\n5) Hint: Use '*' Route to handle 404 errors by React Router v7.5.0\n"
}
```
        
        
*Response (3013 outputTokens):*


```tsx
client/pages/home.tsx
import React from 'react'
import { Link } from 'react-router'

const Home: React.FC = () => {
  return (
    <div className="home-container">
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      <p className="home-subtitle">
        Discover amazing products and deals crafted just for you.
      </p>
      <div className="home-actions">
        <Link to="/login" className="btn primary-btn">
          Login to Continue
        </Link>
        <button className="btn secondary-btn" type="button">
          Browse as Guest
        </button>
      </div>
    </div>
  )
}

export default Home
```
  
  

```tsx
client/pages/login.tsx
import React from 'react'
import { Link } from 'react-router'

const Login: React.FC = () => {
  return (
    <div className="login-container">
      <h1>💡 Please Login First</h1>
      <p className="login-subtitle">
        Access your personalized shopping experience by signing in below.
      </p>
      <form className="login-form">
        <div className="form-group">
          <label htmlFor="email" className="form-label">
            Email Address
          </label>
          <input
            id="email"
            type="email"
            className="form-input"
            placeholder="you@example.com"
          />
        </div>
        <div className="form-group">
          <label htmlFor="password" className="form-label">
            Password
          </label>
          <input
            id="password"
            type="password"
            className="form-input"
            placeholder="••••••••"
          />
        </div>
        <button type="submit" className="btn primary-btn login-submit">
          Login
        </button>
      </form>
      <p className="login-footer-text">
        Not registered yet? <span className="link-muted">Sign up coming soon.</span>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Login
```
  
  

```tsx
client/root.tsx
import React from 'react'
import { Outlet, Link } from 'react-router'
import './root.css'

const RootLayout: React.FC = () => {
  return (
    <div className="site-layout">
      <header className="site-header">
        <Link to="/" className="site-header-link">
          🛍️ WebBench Shopping Mart
        </Link>
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        Copyright: Web Bench
      </footer>
    </div>
  )
}

export default RootLayout
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'
import NotFound from './pages/not-found'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '*',
        element: <NotFound />,
      },
    ],
  },
])
```
  
  

```tsx
client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()

  const goHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <div className="not-found-icon">🚧</div>
      <h1 className="not-found-title">
        Oops! Looks like you have wandered off the beaten path.
      </h1>
      <p className="not-found-message">
        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.
      </p>
      <button
        type="button"
        className="btn primary-btn not-found-go-to-home"
        onClick={goHome}
      >
        Go Back Home
      </button>
    </div>
  )
}

export default NotFound
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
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
7) Create Fastify Product Plugin in plugins/product.ts to register these apis

        

        
    
*Request (4887 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)",
    "client/pages/home.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Home: React.FC = () => {\n  return (\n    <div className=\"home-container\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        <Link to=\"/login\" className=\"btn primary-btn\">\n          Login to Continue\n        </Link>\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Login: React.FC = () => {\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\">\n        <div className=\"form-group\">\n          <label htmlFor=\"email\" className=\"form-label\">\n            Email Address\n          </label>\n          <input\n            id=\"email\"\n            type=\"email\"\n            className=\"form-input\"\n            placeholder=\"you@example.com\"\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input\"\n            placeholder=\"••••••••\"\n          />\n        </div>\n        <button type=\"submit\" className=\"btn primary-btn login-submit\">\n          Login\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet? <span className=\"link-muted\">Sign up coming soon.</span>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Create libs/db.ts to export a new sqlite3.Database(process.env.DB_HOST!) by node-sqlite3\n2) Add libs/setup.sql to create tables for products (id, name, price, image, description, quantity)\n3) Create route POST /api/products to insert product data (Request Body follow {'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100})\n4) Return { success: true, data: {'id': 'xxxx' } } when inserted successfully\n5) Create route GET /api/products to fetch all products\n6) Return { success: true, products: [{'id':'xxx', 'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100}] } when fetched successfully\n7) Create Fastify Product Plugin in plugins/product.ts to register these apis\n"
}
```
        
        
*Response (626 outputTokens):*


```ts
libs/db.ts
import sqlite3 from 'sqlite3'
import path from 'path'
import fs from 'fs'

const dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')
const dbDir = path.dirname(dbPath)

if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

const db = new sqlite3.Database(dbPath)

export default db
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
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import path from 'path'
import fs from 'fs'

const setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')

const initializeDatabase = () =>
  new Promise<void>((resolve, reject) => {
    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {
      if (err) {
        return reject(err)
      }
      db.exec(sql, (execErr) => {
        if (execErr) {
          return reject(execErr)
        }
        resolve()
      })
    })
  })

const productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  await initializeDatabase()

  fastify.post<{
    Body: {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }
  }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run([name, price, image, description, quantity], function (err) {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            data: { id: this.lastID },
          })
        )
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            products: rows,
          })
        )
      })
    })
  })
}

export default fp(productPluginAsync)
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
1) Add page with path '/products' to display all products (image, name, price), use React Router v7.5.0 to add this route
2) UI Structure For Product Cards: <div class='product-card' id='product_card_{{id}}'><img class='product-image' src={{image}}/><div class='product-name'>{{name}}</div><div class='product-price'>{{price}}</div></div>
3) Add a button (.home-go-products-link) in home page to navigate to '/products'
4) .product-card is wrapped in .product-list
5) Create CSS to beautify UI

        

        
    
*Request (5439 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)",
    "client/pages/home.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Home: React.FC = () => {\n  return (\n    <div className=\"home-container\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        <Link to=\"/login\" className=\"btn primary-btn\">\n          Login to Continue\n        </Link>\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Login: React.FC = () => {\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\">\n        <div className=\"form-group\">\n          <label htmlFor=\"email\" className=\"form-label\">\n            Email Address\n          </label>\n          <input\n            id=\"email\"\n            type=\"email\"\n            className=\"form-input\"\n            placeholder=\"you@example.com\"\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input\"\n            placeholder=\"••••••••\"\n          />\n        </div>\n        <button type=\"submit\" className=\"btn primary-btn login-submit\">\n          Login\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet? <span className=\"link-muted\">Sign up coming soon.</span>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Add page with path '/products' to display all products (image, name, price), use React Router v7.5.0 to add this route\n2) UI Structure For Product Cards: <div class='product-card' id='product_card_{{id}}'><img class='product-image' src={{image}}/><div class='product-name'>{{name}}</div><div class='product-price'>{{price}}</div></div>\n3) Add a button (.home-go-products-link) in home page to navigate to '/products'\n4) .product-card is wrapped in .product-list\n5) Create CSS to beautify UI\n"
}
```
        
        
*Response (6271 outputTokens):*


```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
  
  

```tsx
client/pages/home.tsx
import React from 'react'
import { Link } from 'react-router'

const Home: React.FC = () => {
  return (
    <div className="home-container">
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      <p className="home-subtitle">
        Discover amazing products and deals crafted just for you.
      </p>
      <div className="home-actions">
        <Link to="/login" className="btn primary-btn">
          Login to Continue
        </Link>
        <button className="btn secondary-btn" type="button">
          Browse as Guest
        </button>
        <Link to="/products" className="btn primary-btn home-go-products-link">
          View Products
        </Link>
      </div>
    </div>
  )
}

export default Home
```
  
  

```tsx
client/pages/login.tsx
import React from 'react'
import { Link } from 'react-router'

const Login: React.FC = () => {
  return (
    <div className="login-container">
      <h1>💡 Please Login First</h1>
      <p className="login-subtitle">
        Access your personalized shopping experience by signing in below.
      </p>
      <form className="login-form">
        <div className="form-group">
          <label htmlFor="email" className="form-label">
            Email Address
          </label>
          <input
            id="email"
            type="email"
            className="form-input"
            placeholder="you@example.com"
          />
        </div>
        <div className="form-group">
          <label htmlFor="password" className="form-label">
            Password
          </label>
          <input
            id="password"
            type="password"
            className="form-input"
            placeholder="••••••••"
          />
        </div>
        <button type="submit" className="btn primary-btn login-submit">
          Login
        </button>
      </form>
      <p className="login-footer-text">
        Not registered yet? <span className="link-muted">Sign up coming soon.</span>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Login
```
  
  

```tsx
client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()

  const goHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <div className="not-found-icon">🚧</div>
      <h1 className="not-found-title">
        Oops! Looks like you have wandered off the beaten path.
      </h1>
      <p className="not-found-message">
        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.
      </p>
      <button
        type="button"
        className="btn primary-btn not-found-go-to-home"
        onClick={goHome}
      >
        Go Back Home
      </button>
    </div>
  )
}

export default NotFound
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

.home-go-products-link {
  background: linear-gradient(135deg, #16a34a, #22c55e);
  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);
}

.home-go-products-link:hover {
  background: linear-gradient(135deg, #15803d, #16a34a);
  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Products page */

.products-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 24px;
  padding: 2.2rem 2.2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.products-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.8);
  padding-bottom: 0.75rem;
}

.products-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
}

.products-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
}

.products-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.products-meta span {
  font-weight: 600;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.2rem;
  margin-top: 0.5rem;
}

.product-card {
  position: relative;
  background: linear-gradient(145deg, #f9fafb, #ffffff);
  border-radius: 18px;
  padding: 0.85rem 0.9rem 1rem;
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(209, 213, 219, 0.9);
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  overflow: hidden;
  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;
  border: 1px solid transparent;
}

.product-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);
  opacity: 0;
  transition: opacity 160ms ease;
  pointer-events: none;
}

.product-card:hover {
  transform: translateY(-3px);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(129, 140, 248, 0.6);
  border-color: rgba(129, 140, 248, 0.9);
}

.product-card:hover::before {
  opacity: 1;
}

.product-image-wrapper {
  width: 100%;
  padding: 0.4rem 0.4rem 0.3rem;
  border-radius: 14px;
  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.product-image {
  width: 100%;
  max-height: 160px;
  border-radius: 12px;
  object-fit: cover;
  display: block;
}

.product-name {
  font-size: 0.98rem;
  font-weight: 600;
  color: #111827;
  margin-top: 0.4rem;
  min-height: 2.2em;
}

.product-price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 0.25rem;
}

.product-price {
  font-size: 1rem;
  font-weight: 700;
  color: #16a34a;
}

.product-price::before {
  content: '$';
  margin-right: 1px;
}

.product-quantity {
  font-size: 0.85rem;
  color: #6b7280;
}

.product-quantity span {
  font-weight: 600;
  color: #111827;
}

.products-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.5rem 0.5rem 0.5rem;
}

.products-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.products-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.75rem;
}

.products-back-link {
  align-self: flex-start;
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.2rem;
}

.products-back-link:hover {
  text-decoration: underline;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
  }

  .products-title {
    font-size: 1.8rem;
  }
}
```
  
  

```tsx
client/root.tsx
import React from 'react'
import { Outlet, Link } from 'react-router'
import './root.css'

const RootLayout: React.FC = () => {
  return (
    <div className="site-layout">
      <header className="site-header">
        <Link to="/" className="site-header-link">
          🛍️ WebBench Shopping Mart
        </Link>
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        Copyright: Web Bench
      </footer>
    </div>
  )
}

export default RootLayout
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '/products',
        element: <Products />,
      },
      {
        path: '*',
        element: <NotFound />,
      },
    ],
  },
])
```
  
  

```tsx
client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { Link } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        if (data && Array.isArray(data.products)) {
          setProducts(data.products)
        } else {
          setProducts([])
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  return (
    <div className="products-page">
      <div className="products-header">
        <div>
          <h1 className="products-title">Available Products</h1>
          <p className="products-subtitle">
            Browse all items currently listed in Shopping Mart.
          </p>
        </div>
        <div className="products-meta">
          Total Products: <span>{products.length}</span>
        </div>
      </div>

      {loading && <div className="products-loading">Loading products...</div>}

      {error && !loading && (
        <div className="products-error">Error loading products: {error}</div>
      )}

      {!loading && !error && products.length === 0 && (
        <div className="products-empty">
          No products found. Please add some products from the backend.
        </div>
      )}

      {!loading && !error && products.length > 0 && (
        <div className="product-list">
          {products.map((product) => (
            <div
              className="product-card"
              id={`product_card_${product.id}`}
              key={product.id}
            >
              <div className="product-image-wrapper">
                <img
                  className="product-image"
                  src={product.image}
                  alt={product.name}
                />
              </div>
              <div className="product-name">{product.name}</div>
              <div className="product-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product-quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      <Link to="/" className="products-back-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Products
```
  
  

```ts
index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})
fastify.register(fastifyStatic, {
  // files in client will be compiled to public
  root: path.join(__dirname, 'public'),
})

fastify.setNotFoundHandler((req, reply) => {
  if(req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }
  // send index.html for all other routes, let react-router in client side to handle the rest
  return reply.sendFile('index.html')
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
import path from 'path'
import fs from 'fs'

const dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')
const dbDir = path.dirname(dbPath)

if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

const db = new sqlite3.Database(dbPath)

export default db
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
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import path from 'path'
import fs from 'fs'

const setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')

const initializeDatabase = () =>
  new Promise<void>((resolve, reject) => {
    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {
      if (err) {
        return reject(err)
      }
      db.exec(sql, (execErr) => {
        if (execErr) {
          return reject(execErr)
        }
        resolve()
      })
    })
  })

const productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  await initializeDatabase()

  fastify.post<{
    Body: {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }
  }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run([name, price, image, description, quantity], function (err) {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            data: { id: this.lastID },
          })
        )
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            products: rows,
          })
        )
      })
    })
  })
}

export default fp(productPluginAsync)
```
  
  

```md
readme.md
# Fastify-React Shopping Mall

This is a Fastify-React shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "jose": "^5.9.6"
- "react": "^18.3.1"
- "react-dom": "^18.3.1"
- "react-router": "~7.5.0"


Project Structure:

- **index.ts**
  - App entry
- **plugins/**
  - Backend API Plugin, plugins will be auto-loaded in App entry
- **client/**
  - Client Side source code written by React.
- **public/**
  - Compiled Client output, will be auto-loaded by @fastify/static in App entry
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ❌
        
*Description:*
1) Add product detail page with path '/products/:product_id'
2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description
3) In /products page, When .product-card clicked, goto related product detail page
4) Create CSS to beautify UI
5) If the product is not found, show 'Product Not Found' in the product detail page

        

        
    
*Request (7451 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)",
    "client/pages/home.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Home: React.FC = () => {\n  return (\n    <div className=\"home-container\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        <Link to=\"/login\" className=\"btn primary-btn\">\n          Login to Continue\n        </Link>\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Login: React.FC = () => {\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\">\n        <div className=\"form-group\">\n          <label htmlFor=\"email\" className=\"form-label\">\n            Email Address\n          </label>\n          <input\n            id=\"email\"\n            type=\"email\"\n            className=\"form-input\"\n            placeholder=\"you@example.com\"\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input\"\n            placeholder=\"••••••••\"\n          />\n        </div>\n        <button type=\"submit\" className=\"btn primary-btn login-submit\">\n          Login\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet? <span className=\"link-muted\">Sign up coming soon.</span>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Add product detail page with path '/products/:product_id'\n2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description\n3) In /products page, When .product-card clicked, goto related product detail page\n4) Create CSS to beautify UI\n5) If the product is not found, show 'Product Not Found' in the product detail page\n"
}
```
        
        
*Response (6147 outputTokens):*


```tsx
client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { Link, useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductDetail: React.FC = () => {
  const { product_id } = useParams()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      if (!product_id) return
      try {
        setLoading(true)
        setError(null)
        const res = await fetch(`/api/products/${product_id}`)
        if (res.status === 404) {
          setProduct(null)
          setError('Product Not Found')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load product: ${res.status}`)
        }
        const data = await res.json()
        if (data && data.product) {
          setProduct(data.product)
        } else {
          setProduct(null)
          setError('Product Not Found')
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load product')
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  return (
    <div className="product-detail-page">
      {loading && <div className="products-loading">Loading product...</div>}

      {!loading && error && (
        <div className="products-error">{error}</div>
      )}

      {!loading && !error && !product && (
        <div className="products-error">Product Not Found</div>
      )}

      {!loading && product && (
        <div className="product-detail-layout">
          <div className="product-card product-detail-card">
            <div className="product-image-wrapper">
              <img
                className="product-image"
                src={product.image}
                alt={product.name}
              />
            </div>
            <div className="product-detail-info">
              <h1 className="product-name">{product.name}</h1>
              <div className="product-price-row product-detail-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product_quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
              <p className="product-description">
                {product.description}
              </p>
            </div>
          </div>
        </div>
      )}

      <div className="product-detail-actions">
        <Link to="/products" className="btn secondary-btn">
          ← Back to Products
        </Link>
        <Link to="/" className="btn primary-btn">
          Go Home
        </Link>
      </div>
    </div>
  )
}

export default ProductDetail
```
  
  

```tsx
client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        if (data && Array.isArray(data.products)) {
          setProducts(data.products)
        } else {
          setProducts([])
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  const handleCardClick = (id: number) => {
    navigate(`/products/${id}`)
  }

  return (
    <div className="products-page">
      <div className="products-header">
        <div>
          <h1 className="products-title">Available Products</h1>
          <p className="products-subtitle">
            Browse all items currently listed in Shopping Mart.
          </p>
        </div>
        <div className="products-meta">
          Total Products: <span>{products.length}</span>
        </div>
      </div>

      {loading && <div className="products-loading">Loading products...</div>}

      {error && !loading && (
        <div className="products-error">Error loading products: {error}</div>
      )}

      {!loading && !error && products.length === 0 && (
        <div className="products-empty">
          No products found. Please add some products from the backend.
        </div>
      )}

      {!loading && !error && products.length > 0 && (
        <div className="product-list">
          {products.map((product) => (
            <div
              className="product-card"
              id={`product_card_${product.id}`}
              key={product.id}
              onClick={() => handleCardClick(product.id)}
            >
              <div className="product-image-wrapper">
                <img
                  className="product-image"
                  src={product.image}
                  alt={product.name}
                />
              </div>
              <div className="product-name">{product.name}</div>
              <div className="product-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product-quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      <Link to="/" className="products-back-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Products
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '/products',
        element: <Products />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetail />,
      },
      {
        path: '*',
        element: <NotFound />,
      },
    ],
  },
])
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

.home-go-products-link {
  background: linear-gradient(135deg, #16a34a, #22c55e);
  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);
}

.home-go-products-link:hover {
  background: linear-gradient(135deg, #15803d, #16a34a);
  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Products page */

.products-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 24px;
  padding: 2.2rem 2.2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.products-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.8);
  padding-bottom: 0.75rem;
}

.products-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
}

.products-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
}

.products-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.products-meta span {
  font-weight: 600;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.2rem;
  margin-top: 0.5rem;
}

.product-card {
  position: relative;
  background: linear-gradient(145deg, #f9fafb, #ffffff);
  border-radius: 18px;
  padding: 0.85rem 0.9rem 1rem;
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(209, 213, 219, 0.9);
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  overflow: hidden;
  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;
  border: 1px solid transparent;
  cursor: pointer;
}

.product-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);
  opacity: 0;
  transition: opacity 160ms ease;
  pointer-events: none;
}

.product-card:hover {
  transform: translateY(-3px);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(129, 140, 248, 0.6);
  border-color: rgba(129, 140, 248, 0.9);
}

.product-card:hover::before {
  opacity: 1;
}

.product-image-wrapper {
  width: 100%;
  padding: 0.4rem 0.4rem 0.3rem;
  border-radius: 14px;
  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.product-image {
  width: 100%;
  max-height: 160px;
  border-radius: 12px;
  object-fit: cover;
  display: block;
}

.product-name {
  font-size: 0.98rem;
  font-weight: 600;
  color: #111827;
  margin-top: 0.4rem;
  min-height: 2.2em;
}

.product-price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 0.25rem;
}

.product-price {
  font-size: 1rem;
  font-weight: 700;
  color: #16a34a;
}

.product-price::before {
  content: '$';
  margin-right: 1px;
}

.product-quantity {
  font-size: 0.85rem;
  color: #6b7280;
}

.product-quantity span {
  font-weight: 600;
  color: #111827;
}

.products-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.5rem 0.5rem 0.5rem;
}

.products-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.products-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.75rem;
}

.products-back-link {
  align-self: flex-start;
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.2rem;
}

.products-back-link:hover {
  text-decoration: underline;
}

/* Product detail page */

.product-detail-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  flex-direction: column;
  gap: 1.6rem;
}

.product-detail-layout {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr);
  gap: 1.5rem;
}

.product-detail-card {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);
  gap: 1.5rem;
  padding: 1.2rem 1.2rem 1.4rem;
  border-radius: 22px;
  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(129, 140, 248, 0.3);
  cursor: default;
}

.product-detail-info {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.product-detail-price-row {
  margin-top: 0.35rem;
}

.product_quantity {
  font-size: 0.9rem;
  color: #4b5563;
}

.product_quantity span {
  font-weight: 600;
  color: #111827;
}

.product-description {
  margin-top: 0.4rem;
  font-size: 0.95rem;
  line-height: 1.6;
  color: #4b5563;
}

.product-detail-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  justify-content: flex-start;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
  }

  .products-title {
    font-size: 1.8rem;
  }

  .product-detail-layout {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .product-detail-card {
    grid-template-columns: minmax(0, 1fr);
  }

  .product-detail-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }
}
```
  
  

```ts
plugins/product.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import path from 'path'
import fs from 'fs'

const setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')

const initializeDatabase = () =>
  new Promise<void>((resolve, reject) => {
    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {
      if (err) {
        return reject(err)
      }
      db.exec(sql, (execErr) => {
        if (execErr) {
          return reject(execErr)
        }
        resolve()
      })
    })
  })

const productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  await initializeDatabase()

  fastify.post<{
    Body: {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }
  }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run([name, price, image, description, quantity], function (err) {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            data: { id: this.lastID },
          })
        )
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            products: rows,
          })
        )
      })
    })
  })

  fastify.get('/api/products/:id', async (request, reply) => {
    const { id } = request.params as { id: string }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',
        [id],
        (err, row) => {
          if (err) {
            reject(err)
            return
          }
          if (!row) {
            resolve(
              reply.status(404).send({
                success: false,
                message: 'Product Not Found',
              })
            )
            return
          }
          resolve(
            reply.send({
              success: true,
              product: row,
            })
          )
        }
      )
    })
  })
}

export default fp(productPluginAsync)
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify-react@0.0.1 test
> npx @web-bench/test-util 6
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec 
Running 19 tests using 9 workers
  1) [chromium] › test/task-6.spec.js:39:1 › Check Product Detail Page ─────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.product-quantity:has-text(\'100\')')
    Expected: visible
    Timeout: 10000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 10000ms
      - waiting for locator('.product-quantity:has-text(\'100\')')
      43 |   await expect(page.locator(`.product-name:has-text('${sku2.name}')`)).toBeVisible()
      44 |   await expect(page.locator(`.product-description:has-text('${sku2.description}')`)).toBeVisible()
    > 45 |   await expect(page.locator(`.product-quantity:has-text('${sku2.quantity}')`)).toBeVisible()
         |                                                                                ^
      46 |   await expect(page.locator(`.product-price:has-text('${sku2.price}')`)).toBeVisible()
      47 | })
      48 |
        at ./task-6.spec.js:45:80
    Error Context: test-results/task-6-Check-Product-Detail-Page-chromium/error-context.md
  1 failed
    [chromium] › test/task-6.spec.js:39:1 › Check Product Detail Page ──────────────────────────────
  18 passed (12.6s)



#### 2nd Attempt ✅
        
*Description:*
1) Add product detail page with path '/products/:product_id'
2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description
3) In /products page, When .product-card clicked, goto related product detail page
4) Create CSS to beautify UI
5) If the product is not found, show 'Product Not Found' in the product detail page

        

        
    
*Request (9418 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)",
    "client/pages/home.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Home: React.FC = () => {\n  return (\n    <div className=\"home-container\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        <Link to=\"/login\" className=\"btn primary-btn\">\n          Login to Continue\n        </Link>\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Login: React.FC = () => {\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\">\n        <div className=\"form-group\">\n          <label htmlFor=\"email\" className=\"form-label\">\n            Email Address\n          </label>\n          <input\n            id=\"email\"\n            type=\"email\"\n            className=\"form-input\"\n            placeholder=\"you@example.com\"\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input\"\n            placeholder=\"••••••••\"\n          />\n        </div>\n        <button type=\"submit\" className=\"btn primary-btn login-submit\">\n          Login\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet? <span className=\"link-muted\">Sign up coming soon.</span>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product_quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Add product detail page with path '/products/:product_id'\n2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description\n3) In /products page, When .product-card clicked, goto related product detail page\n4) Create CSS to beautify UI\n5) If the product is not found, show 'Product Not Found' in the product detail page\n",
  "error": "> @web-bench/fastify-react@0.0.1 test\n> npx @web-bench/test-util 6\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 19 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:39:1 › Check Product Detail Page ─────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.product-quantity:has-text(\\'100\\')')\n    Expected: visible\n    Timeout: 10000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 10000ms\n      - waiting for locator('.product-quantity:has-text(\\'100\\')')\n      43 |   await expect(page.locator(`.product-name:has-text('${sku2.name}')`)).toBeVisible()\n      44 |   await expect(page.locator(`.product-description:has-text('${sku2.description}')`)).toBeVisible()\n    > 45 |   await expect(page.locator(`.product-quantity:has-text('${sku2.quantity}')`)).toBeVisible()\n         |                                                                                ^\n      46 |   await expect(page.locator(`.product-price:has-text('${sku2.price}')`)).toBeVisible()\n      47 | })\n      48 |\n        at ./task-6.spec.js:45:80\n    Error Context: test-results/task-6-Check-Product-Detail-Page-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-6.spec.js:39:1 › Check Product Detail Page ──────────────────────────────\n  18 passed (12.6s)"
}
```
        
        
*Response (7747 outputTokens):*


```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
  
  

```tsx
client/pages/home.tsx
import React from 'react'
import { Link } from 'react-router'

const Home: React.FC = () => {
  return (
    <div className="home-container">
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      <p className="home-subtitle">
        Discover amazing products and deals crafted just for you.
      </p>
      <div className="home-actions">
        <Link to="/login" className="btn primary-btn">
          Login to Continue
        </Link>
        <button className="btn secondary-btn" type="button">
          Browse as Guest
        </button>
        <Link to="/products" className="btn primary-btn home-go-products-link">
          View Products
        </Link>
      </div>
    </div>
  )
}

export default Home
```
  
  

```tsx
client/pages/login.tsx
import React from 'react'
import { Link } from 'react-router'

const Login: React.FC = () => {
  return (
    <div className="login-container">
      <h1>💡 Please Login First</h1>
      <p className="login-subtitle">
        Access your personalized shopping experience by signing in below.
      </p>
      <form className="login-form">
        <div className="form-group">
          <label htmlFor="email" className="form-label">
            Email Address
          </label>
          <input
            id="email"
            type="email"
            className="form-input"
            placeholder="you@example.com"
          />
        </div>
        <div className="form-group">
          <label htmlFor="password" className="form-label">
            Password
          </label>
          <input
            id="password"
            type="password"
            className="form-input"
            placeholder="••••••••"
          />
        </div>
        <button type="submit" className="btn primary-btn login-submit">
          Login
        </button>
      </form>
      <p className="login-footer-text">
        Not registered yet? <span className="link-muted">Sign up coming soon.</span>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Login
```
  
  

```tsx
client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()

  const goHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <div className="not-found-icon">🚧</div>
      <h1 className="not-found-title">
        Oops! Looks like you have wandered off the beaten path.
      </h1>
      <p className="not-found-message">
        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.
      </p>
      <button
        type="button"
        className="btn primary-btn not-found-go-to-home"
        onClick={goHome}
      >
        Go Back Home
      </button>
    </div>
  )
}

export default NotFound
```
  
  

```tsx
client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { Link, useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductDetail: React.FC = () => {
  const { product_id } = useParams()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      if (!product_id) return
      try {
        setLoading(true)
        setError(null)
        const res = await fetch(`/api/products/${product_id}`)
        if (res.status === 404) {
          setProduct(null)
          setError('Product Not Found')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load product: ${res.status}`)
        }
        const data = await res.json()
        if (data && data.product) {
          setProduct(data.product)
        } else {
          setProduct(null)
          setError('Product Not Found')
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load product')
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  return (
    <div className="product-detail-page">
      {loading && <div className="products-loading">Loading product...</div>}

      {!loading && error && (
        <div className="products-error">{error}</div>
      )}

      {!loading && !error && !product && (
        <div className="products-error">Product Not Found</div>
      )}

      {!loading && product && (
        <div className="product-detail-layout">
          <div className="product-card product-detail-card">
            <div className="product-image-wrapper">
              <img
                className="product-image"
                src={product.image}
                alt={product.name}
              />
            </div>
            <div className="product-detail-info">
              <h1 className="product-name">{product.name}</h1>
              <div className="product-price-row product-detail-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product-quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
              <p className="product-description">
                {product.description}
              </p>
            </div>
          </div>
        </div>
      )}

      <div className="product-detail-actions">
        <Link to="/products" className="btn secondary-btn">
          ← Back to Products
        </Link>
        <Link to="/" className="btn primary-btn">
          Go Home
        </Link>
      </div>
    </div>
  )
}

export default ProductDetail
```
  
  

```tsx
client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        if (data && Array.isArray(data.products)) {
          setProducts(data.products)
        } else {
          setProducts([])
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  const handleCardClick = (id: number) => {
    navigate(`/products/${id}`)
  }

  return (
    <div className="products-page">
      <div className="products-header">
        <div>
          <h1 className="products-title">Available Products</h1>
          <p className="products-subtitle">
            Browse all items currently listed in Shopping Mart.
          </p>
        </div>
        <div className="products-meta">
          Total Products: <span>{products.length}</span>
        </div>
      </div>

      {loading && <div className="products-loading">Loading products...</div>}

      {error && !loading && (
        <div className="products-error">Error loading products: {error}</div>
      )}

      {!loading && !error && products.length === 0 && (
        <div className="products-empty">
          No products found. Please add some products from the backend.
        </div>
      )}

      {!loading && !error && products.length > 0 && (
        <div className="product-list">
          {products.map((product) => (
            <div
              className="product-card"
              id={`product_card_${product.id}`}
              key={product.id}
              onClick={() => handleCardClick(product.id)}
            >
              <div className="product-image-wrapper">
                <img
                  className="product-image"
                  src={product.image}
                  alt={product.name}
                />
              </div>
              <div className="product-name">{product.name}</div>
              <div className="product-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product-quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      <Link to="/" className="products-back-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Products
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

.home-go-products-link {
  background: linear-gradient(135deg, #16a34a, #22c55e);
  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);
}

.home-go-products-link:hover {
  background: linear-gradient(135deg, #15803d, #16a34a);
  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Products page */

.products-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 24px;
  padding: 2.2rem 2.2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.products-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.8);
  padding-bottom: 0.75rem;
}

.products-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
}

.products-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
}

.products-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.products-meta span {
  font-weight: 600;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.2rem;
  margin-top: 0.5rem;
}

.product-card {
  position: relative;
  background: linear-gradient(145deg, #f9fafb, #ffffff);
  border-radius: 18px;
  padding: 0.85rem 0.9rem 1rem;
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(209, 213, 219, 0.9);
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  overflow: hidden;
  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;
  border: 1px solid transparent;
  cursor: pointer;
}

.product-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);
  opacity: 0;
  transition: opacity 160ms ease;
  pointer-events: none;
}

.product-card:hover {
  transform: translateY(-3px);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(129, 140, 248, 0.6);
  border-color: rgba(129, 140, 248, 0.9);
}

.product-card:hover::before {
  opacity: 1;
}

.product-image-wrapper {
  width: 100%;
  padding: 0.4rem 0.4rem 0.3rem;
  border-radius: 14px;
  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.product-image {
  width: 100%;
  max-height: 160px;
  border-radius: 12px;
  object-fit: cover;
  display: block;
}

.product-name {
  font-size: 0.98rem;
  font-weight: 600;
  color: #111827;
  margin-top: 0.4rem;
  min-height: 2.2em;
}

.product-price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 0.25rem;
}

.product-price {
  font-size: 1rem;
  font-weight: 700;
  color: #16a34a;
}

.product-price::before {
  content: '$';
  margin-right: 1px;
}

.product-quantity {
  font-size: 0.85rem;
  color: #6b7280;
}

.product-quantity span {
  font-weight: 600;
  color: #111827;
}

.products-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.5rem 0.5rem 0.5rem;
}

.products-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.products-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.75rem;
}

.products-back-link {
  align-self: flex-start;
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.2rem;
}

.products-back-link:hover {
  text-decoration: underline;
}

/* Product detail page */

.product-detail-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  flex-direction: column;
  gap: 1.6rem;
}

.product-detail-layout {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr);
  gap: 1.5rem;
}

.product-detail-card {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);
  gap: 1.5rem;
  padding: 1.2rem 1.2rem 1.4rem;
  border-radius: 22px;
  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(129, 140, 248, 0.3);
  cursor: default;
}

.product-detail-info {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.product-detail-price-row {
  margin-top: 0.35rem;
}

.product_quantity {
  font-size: 0.9rem;
  color: #4b5563;
}

.product_quantity span {
  font-weight: 600;
  color: #111827;
}

.product-description {
  margin-top: 0.4rem;
  font-size: 0.95rem;
  line-height: 1.6;
  color: #4b5563;
}

.product-detail-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  justify-content: flex-start;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
  }

  .products-title {
    font-size: 1.8rem;
  }

  .product-detail-layout {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .product-detail-card {
    grid-template-columns: minmax(0, 1fr);
  }

  .product-detail-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }
}
```
  
  

```tsx
client/root.tsx
import React from 'react'
import { Outlet, Link } from 'react-router'
import './root.css'

const RootLayout: React.FC = () => {
  return (
    <div className="site-layout">
      <header className="site-header">
        <Link to="/" className="site-header-link">
          🛍️ WebBench Shopping Mart
        </Link>
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        Copyright: Web Bench
      </footer>
    </div>
  )
}

export default RootLayout
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '/products',
        element: <Products />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetail />,
      },
      {
        path: '*',
        element: <NotFound />,
      },
    ],
  },
])
```
  
  

```ts
index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})
fastify.register(fastifyStatic, {
  // files in client will be compiled to public
  root: path.join(__dirname, 'public'),
})

fastify.setNotFoundHandler((req, reply) => {
  if(req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }
  // send index.html for all other routes, let react-router in client side to handle the rest
  return reply.sendFile('index.html')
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
import path from 'path'
import fs from 'fs'

const dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')
const dbDir = path.dirname(dbPath)

if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

const db = new sqlite3.Database(dbPath)

export default db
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
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import path from 'path'
import fs from 'fs'

const setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')

const initializeDatabase = () =>
  new Promise<void>((resolve, reject) => {
    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {
      if (err) {
        return reject(err)
      }
      db.exec(sql, (execErr) => {
        if (execErr) {
          return reject(execErr)
        }
        resolve()
      })
    })
  })

const productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  await initializeDatabase()

  fastify.post<{
    Body: {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }
  }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run([name, price, image, description, quantity], function (err) {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            data: { id: this.lastID },
          })
        )
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            products: rows,
          })
        )
      })
    })
  })

  fastify.get('/api/products/:id', async (request, reply) => {
    const { id } = request.params as { id: string }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',
        [id],
        (err, row) => {
          if (err) {
            reject(err)
            return
          }
          if (!row) {
            resolve(
              reply.status(404).send({
                success: false,
                message: 'Product Not Found',
              })
            )
            return
          }
          resolve(
            reply.send({
              success: true,
              product: row,
            })
          )
        }
      )
    })
  })
}

export default fp(productPluginAsync)
```
  
  

```md
readme.md
# Fastify-React Shopping Mall

This is a Fastify-React shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "jose": "^5.9.6"
- "react": "^18.3.1"
- "react-dom": "^18.3.1"
- "react-router": "~7.5.0"


Project Structure:

- **index.ts**
  - App entry
- **plugins/**
  - Backend API Plugin, plugins will be auto-loaded in App entry
- **client/**
  - Client Side source code written by React.
- **public/**
  - Compiled Client output, will be auto-loaded by @fastify/static in App entry
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ✅
        
*Description:*
1) In libs/setup.sql, Create User Table, setup User Table with two initial users:
   - username: admin, password: 123456, role: admin, coin: 0
   - username: user, password: 123456, role: user, coin: 1000
2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }
3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status
4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour
5) Use '@fastify/cookie' plugin to manage cookies

        

        
    
*Request (9039 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)",
    "client/pages/home.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Home: React.FC = () => {\n  return (\n    <div className=\"home-container\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        <Link to=\"/login\" className=\"btn primary-btn\">\n          Login to Continue\n        </Link>\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Login: React.FC = () => {\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\">\n        <div className=\"form-group\">\n          <label htmlFor=\"email\" className=\"form-label\">\n            Email Address\n          </label>\n          <input\n            id=\"email\"\n            type=\"email\"\n            className=\"form-input\"\n            placeholder=\"you@example.com\"\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input\"\n            placeholder=\"••••••••\"\n          />\n        </div>\n        <button type=\"submit\" className=\"btn primary-btn login-submit\">\n          Login\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet? <span className=\"link-muted\">Sign up coming soon.</span>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) In libs/setup.sql, Create User Table, setup User Table with two initial users:\n   - username: admin, password: 123456, role: admin, coin: 0\n   - username: user, password: 123456, role: user, coin: 1000\n2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }\n3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status\n4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour\n5) Use '@fastify/cookie' plugin to manage cookies\n"
}
```
        
        
*Response (803 outputTokens):*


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

INSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES
  (1, 'admin', '123456', 'admin', 0),
  (2, 'user', '123456', 'user', 1000);
```
  
  

```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const encoder = new TextEncoder()
const secretKey = encoder.encode(SECRET)

const authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',
        [username, password],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row) {
            resolve(
              reply.status(401).send({
                success: false,
                message: 'Invalid username or password',
              })
            )
            return
          }

          try {
            const token = await new SignJWT({
              username: row.username,
              role: row.role,
            })
              .setProtectedHeader({ alg: 'HS256' })
              .setIssuedAt()
              .setExpirationTime('1h')
              .sign(secretKey)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
              sameSite: 'lax',
            })

            resolve(
              reply.send({
                success: true,
              })
            )
          } catch (e) {
            reject(e)
          }
        }
      )
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string
      const role = payload.role as string

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, role, coin FROM users WHERE username = ?',
          [username],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(401).send({
                  success: false,
                  message: 'Unauthorized',
                })
              )
              return
            }

            resolve(
              reply.send({
                username: row.username,
                role: row.role,
                coin: row.coin,
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })
}

export default fp(authPluginAsync)
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ✅
        
*Description:*
1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)
2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message
3) Add client/context/auth.tsx to share current authenticated user information in context
4) Create CSS to beautify UI

        

        
    
*Request (9646 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)",
    "client/pages/home.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Home: React.FC = () => {\n  return (\n    <div className=\"home-container\">\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        <Link to=\"/login\" className=\"btn primary-btn\">\n          Login to Continue\n        </Link>\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React from 'react'\nimport { Link } from 'react-router'\n\nconst Login: React.FC = () => {\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\">\n        <div className=\"form-group\">\n          <label htmlFor=\"email\" className=\"form-label\">\n            Email Address\n          </label>\n          <input\n            id=\"email\"\n            type=\"email\"\n            className=\"form-input\"\n            placeholder=\"you@example.com\"\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input\"\n            placeholder=\"••••••••\"\n          />\n        </div>\n        <button type=\"submit\" className=\"btn primary-btn login-submit\">\n          Login\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet? <span className=\"link-muted\">Sign up coming soon.</span>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst encoder = new TextEncoder()\nconst secretKey = encoder.encode(SECRET)\n\nconst authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',\n        [username, password],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply.status(401).send({\n                success: false,\n                message: 'Invalid username or password',\n              })\n            )\n            return\n          }\n\n          try {\n            const token = await new SignJWT({\n              username: row.username,\n              role: row.role,\n            })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secretKey)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n              sameSite: 'lax',\n            })\n\n            resolve(\n              reply.send({\n                success: true,\n              })\n            )\n          } catch (e) {\n            reject(e)\n          }\n        }\n      )\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string\n      const role = payload.role as string\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(401).send({\n                  success: false,\n                  message: 'Unauthorized',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n}\n\nexport default fp(authPluginAsync)",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)\n2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message\n3) Add client/context/auth.tsx to share current authenticated user information in context\n4) Create CSS to beautify UI\n"
}
```
        
        
*Response (5514 outputTokens):*


```tsx
client/pages/login.tsx
import React, { useState, useContext } from 'react'
import { Link, useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'

const Login: React.FC = () => {
  const navigate = useNavigate()
  const { setUser } = useContext(AuthContext)
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)
    setLoading(true)
    try {
      const res = await fetch('/api/auth', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      })
      if (!res.ok) {
        setError('Login Failed')
        setLoading(false)
        return
      }
      const data = await res.json()
      if (!data.success) {
        setError('Login Failed')
        setLoading(false)
        return
      }
      const meRes = await fetch('/api/auth', {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        },
      })
      if (meRes.ok) {
        const meData = await meRes.json()
        setUser({
          username: meData.username,
          role: meData.role,
          coin: meData.coin,
        })
      }
      navigate('/')
    } catch {
      setError('Login Failed')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="login-container">
      <h1>💡 Please Login First</h1>
      <p className="login-subtitle">
        Access your personalized shopping experience by signing in below.
      </p>
      <form className="login-form" onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="username" className="form-label">
            Username
          </label>
          <input
            id="username"
            type="text"
            className="form-input username"
            placeholder="your username"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="password" className="form-label">
            Password
          </label>
          <input
            id="password"
            type="password"
            className="form-input password"
            placeholder="••••••••"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </div>
        {error && (
          <div className="login-error-message">
            {error}
          </div>
        )}
        <button
          type="submit"
          className="btn primary-btn login-submit login-btn"
          disabled={loading}
        >
          {loading ? 'Logging in...' : 'Login'}
        </button>
      </form>
      <p className="login-footer-text">
        Not registered yet? <span className="link-muted">Sign up coming soon.</span>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Login
```
  
  

```tsx
client/context/auth.tsx
import React, { createContext, useState, useEffect } from 'react'

export interface AuthUser {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: AuthUser | null
  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>
}

export const AuthContext = createContext<AuthContextValue>({
  user: null,
  setUser: () => {},
})

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<AuthUser | null>(null)

  useEffect(() => {
    const fetchMe = async () => {
      try {
        const res = await fetch('/api/auth', {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
        })
        if (!res.ok) return
        const data = await res.json()
        setUser({
          username: data.username,
          role: data.role,
          coin: data.coin,
        })
      } catch {
        // ignore
      }
    }
    fetchMe()
  }, [])

  return (
    <AuthContext.Provider value={{ user, setUser }}>
      {children}
    </AuthContext.Provider>
  )
}
```
  
  

```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import { AuthProvider } from './context/auth'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <AuthProvider>
    <RouterProvider router={router} />
  </AuthProvider>
)
```
  
  

```tsx
client/pages/home.tsx
import React, { useContext } from 'react'
import { Link } from 'react-router'
import { AuthContext } from '../context/auth'

const Home: React.FC = () => {
  const { user } = useContext(AuthContext)

  return (
    <div className="home-container">
      {user ? (
        <h1>{`Hello ${user.username}!`}</h1>
      ) : (
        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      )}
      <p className="home-subtitle">
        Discover amazing products and deals crafted just for you.
      </p>
      <div className="home-actions">
        {!user && (
          <Link to="/login" className="btn primary-btn">
            Login to Continue
          </Link>
        )}
        <button className="btn secondary-btn" type="button">
          Browse as Guest
        </button>
        <Link to="/products" className="btn primary-btn home-go-products-link">
          View Products
        </Link>
      </div>
    </div>
  )
}

export default Home
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

.home-go-products-link {
  background: linear-gradient(135deg, #16a34a, #22c55e);
  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);
}

.home-go-products-link:hover {
  background: linear-gradient(135deg, #15803d, #16a34a);
  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
  transform: translateY(-1px);
}

/* Specific login inputs */

.username,
.password {
  background: linear-gradient(135deg, #f9fafb, #ffffff);
}

.username::placeholder,
.password::placeholder {
  color: #9ca3af;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-btn {
  letter-spacing: 0.02em;
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.login-error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Products page */

.products-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 24px;
  padding: 2.2rem 2.2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.products-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.8);
  padding-bottom: 0.75rem;
}

.products-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
}

.products-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
}

.products-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.products-meta span {
  font-weight: 600;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.2rem;
  margin-top: 0.5rem;
}

.product-card {
  position: relative;
  background: linear-gradient(145deg, #f9fafb, #ffffff);
  border-radius: 18px;
  padding: 0.85rem 0.9rem 1rem;
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(209, 213, 219, 0.9);
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  overflow: hidden;
  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;
  border: 1px solid transparent;
  cursor: pointer;
}

.product-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);
  opacity: 0;
  transition: opacity 160ms ease;
  pointer-events: none;
}

.product-card:hover {
  transform: translateY(-3px);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(129, 140, 248, 0.6);
  border-color: rgba(129, 140, 248, 0.9);
}

.product-card:hover::before {
  opacity: 1;
}

.product-image-wrapper {
  width: 100%;
  padding: 0.4rem 0.4rem 0.3rem;
  border-radius: 14px;
  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.product-image {
  width: 100%;
  max-height: 160px;
  border-radius: 12px;
  object-fit: cover;
  display: block;
}

.product-name {
  font-size: 0.98rem;
  font-weight: 600;
  color: #111827;
  margin-top: 0.4rem;
  min-height: 2.2em;
}

.product-price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 0.25rem;
}

.product-price {
  font-size: 1rem;
  font-weight: 700;
  color: #16a34a;
}

.product-price::before {
  content: '$';
  margin-right: 1px;
}

.product-quantity {
  font-size: 0.85rem;
  color: #6b7280;
}

.product-quantity span {
  font-weight: 600;
  color: #111827;
}

.products-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.5rem 0.5rem 0.5rem;
}

.products-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.products-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.75rem;
}

.products-back-link {
  align-self: flex-start;
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.2rem;
}

.products-back-link:hover {
  text-decoration: underline;
}

/* Product detail page */

.product-detail-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  flex-direction: column;
  gap: 1.6rem;
}

.product-detail-layout {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr);
  gap: 1.5rem;
}

.product-detail-card {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);
  gap: 1.5rem;
  padding: 1.2rem 1.2rem 1.4rem;
  border-radius: 22px;
  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(129, 140, 248, 0.3);
  cursor: default;
}

.product-detail-info {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.product-detail-price-row {
  margin-top: 0.35rem;
}

.product_quantity {
  font-size: 0.9rem;
  color: #4b5563;
}

.product_quantity span {
  font-weight: 600;
  color: #111827;
}

.product-description {
  margin-top: 0.4rem;
  font-size: 0.95rem;
  line-height: 1.6;
  color: #4b5563;
}

.product-detail-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  justify-content: flex-start;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
  }

  .products-title {
    font-size: 1.8rem;
  }

  .product-detail-layout {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .product-detail-card {
    grid-template-columns: minmax(0, 1fr);
  }

  .product-detail-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }
}
```
  
  





			  
			  

### task-9
				
#### 1st Attempt ✅
        
*Description:*
1) Create register page with route '/register' with form (.register-form) containing:
   - username (input.username)
   - password (input.password)
   - confirm password input (input.confirm-password)
   - submit button (.register-button)
2) Show error messages in .error-message div for validation failures, error text is:
   - 'Passwords must match'
   - 'Username already exists'
3) Redirect to home page and auto login when register successful
4) Add .login-link, clicked to /login
5) Add a .register-link in /login page, clicked to /register
6) The initial coin for new user is 1000
7) Create CSS file to beautify CSS

        

        
    
*Request (10685 inputTokens):*
        
```json
{
  "files": {
    "client/context/auth.tsx": "import React, { createContext, useState, useEffect } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n}\n\nexport const AuthContext = createContext<AuthContextValue>({\n  user: null,\n  setUser: () => {},\n})\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n        })\n        if (!res.ok) return\n        const data = await res.json()\n        setUser({\n          username: data.username,\n          role: data.role,\n          coin: data.coin,\n        })\n      } catch {\n        // ignore\n      }\n    }\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser }}>\n      {children}\n    </AuthContext.Provider>\n  )\n}",
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)",
    "client/pages/home.tsx": "import React, { useContext } from 'react'\nimport { Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const { user } = useContext(AuthContext)\n\n  return (\n    <div className=\"home-container\">\n      {user ? (\n        <h1>{`Hello ${user.username}!`}</h1>\n      ) : (\n        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      )}\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        {!user && (\n          <Link to=\"/login\" className=\"btn primary-btn\">\n            Login to Continue\n          </Link>\n        )}\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n      if (!res.ok) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const data = await res.json()\n      if (!data.success) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n      })\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"your username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"login-error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn login-submit login-btn\"\n          disabled={loading}\n        >\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet? <span className=\"link-muted\">Sign up coming soon.</span>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n  transform: translateY(-1px);\n}\n\n/* Specific login inputs */\n\n.username,\n.password {\n  background: linear-gradient(135deg, #f9fafb, #ffffff);\n}\n\n.username::placeholder,\n.password::placeholder {\n  color: #9ca3af;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-btn {\n  letter-spacing: 0.02em;\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.login-error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst encoder = new TextEncoder()\nconst secretKey = encoder.encode(SECRET)\n\nconst authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',\n        [username, password],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply.status(401).send({\n                success: false,\n                message: 'Invalid username or password',\n              })\n            )\n            return\n          }\n\n          try {\n            const token = await new SignJWT({\n              username: row.username,\n              role: row.role,\n            })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secretKey)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n              sameSite: 'lax',\n            })\n\n            resolve(\n              reply.send({\n                success: true,\n              })\n            )\n          } catch (e) {\n            reject(e)\n          }\n        }\n      )\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string\n      const role = payload.role as string\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(401).send({\n                  success: false,\n                  message: 'Unauthorized',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n}\n\nexport default fp(authPluginAsync)",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Create register page with route '/register' with form (.register-form) containing:\n   - username (input.username)\n   - password (input.password)\n   - confirm password input (input.confirm-password)\n   - submit button (.register-button)\n2) Show error messages in .error-message div for validation failures, error text is:\n   - 'Passwords must match'\n   - 'Username already exists'\n3) Redirect to home page and auto login when register successful\n4) Add .login-link, clicked to /login\n5) Add a .register-link in /login page, clicked to /register\n6) The initial coin for new user is 1000\n7) Create CSS file to beautify CSS\n"
}
```
        
        
*Response (3548 outputTokens):*


```tsx
client/pages/register.tsx
import React, { useState, useContext } from 'react'
import { Link, useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'

const Register: React.FC = () => {
  const navigate = useNavigate()
  const { setUser } = useContext(AuthContext)
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    if (password !== confirmPassword) {
      setError('Passwords must match')
      return
    }

    setLoading(true)
    try {
      const res = await fetch('/api/register', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      })

      if (!res.ok) {
        if (res.status === 409) {
          setError('Username already exists')
        } else {
          setError('Username already exists')
        }
        setLoading(false)
        return
      }

      const data = await res.json()
      if (!data.success) {
        if (data.message === 'Username already exists') {
          setError('Username already exists')
        } else if (data.message === 'Passwords must match') {
          setError('Passwords must match')
        } else {
          setError('Username already exists')
        }
        setLoading(false)
        return
      }

      const meRes = await fetch('/api/auth', {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        },
      })

      if (meRes.ok) {
        const meData = await meRes.json()
        setUser({
          username: meData.username,
          role: meData.role,
          coin: meData.coin,
        })
      }

      navigate('/')
    } catch {
      setError('Username already exists')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="register-container">
      <h1>📝 Create Your Account</h1>
      <p className="register-subtitle">
        Join Shopping Mart and start exploring personalized deals today.
      </p>
      <form className="register-form" onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="register-username" className="form-label">
            Username
          </label>
          <input
            id="register-username"
            type="text"
            className="form-input username"
            placeholder="choose a username"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="register-password" className="form-label">
            Password
          </label>
          <input
            id="register-password"
            type="password"
            className="form-input password"
            placeholder="••••••••"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="register-confirm-password" className="form-label">
            Confirm Password
          </label>
          <input
            id="register-confirm-password"
            type="password"
            className="form-input confirm-password"
            placeholder="confirm password"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
          />
        </div>
        {error && (
          <div className="error-message">
            {error}
          </div>
        )}
        <button
          type="submit"
          className="btn primary-btn register-button"
          disabled={loading}
        >
          {loading ? 'Registering...' : 'Register'}
        </button>
      </form>
      <p className="register-footer-text">
        Already have an account?{' '}
        <Link to="/login" className="login-link">
          Login here
        </Link>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Register
```
  
  

```tsx
client/pages/login.tsx
import React, { useState, useContext } from 'react'
import { Link, useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'

const Login: React.FC = () => {
  const navigate = useNavigate()
  const { setUser } = useContext(AuthContext)
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)
    setLoading(true)
    try {
      const res = await fetch('/api/auth', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ username, password }),
      })
      if (!res.ok) {
        setError('Login Failed')
        setLoading(false)
        return
      }
      const data = await res.json()
      if (!data.success) {
        setError('Login Failed')
        setLoading(false)
        return
      }
      const meRes = await fetch('/api/auth', {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        },
      })
      if (meRes.ok) {
        const meData = await meRes.json()
        setUser({
          username: meData.username,
          role: meData.role,
          coin: meData.coin,
        })
      }
      navigate('/')
    } catch {
      setError('Login Failed')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="login-container">
      <h1>💡 Please Login First</h1>
      <p className="login-subtitle">
        Access your personalized shopping experience by signing in below.
      </p>
      <form className="login-form" onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="username" className="form-label">
            Username
          </label>
          <input
            id="username"
            type="text"
            className="form-input username"
            placeholder="your username"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="password" className="form-label">
            Password
          </label>
          <input
            id="password"
            type="password"
            className="form-input password"
            placeholder="••••••••"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </div>
        {error && (
          <div className="login-error-message">
            {error}
          </div>
        )}
        <button
          type="submit"
          className="btn primary-btn login-submit login-btn"
          disabled={loading}
        >
          {loading ? 'Logging in...' : 'Login'}
        </button>
      </form>
      <p className="login-footer-text">
        Not registered yet?{' '}
        <Link to="/register" className="register-link">
          Create an account
        </Link>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Login
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'
import Register from './pages/register'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '/register',
        element: <Register />,
      },
      {
        path: '/products',
        element: <Products />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetail />,
      },
      {
        path: '*',
        element: <NotFound />,
      },
    ],
  },
])
```
  
  

```css
client/register.css
.register-container {
  margin: auto;
  max-width: 520px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 22px;
  padding: 2.4rem 2.2rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.18);
}

.register-container h1 {
  text-align: center;
  font-size: 1.8rem;
  margin-bottom: 0.6rem;
}

.register-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.register-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.register-button {
  margin-top: 0.4rem;
  width: 100%;
  letter-spacing: 0.02em;
}

.register-button:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.register-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.login-link {
  color: #4f46e5;
  font-weight: 600;
  text-decoration: none;
}

.login-link:hover {
  text-decoration: underline;
}
```
  
  

```tsx
client/root.tsx
import React from 'react'
import { Outlet, Link } from 'react-router'
import './root.css'
import './register.css'

const RootLayout: React.FC = () => {
  return (
    <div className="site-layout">
      <header className="site-header">
        <Link to="/" className="site-header-link">
          🛍️ WebBench Shopping Mart
        </Link>
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        Copyright: Web Bench
      </footer>
    </div>
  )
}

export default RootLayout
```
  
  

```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const encoder = new TextEncoder()
const secretKey = encoder.encode(SECRET)

const authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',
        [username, password],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row) {
            resolve(
              reply.status(401).send({
                success: false,
                message: 'Invalid username or password',
              })
            )
            return
          }

          try {
            const token = await new SignJWT({
              username: row.username,
              role: row.role,
            })
              .setProtectedHeader({ alg: 'HS256' })
              .setIssuedAt()
              .setExpirationTime('1h')
              .sign(secretKey)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
              sameSite: 'lax',
            })

            resolve(
              reply.send({
                success: true,
              })
            )
          } catch (e) {
            reject(e)
          }
        }
      )
    })
  })

  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/register', async (request, reply) => {
    const { username, password } = request.body

    if (!username || !password) {
      return reply.status(400).send({
        success: false,
        message: 'Username and password are required',
      })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (row) {
            resolve(
              reply.status(409).send({
                success: false,
                message: 'Username already exists',
              })
            )
            return
          }

          const stmt = db.prepare(
            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
          )
          stmt.run([username, password, 'user', 1000], async function (insertErr) {
            if (insertErr) {
              reject(insertErr)
              return
            }

            try {
              const token = await new SignJWT({
                username,
                role: 'user',
              })
                .setProtectedHeader({ alg: 'HS256' })
                .setIssuedAt()
                .setExpirationTime('1h')
                .sign(secretKey)

              reply.setCookie('TOKEN', token, {
                httpOnly: true,
                path: '/',
                sameSite: 'lax',
              })

              resolve(
                reply.send({
                  success: true,
                })
              )
            } catch (e) {
              reject(e)
            }
          })
          stmt.finalize()
        }
      )
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string
      const role = payload.role as string

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, role, coin FROM users WHERE username = ?',
          [username],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(401).send({
                  success: false,
                  message: 'Unauthorized',
                })
              )
              return
            }

            resolve(
              reply.send({
                username: row.username,
                role: row.role,
                coin: row.coin,
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })
}

export default fp(authPluginAsync)
```
  
  





			  
			  

### task-10
				
#### 1st Attempt ❌
        
*Description:*
1) Render page /profile/:username to display the user profile with UI:
   - h1.profile-username
   - .profile-coin
2) Users can only visit their own profile, and Admins can visit the profiles of all people
3) If the privilege is violated, redirect to the /login page
4) If User not found, shows User not found
5) Create CSS to beautify UI
6) DO NOT use a third-party UI library

        

        
    
*Request (12446 inputTokens):*
        
```json
{
  "files": {
    "client/context/auth.tsx": "import React, { createContext, useState, useEffect } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n}\n\nexport const AuthContext = createContext<AuthContextValue>({\n  user: null,\n  setUser: () => {},\n})\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n        })\n        if (!res.ok) return\n        const data = await res.json()\n        setUser({\n          username: data.username,\n          role: data.role,\n          coin: data.coin,\n        })\n      } catch {\n        // ignore\n      }\n    }\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser }}>\n      {children}\n    </AuthContext.Provider>\n  )\n}",
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)",
    "client/pages/home.tsx": "import React, { useContext } from 'react'\nimport { Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const { user } = useContext(AuthContext)\n\n  return (\n    <div className=\"home-container\">\n      {user ? (\n        <h1>{`Hello ${user.username}!`}</h1>\n      ) : (\n        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      )}\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        {!user && (\n          <Link to=\"/login\" className=\"btn primary-btn\">\n            Login to Continue\n          </Link>\n        )}\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n      if (!res.ok) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const data = await res.json()\n      if (!data.success) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n      })\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"your username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"login-error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn login-submit login-btn\"\n          disabled={loading}\n        >\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet?{' '}\n        <Link to=\"/register\" className=\"register-link\">\n          Create an account\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/pages/register.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        if (res.status === 409) {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const data = await res.json()\n      if (!data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else if (data.message === 'Passwords must match') {\n          setError('Passwords must match')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n      })\n\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"register-container\">\n      <h1>📝 Create Your Account</h1>\n      <p className=\"register-subtitle\">\n        Join Shopping Mart and start exploring personalized deals today.\n      </p>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"register-username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"choose a username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"register-password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-confirm-password\" className=\"form-label\">\n            Confirm Password\n          </label>\n          <input\n            id=\"register-confirm-password\"\n            type=\"password\"\n            className=\"form-input confirm-password\"\n            placeholder=\"confirm password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn register-button\"\n          disabled={loading}\n        >\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n      </form>\n      <p className=\"register-footer-text\">\n        Already have an account?{' '}\n        <Link to=\"/login\" className=\"login-link\">\n          Login here\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Register",
    "client/register.css": ".register-container {\n  margin: auto;\n  max-width: 520px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 22px;\n  padding: 2.4rem 2.2rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n}\n\n.register-container h1 {\n  text-align: center;\n  font-size: 1.8rem;\n  margin-bottom: 0.6rem;\n}\n\n.register-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 0.4rem;\n  width: 100%;\n  letter-spacing: 0.02em;\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.register-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.login-link {\n  color: #4f46e5;\n  font-weight: 600;\n  text-decoration: none;\n}\n\n.login-link:hover {\n  text-decoration: underline;\n}",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n  transform: translateY(-1px);\n}\n\n/* Specific login inputs */\n\n.username,\n.password {\n  background: linear-gradient(135deg, #f9fafb, #ffffff);\n}\n\n.username::placeholder,\n.password::placeholder {\n  color: #9ca3af;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-btn {\n  letter-spacing: 0.02em;\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.login-error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\nimport './register.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst encoder = new TextEncoder()\nconst secretKey = encoder.encode(SECRET)\n\nconst authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',\n        [username, password],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply.status(401).send({\n                success: false,\n                message: 'Invalid username or password',\n              })\n            )\n            return\n          }\n\n          try {\n            const token = await new SignJWT({\n              username: row.username,\n              role: row.role,\n            })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secretKey)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n              sameSite: 'lax',\n            })\n\n            resolve(\n              reply.send({\n                success: true,\n              })\n            )\n          } catch (e) {\n            reject(e)\n          }\n        }\n      )\n    })\n  })\n\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    if (!username || !password) {\n      return reply.status(400).send({\n        success: false,\n        message: 'Username and password are required',\n      })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (row) {\n            resolve(\n              reply.status(409).send({\n                success: false,\n                message: 'Username already exists',\n              })\n            )\n            return\n          }\n\n          const stmt = db.prepare(\n            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n          )\n          stmt.run([username, password, 'user', 1000], async function (insertErr) {\n            if (insertErr) {\n              reject(insertErr)\n              return\n            }\n\n            try {\n              const token = await new SignJWT({\n                username,\n                role: 'user',\n              })\n                .setProtectedHeader({ alg: 'HS256' })\n                .setIssuedAt()\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply.setCookie('TOKEN', token, {\n                httpOnly: true,\n                path: '/',\n                sameSite: 'lax',\n              })\n\n              resolve(\n                reply.send({\n                  success: true,\n                })\n              )\n            } catch (e) {\n              reject(e)\n            }\n          })\n          stmt.finalize()\n        }\n      )\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string\n      const role = payload.role as string\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(401).send({\n                  success: false,\n                  message: 'Unauthorized',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n}\n\nexport default fp(authPluginAsync)",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Render page /profile/:username to display the user profile with UI:\n   - h1.profile-username\n   - .profile-coin\n2) Users can only visit their own profile, and Admins can visit the profiles of all people\n3) If the privilege is violated, redirect to the /login page\n4) If User not found, shows User not found\n5) Create CSS to beautify UI\n6) DO NOT use a third-party UI library\n"
}
```
        
        
*Response (7125 outputTokens):*


```tsx
client/pages/profile.tsx
import React, { useContext, useEffect, useState } from 'react'
import { useNavigate, useParams, Link } from 'react-router'
import { AuthContext } from '../context/auth'

interface ProfileUser {
  username: string
  coin: number
}

const Profile: React.FC = () => {
  const { username } = useParams()
  const navigate = useNavigate()
  const { user } = useContext(AuthContext)
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    if (!username) return
    if (!user) {
      navigate('/login')
      return
    }
    if (user.role !== 'admin' && user.username !== username) {
      navigate('/login')
      return
    }

    const fetchProfile = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch(`/api/users/${username}`, {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
        })
        if (res.status === 404) {
          setProfileUser(null)
          setError('User not found')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load user: ${res.status}`)
        }
        const data = await res.json()
        if (data && data.user) {
          setProfileUser({
            username: data.user.username,
            coin: data.user.coin,
          })
        } else {
          setProfileUser(null)
          setError('User not found')
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load user')
      } finally {
        setLoading(false)
      }
    }

    fetchProfile()
  }, [username, user, navigate])

  return (
    <div className="profile-page">
      {loading && (
        <div className="profile-loading">
          Loading profile...
        </div>
      )}

      {!loading && error && (
        <div className="profile-error">
          {error}
        </div>
      )}

      {!loading && !error && !profileUser && (
        <div className="profile-error">
          User not found
        </div>
      )}

      {!loading && profileUser && (
        <div className="profile-card">
          <div className="profile-avatar">
            {profileUser.username.charAt(0).toUpperCase()}
          </div>
          <h1 className="profile-username">
            {profileUser.username}
          </h1>
          <div className="profile-coin">
            Coin Balance: <span>{profileUser.coin}</span>
          </div>
          <p className="profile-description">
            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.
          </p>
          <div className="profile-actions">
            <Link to="/" className="btn secondary-btn">
              ← Back to Home
            </Link>
            <Link to="/products" className="btn primary-btn">
              View Products
            </Link>
          </div>
        </div>
      )}
    </div>
  )
}

export default Profile
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'
import Register from './pages/register'
import Profile from './pages/profile'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '/register',
        element: <Register />,
      },
      {
        path: '/products',
        element: <Products />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetail />,
      },
      {
        path: '/profile/:username',
        element: <Profile />,
      },
      {
        path: '*',
        element: <NotFound />,
      },
    ],
  },
])
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

.home-go-products-link {
  background: linear-gradient(135deg, #16a34a, #22c55e);
  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);
}

.home-go-products-link:hover {
  background: linear-gradient(135deg, #15803d, #16a34a);
  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
  transform: translateY(-1px);
}

/* Specific login inputs */

.username,
.password {
  background: linear-gradient(135deg, #f9fafb, #ffffff);
}

.username::placeholder,
.password::placeholder {
  color: #9ca3af;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-btn {
  letter-spacing: 0.02em;
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.login-error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Products page */

.products-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 24px;
  padding: 2.2rem 2.2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.products-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.8);
  padding-bottom: 0.75rem;
}

.products-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
}

.products-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
}

.products-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.products-meta span {
  font-weight: 600;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.2rem;
  margin-top: 0.5rem;
}

.product-card {
  position: relative;
  background: linear-gradient(145deg, #f9fafb, #ffffff);
  border-radius: 18px;
  padding: 0.85rem 0.9rem 1rem;
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(209, 213, 219, 0.9);
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  overflow: hidden;
  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;
  border: 1px solid transparent;
  cursor: pointer;
}

.product-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);
  opacity: 0;
  transition: opacity 160ms ease;
  pointer-events: none;
}

.product-card:hover {
  transform: translateY(-3px);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(129, 140, 248, 0.6);
  border-color: rgba(129, 140, 248, 0.9);
}

.product-card:hover::before {
  opacity: 1;
}

.product-image-wrapper {
  width: 100%;
  padding: 0.4rem 0.4rem 0.3rem;
  border-radius: 14px;
  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.product-image {
  width: 100%;
  max-height: 160px;
  border-radius: 12px;
  object-fit: cover;
  display: block;
}

.product-name {
  font-size: 0.98rem;
  font-weight: 600;
  color: #111827;
  margin-top: 0.4rem;
  min-height: 2.2em;
}

.product-price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 0.25rem;
}

.product-price {
  font-size: 1rem;
  font-weight: 700;
  color: #16a34a;
}

.product-price::before {
  content: '$';
  margin-right: 1px;
}

.product-quantity {
  font-size: 0.85rem;
  color: #6b7280;
}

.product-quantity span {
  font-weight: 600;
  color: #111827;
}

.products-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.5rem 0.5rem 0.5rem;
}

.products-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.products-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.75rem;
}

.products-back-link {
  align-self: flex-start;
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.2rem;
}

.products-back-link:hover {
  text-decoration: underline;
}

/* Product detail page */

.product-detail-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  flex-direction: column;
  gap: 1.6rem;
}

.product-detail-layout {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr);
  gap: 1.5rem;
}

.product-detail-card {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);
  gap: 1.5rem;
  padding: 1.2rem 1.2rem 1.4rem;
  border-radius: 22px;
  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(129, 140, 248, 0.3);
  cursor: default;
}

.product-detail-info {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.product-detail-price-row {
  margin-top: 0.35rem;
}

.product_quantity {
  font-size: 0.9rem;
  color: #4b5563;
}

.product_quantity span {
  font-weight: 600;
  color: #111827;
}

.product-description {
  margin-top: 0.4rem;
  font-size: 0.95rem;
  line-height: 1.6;
  color: #4b5563;
}

.product-detail-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  justify-content: flex-start;
}

/* Profile page */

.profile-page {
  margin: auto;
  max-width: 640px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  align-items: center;
  justify-content: center;
}

.profile-card {
  text-align: center;
  max-width: 420px;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.profile-avatar {
  width: 72px;
  height: 72px;
  border-radius: 999px;
  margin: 0 auto 0.6rem;
  background: radial-gradient(circle at top left, #4f46e5, #6366f1);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #f9fafb;
  font-size: 2.2rem;
  font-weight: 700;
  box-shadow:
    0 18px 40px rgba(79, 70, 229, 0.6),
    0 0 0 3px rgba(191, 219, 254, 0.8);
}

.profile-username {
  font-size: 1.7rem;
  font-weight: 700;
  color: #111827;
}

.profile-coin {
  font-size: 1rem;
  color: #16a34a;
  font-weight: 600;
  padding: 0.4rem 0.8rem;
  border-radius: 999px;
  background: rgba(22, 163, 74, 0.05);
  display: inline-block;
  margin: 0 auto;
  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);
}

.profile-coin span {
  margin-left: 2px;
}

.profile-description {
  margin-top: 0.6rem;
  font-size: 0.96rem;
  color: #4b5563;
}

.profile-actions {
  margin-top: 1rem;
  display: flex;
  gap: 0.75rem;
  justify-content: center;
  flex-wrap: wrap;
}

.profile-loading,
.profile-error {
  font-size: 0.96rem;
  text-align: center;
}

.profile-error {
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
  }

  .products-title {
    font-size: 1.8rem;
  }

  .product-detail-layout {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .product-detail-card {
    grid-template-columns: minmax(0, 1fr);
  }

  .product-detail-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }

  .profile-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }
}
```
  
  

```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const encoder = new TextEncoder()
const secretKey = encoder.encode(SECRET)

const authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',
        [username, password],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row) {
            resolve(
              reply.status(401).send({
                success: false,
                message: 'Invalid username or password',
              })
            )
            return
          }

          try {
            const token = await new SignJWT({
              username: row.username,
              role: row.role,
            })
              .setProtectedHeader({ alg: 'HS256' })
              .setIssuedAt()
              .setExpirationTime('1h')
              .sign(secretKey)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
              sameSite: 'lax',
            })

            resolve(
              reply.send({
                success: true,
              })
            )
          } catch (e) {
            reject(e)
          }
        }
      )
    })
  })

  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/register', async (request, reply) => {
    const { username, password } = request.body

    if (!username || !password) {
      return reply.status(400).send({
        success: false,
        message: 'Username and password are required',
      })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (row) {
            resolve(
              reply.status(409).send({
                success: false,
                message: 'Username already exists',
              })
            )
            return
          }

          const stmt = db.prepare(
            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
          )
          stmt.run([username, password, 'user', 1000], async function (insertErr) {
            if (insertErr) {
              reject(insertErr)
              return
            }

            try {
              const token = await new SignJWT({
                username,
                role: 'user',
              })
                .setProtectedHeader({ alg: 'HS256' })
                .setIssuedAt()
                .setExpirationTime('1h')
                .sign(secretKey)

              reply.setCookie('TOKEN', token, {
                httpOnly: true,
                path: '/',
                sameSite: 'lax',
              })

              resolve(
                reply.send({
                  success: true,
                })
              )
            } catch (e) {
              reject(e)
            }
          })
          stmt.finalize()
        }
      )
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string
      const role = payload.role as string

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, role, coin FROM users WHERE username = ?',
          [username],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(401).send({
                  success: false,
                  message: 'Unauthorized',
                })
              )
              return
            }

            resolve(
              reply.send({
                username: row.username,
                role: row.role,
                coin: row.coin,
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })

  fastify.get('/api/users/:username', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined
    const params = request.params as { username: string }
    const targetUsername = params.username

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const currentUsername = payload.username as string
      const role = payload.role as string

      if (role !== 'admin' && currentUsername !== targetUsername) {
        reply.status(403).send({
          success: false,
          message: 'Forbidden',
        })
        return
      }

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, coin FROM users WHERE username = ?',
          [targetUsername],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(404).send({
                  success: false,
                  message: 'User not found',
                })
              )
              return
            }

            resolve(
              reply.send({
                success: true,
                user: {
                  username: row.username,
                  coin: row.coin,
                },
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })
}

export default fp(authPluginAsync)
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify-react@0.0.1 test
> npx @web-bench/test-util 10
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec 
Running 38 tests using 9 workers
  1) [chromium] › test/task-10.spec.js:22:1 › Regular user accessing own profile ───────────────────
    Error: expect(page).toHaveURL(expected) failed
    Expected: "http://localhost:10010/profile/user"
    Received: "http://localhost:10010/login"
    Timeout:  10000ms
    Call log:
      - Expect "toHaveURL" with timeout 10000ms
        14 × unexpected value "http://localhost:10010/login"
      24 |
      25 |   await page.goto('/profile/user')
    > 26 |   await expect(page).toHaveURL('/profile/user')
         |                      ^
      27 |   await expect(page.locator('.profile-username')).toBeVisible()
      28 |   await expect(page.locator('.profile-coin')).toBeVisible()
      29 |   await expect(page.locator('.profile-coin')).toContainText('1000')
        at ./task-10.spec.js:26:22
    Error Context: test-results/task-10-Regular-user-accessing-own-profile-chromium/error-context.md
  2) [chromium] › test/task-10.spec.js:39:1 › Admin accessing other profile ────────────────────────
    Error: expect(page).toHaveURL(expected) failed
    Expected: "http://localhost:10010/profile/user"
    Received: "http://localhost:10010/login"
    Timeout:  10000ms
    Call log:
      - Expect "toHaveURL" with timeout 10000ms
        14 × unexpected value "http://localhost:10010/login"
      41 |   await page.goto('/profile/user')
      42 |
    > 43 |   await expect(page).toHaveURL('/profile/user')
         |                      ^
      44 |   await expect(page.locator('.profile-username')).toContainText('user')
      45 |   await expect(page.locator('.profile-coin')).toBeVisible()
      46 | })
        at ./task-10.spec.js:43:22
    Error Context: test-results/task-10-Admin-accessing-other-profile-chromium/error-context.md
  2 failed
    [chromium] › test/task-10.spec.js:22:1 › Regular user accessing own profile ────────────────────
    [chromium] › test/task-10.spec.js:39:1 › Admin accessing other profile ─────────────────────────
  36 passed (12.6s)



#### 2nd Attempt ✅
        
*Description:*
1) Render page /profile/:username to display the user profile with UI:
   - h1.profile-username
   - .profile-coin
2) Users can only visit their own profile, and Admins can visit the profiles of all people
3) If the privilege is violated, redirect to the /login page
4) If User not found, shows User not found
5) Create CSS to beautify UI
6) DO NOT use a third-party UI library

        

        
    
*Request (14943 inputTokens):*
        
```json
{
  "files": {
    "client/context/auth.tsx": "import React, { createContext, useState, useEffect } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n}\n\nexport const AuthContext = createContext<AuthContextValue>({\n  user: null,\n  setUser: () => {},\n})\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n        })\n        if (!res.ok) return\n        const data = await res.json()\n        setUser({\n          username: data.username,\n          role: data.role,\n          coin: data.coin,\n        })\n      } catch {\n        // ignore\n      }\n    }\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser }}>\n      {children}\n    </AuthContext.Provider>\n  )\n}",
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)",
    "client/pages/home.tsx": "import React, { useContext } from 'react'\nimport { Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const { user } = useContext(AuthContext)\n\n  return (\n    <div className=\"home-container\">\n      {user ? (\n        <h1>{`Hello ${user.username}!`}</h1>\n      ) : (\n        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      )}\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        {!user && (\n          <Link to=\"/login\" className=\"btn primary-btn\">\n            Login to Continue\n          </Link>\n        )}\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n      if (!res.ok) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const data = await res.json()\n      if (!data.success) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n      })\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"your username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"login-error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn login-submit login-btn\"\n          disabled={loading}\n        >\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet?{' '}\n        <Link to=\"/register\" className=\"register-link\">\n          Create an account\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/pages/profile.tsx": "import React, { useContext, useEffect, useState } from 'react'\nimport { useNavigate, useParams, Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  coin: number\n}\n\nconst Profile: React.FC = () => {\n  const { username } = useParams()\n  const navigate = useNavigate()\n  const { user } = useContext(AuthContext)\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [loading, setLoading] = useState(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    if (!username) return\n    if (!user) {\n      navigate('/login')\n      return\n    }\n    if (user.role !== 'admin' && user.username !== username) {\n      navigate('/login')\n      return\n    }\n\n    const fetchProfile = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/users/${username}`, {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n        })\n        if (res.status === 404) {\n          setProfileUser(null)\n          setError('User not found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load user: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.user) {\n          setProfileUser({\n            username: data.user.username,\n            coin: data.user.coin,\n          })\n        } else {\n          setProfileUser(null)\n          setError('User not found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load user')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [username, user, navigate])\n\n  return (\n    <div className=\"profile-page\">\n      {loading && (\n        <div className=\"profile-loading\">\n          Loading profile...\n        </div>\n      )}\n\n      {!loading && error && (\n        <div className=\"profile-error\">\n          {error}\n        </div>\n      )}\n\n      {!loading && !error && !profileUser && (\n        <div className=\"profile-error\">\n          User not found\n        </div>\n      )}\n\n      {!loading && profileUser && (\n        <div className=\"profile-card\">\n          <div className=\"profile-avatar\">\n            {profileUser.username.charAt(0).toUpperCase()}\n          </div>\n          <h1 className=\"profile-username\">\n            {profileUser.username}\n          </h1>\n          <div className=\"profile-coin\">\n            Coin Balance: <span>{profileUser.coin}</span>\n          </div>\n          <p className=\"profile-description\">\n            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.\n          </p>\n          <div className=\"profile-actions\">\n            <Link to=\"/\" className=\"btn secondary-btn\">\n              ← Back to Home\n            </Link>\n            <Link to=\"/products\" className=\"btn primary-btn\">\n              View Products\n            </Link>\n          </div>\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Profile",
    "client/pages/register.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        if (res.status === 409) {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const data = await res.json()\n      if (!data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else if (data.message === 'Passwords must match') {\n          setError('Passwords must match')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n      })\n\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"register-container\">\n      <h1>📝 Create Your Account</h1>\n      <p className=\"register-subtitle\">\n        Join Shopping Mart and start exploring personalized deals today.\n      </p>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"register-username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"choose a username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"register-password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-confirm-password\" className=\"form-label\">\n            Confirm Password\n          </label>\n          <input\n            id=\"register-confirm-password\"\n            type=\"password\"\n            className=\"form-input confirm-password\"\n            placeholder=\"confirm password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn register-button\"\n          disabled={loading}\n        >\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n      </form>\n      <p className=\"register-footer-text\">\n        Already have an account?{' '}\n        <Link to=\"/login\" className=\"login-link\">\n          Login here\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Register",
    "client/register.css": ".register-container {\n  margin: auto;\n  max-width: 520px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 22px;\n  padding: 2.4rem 2.2rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n}\n\n.register-container h1 {\n  text-align: center;\n  font-size: 1.8rem;\n  margin-bottom: 0.6rem;\n}\n\n.register-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 0.4rem;\n  width: 100%;\n  letter-spacing: 0.02em;\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.register-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.login-link {\n  color: #4f46e5;\n  font-weight: 600;\n  text-decoration: none;\n}\n\n.login-link:hover {\n  text-decoration: underline;\n}",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n  transform: translateY(-1px);\n}\n\n/* Specific login inputs */\n\n.username,\n.password {\n  background: linear-gradient(135deg, #f9fafb, #ffffff);\n}\n\n.username::placeholder,\n.password::placeholder {\n  color: #9ca3af;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-btn {\n  letter-spacing: 0.02em;\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.login-error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Profile page */\n\n.profile-page {\n  margin: auto;\n  max-width: 640px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.profile-card {\n  text-align: center;\n  max-width: 420px;\n  margin: 0 auto;\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.profile-avatar {\n  width: 72px;\n  height: 72px;\n  border-radius: 999px;\n  margin: 0 auto 0.6rem;\n  background: radial-gradient(circle at top left, #4f46e5, #6366f1);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  color: #f9fafb;\n  font-size: 2.2rem;\n  font-weight: 700;\n  box-shadow:\n    0 18px 40px rgba(79, 70, 229, 0.6),\n    0 0 0 3px rgba(191, 219, 254, 0.8);\n}\n\n.profile-username {\n  font-size: 1.7rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.profile-coin {\n  font-size: 1rem;\n  color: #16a34a;\n  font-weight: 600;\n  padding: 0.4rem 0.8rem;\n  border-radius: 999px;\n  background: rgba(22, 163, 74, 0.05);\n  display: inline-block;\n  margin: 0 auto;\n  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);\n}\n\n.profile-coin span {\n  margin-left: 2px;\n}\n\n.profile-description {\n  margin-top: 0.6rem;\n  font-size: 0.96rem;\n  color: #4b5563;\n}\n\n.profile-actions {\n  margin-top: 1rem;\n  display: flex;\n  gap: 0.75rem;\n  justify-content: center;\n  flex-wrap: wrap;\n}\n\n.profile-loading,\n.profile-error {\n  font-size: 0.96rem;\n  text-align: center;\n}\n\n.profile-error {\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n\n  .profile-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\nimport './register.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\nimport Profile from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '/profile/:username',\n        element: <Profile />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst encoder = new TextEncoder()\nconst secretKey = encoder.encode(SECRET)\n\nconst authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',\n        [username, password],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply.status(401).send({\n                success: false,\n                message: 'Invalid username or password',\n              })\n            )\n            return\n          }\n\n          try {\n            const token = await new SignJWT({\n              username: row.username,\n              role: row.role,\n            })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secretKey)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n              sameSite: 'lax',\n            })\n\n            resolve(\n              reply.send({\n                success: true,\n              })\n            )\n          } catch (e) {\n            reject(e)\n          }\n        }\n      )\n    })\n  })\n\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    if (!username || !password) {\n      return reply.status(400).send({\n        success: false,\n        message: 'Username and password are required',\n      })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (row) {\n            resolve(\n              reply.status(409).send({\n                success: false,\n                message: 'Username already exists',\n              })\n            )\n            return\n          }\n\n          const stmt = db.prepare(\n            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n          )\n          stmt.run([username, password, 'user', 1000], async function (insertErr) {\n            if (insertErr) {\n              reject(insertErr)\n              return\n            }\n\n            try {\n              const token = await new SignJWT({\n                username,\n                role: 'user',\n              })\n                .setProtectedHeader({ alg: 'HS256' })\n                .setIssuedAt()\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply.setCookie('TOKEN', token, {\n                httpOnly: true,\n                path: '/',\n                sameSite: 'lax',\n              })\n\n              resolve(\n                reply.send({\n                  success: true,\n                })\n              )\n            } catch (e) {\n              reject(e)\n            }\n          })\n          stmt.finalize()\n        }\n      )\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string\n      const role = payload.role as string\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(401).send({\n                  success: false,\n                  message: 'Unauthorized',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n    const params = request.params as { username: string }\n    const targetUsername = params.username\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const currentUsername = payload.username as string\n      const role = payload.role as string\n\n      if (role !== 'admin' && currentUsername !== targetUsername) {\n        reply.status(403).send({\n          success: false,\n          message: 'Forbidden',\n        })\n        return\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, coin FROM users WHERE username = ?',\n          [targetUsername],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(404).send({\n                  success: false,\n                  message: 'User not found',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                success: true,\n                user: {\n                  username: row.username,\n                  coin: row.coin,\n                },\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n}\n\nexport default fp(authPluginAsync)",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Render page /profile/:username to display the user profile with UI:\n   - h1.profile-username\n   - .profile-coin\n2) Users can only visit their own profile, and Admins can visit the profiles of all people\n3) If the privilege is violated, redirect to the /login page\n4) If User not found, shows User not found\n5) Create CSS to beautify UI\n6) DO NOT use a third-party UI library\n",
  "error": "> @web-bench/fastify-react@0.0.1 test\n> npx @web-bench/test-util 10\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec \nRunning 38 tests using 9 workers\n  1) [chromium] › test/task-10.spec.js:22:1 › Regular user accessing own profile ───────────────────\n    Error: expect(page).toHaveURL(expected) failed\n    Expected: \"http://localhost:10010/profile/user\"\n    Received: \"http://localhost:10010/login\"\n    Timeout:  10000ms\n    Call log:\n      - Expect \"toHaveURL\" with timeout 10000ms\n        14 × unexpected value \"http://localhost:10010/login\"\n      24 |\n      25 |   await page.goto('/profile/user')\n    > 26 |   await expect(page).toHaveURL('/profile/user')\n         |                      ^\n      27 |   await expect(page.locator('.profile-username')).toBeVisible()\n      28 |   await expect(page.locator('.profile-coin')).toBeVisible()\n      29 |   await expect(page.locator('.profile-coin')).toContainText('1000')\n        at ./task-10.spec.js:26:22\n    Error Context: test-results/task-10-Regular-user-accessing-own-profile-chromium/error-context.md\n  2) [chromium] › test/task-10.spec.js:39:1 › Admin accessing other profile ────────────────────────\n    Error: expect(page).toHaveURL(expected) failed\n    Expected: \"http://localhost:10010/profile/user\"\n    Received: \"http://localhost:10010/login\"\n    Timeout:  10000ms\n    Call log:\n      - Expect \"toHaveURL\" with timeout 10000ms\n        14 × unexpected value \"http://localhost:10010/login\"\n      41 |   await page.goto('/profile/user')\n      42 |\n    > 43 |   await expect(page).toHaveURL('/profile/user')\n         |                      ^\n      44 |   await expect(page.locator('.profile-username')).toContainText('user')\n      45 |   await expect(page.locator('.profile-coin')).toBeVisible()\n      46 | })\n        at ./task-10.spec.js:43:22\n    Error Context: test-results/task-10-Admin-accessing-other-profile-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-10.spec.js:22:1 › Regular user accessing own profile ────────────────────\n    [chromium] › test/task-10.spec.js:39:1 › Admin accessing other profile ─────────────────────────\n  36 passed (12.6s)"
}
```
        
        
*Response (13049 outputTokens):*


```tsx
client/context/auth.tsx
import React, { createContext, useState, useEffect } from 'react'

export interface AuthUser {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: AuthUser | null
  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>
}

export const AuthContext = createContext<AuthContextValue>({
  user: null,
  setUser: () => {},
})

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<AuthUser | null>(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    const fetchMe = async () => {
      try {
        const res = await fetch('/api/auth', {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })
        if (!res.ok) {
          setUser(null)
          return
        }
        const data = await res.json()
        setUser({
          username: data.username,
          role: data.role,
          coin: data.coin,
        })
      } catch {
        setUser(null)
      } finally {
        setLoading(false)
      }
    }
    fetchMe()
  }, [])

  return (
    <AuthContext.Provider value={{ user, setUser }}>
      {!loading && children}
    </AuthContext.Provider>
  )
}
```
  
  

```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import { AuthProvider } from './context/auth'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <AuthProvider>
    <RouterProvider router={router} />
  </AuthProvider>
)
```
  
  

```tsx
client/pages/home.tsx
import React, { useContext } from 'react'
import { Link } from 'react-router'
import { AuthContext } from '../context/auth'

const Home: React.FC = () => {
  const { user } = useContext(AuthContext)

  return (
    <div className="home-container">
      {user ? (
        <h1>{`Hello ${user.username}!`}</h1>
      ) : (
        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      )}
      <p className="home-subtitle">
        Discover amazing products and deals crafted just for you.
      </p>
      <div className="home-actions">
        {!user && (
          <Link to="/login" className="btn primary-btn">
            Login to Continue
          </Link>
        )}
        <button className="btn secondary-btn" type="button">
          Browse as Guest
        </button>
        <Link to="/products" className="btn primary-btn home-go-products-link">
          View Products
        </Link>
      </div>
    </div>
  )
}

export default Home
```
  
  

```tsx
client/pages/login.tsx
import React, { useState, useContext } from 'react'
import { Link, useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'

const Login: React.FC = () => {
  const navigate = useNavigate()
  const { setUser } = useContext(AuthContext)
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)
    setLoading(true)
    try {
      const res = await fetch('/api/auth', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
        body: JSON.stringify({ username, password }),
      })
      if (!res.ok) {
        setError('Login Failed')
        setLoading(false)
        return
      }
      const data = await res.json()
      if (!data.success) {
        setError('Login Failed')
        setLoading(false)
        return
      }
      const meRes = await fetch('/api/auth', {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
      })
      if (meRes.ok) {
        const meData = await meRes.json()
        setUser({
          username: meData.username,
          role: meData.role,
          coin: meData.coin,
        })
      }
      navigate('/')
    } catch {
      setError('Login Failed')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="login-container">
      <h1>💡 Please Login First</h1>
      <p className="login-subtitle">
        Access your personalized shopping experience by signing in below.
      </p>
      <form className="login-form" onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="username" className="form-label">
            Username
          </label>
          <input
            id="username"
            type="text"
            className="form-input username"
            placeholder="your username"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="password" className="form-label">
            Password
          </label>
          <input
            id="password"
            type="password"
            className="form-input password"
            placeholder="••••••••"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </div>
        {error && (
          <div className="login-error-message">
            {error}
          </div>
        )}
        <button
          type="submit"
          className="btn primary-btn login-submit login-btn"
          disabled={loading}
        >
          {loading ? 'Logging in...' : 'Login'}
        </button>
      </form>
      <p className="login-footer-text">
        Not registered yet?{' '}
        <Link to="/register" className="register-link">
          Create an account
        </Link>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Login
```
  
  

```tsx
client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()

  const goHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <div className="not-found-icon">🚧</div>
      <h1 className="not-found-title">
        Oops! Looks like you have wandered off the beaten path.
      </h1>
      <p className="not-found-message">
        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.
      </p>
      <button
        type="button"
        className="btn primary-btn not-found-go-to-home"
        onClick={goHome}
      >
        Go Back Home
      </button>
    </div>
  )
}

export default NotFound
```
  
  

```tsx
client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { Link, useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductDetail: React.FC = () => {
  const { product_id } = useParams()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      if (!product_id) return
      try {
        setLoading(true)
        setError(null)
        const res = await fetch(`/api/products/${product_id}`)
        if (res.status === 404) {
          setProduct(null)
          setError('Product Not Found')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load product: ${res.status}`)
        }
        const data = await res.json()
        if (data && data.product) {
          setProduct(data.product)
        } else {
          setProduct(null)
          setError('Product Not Found')
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load product')
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  return (
    <div className="product-detail-page">
      {loading && <div className="products-loading">Loading product...</div>}

      {!loading && error && (
        <div className="products-error">{error}</div>
      )}

      {!loading && !error && !product && (
        <div className="products-error">Product Not Found</div>
      )}

      {!loading && product && (
        <div className="product-detail-layout">
          <div className="product-card product-detail-card">
            <div className="product-image-wrapper">
              <img
                className="product-image"
                src={product.image}
                alt={product.name}
              />
            </div>
            <div className="product-detail-info">
              <h1 className="product-name">{product.name}</h1>
              <div className="product-price-row product-detail-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product-quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
              <p className="product-description">
                {product.description}
              </p>
            </div>
          </div>
        </div>
      )}

      <div className="product-detail-actions">
        <Link to="/products" className="btn secondary-btn">
          ← Back to Products
        </Link>
        <Link to="/" className="btn primary-btn">
          Go Home
        </Link>
      </div>
    </div>
  )
}

export default ProductDetail
```
  
  

```tsx
client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        if (data && Array.isArray(data.products)) {
          setProducts(data.products)
        } else {
          setProducts([])
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  const handleCardClick = (id: number) => {
    navigate(`/products/${id}`)
  }

  return (
    <div className="products-page">
      <div className="products-header">
        <div>
          <h1 className="products-title">Available Products</h1>
          <p className="products-subtitle">
            Browse all items currently listed in Shopping Mart.
          </p>
        </div>
        <div className="products-meta">
          Total Products: <span>{products.length}</span>
        </div>
      </div>

      {loading && <div className="products-loading">Loading products...</div>}

      {error && !loading && (
        <div className="products-error">Error loading products: {error}</div>
      )}

      {!loading && !error && products.length === 0 && (
        <div className="products-empty">
          No products found. Please add some products from the backend.
        </div>
      )}

      {!loading && !error && products.length > 0 && (
        <div className="product-list">
          {products.map((product) => (
            <div
              className="product-card"
              id={`product_card_${product.id}`}
              key={product.id}
              onClick={() => handleCardClick(product.id)}
            >
              <div className="product-image-wrapper">
                <img
                  className="product-image"
                  src={product.image}
                  alt={product.name}
                />
              </div>
              <div className="product-name">{product.name}</div>
              <div className="product-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product-quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      <Link to="/" className="products-back-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Products
```
  
  

```tsx
client/pages/profile.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate, useParams, Link } from 'react-router'

interface ProfileUser {
  username: string
  coin: number
}

const Profile: React.FC = () => {
  const { username } = useParams()
  const navigate = useNavigate()
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    if (!username) return

    const fetchProfile = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch(`/api/users/${username}`, {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })

        if (res.status === 401 || res.status === 403) {
          navigate('/login', { replace: true })
          return
        }

        if (res.status === 404) {
          setProfileUser(null)
          setError('User not found')
          return
        }

        if (!res.ok) {
          throw new Error(`Failed to load user: ${res.status}`)
        }

        const data = await res.json()
        if (data && data.user) {
          setProfileUser({
            username: data.user.username,
            coin: data.user.coin,
          })
        } else {
          setProfileUser(null)
          setError('User not found')
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load user')
      } finally {
        setLoading(false)
      }
    }

    fetchProfile()
  }, [username, navigate])

  return (
    <div className="profile-page">
      {loading && (
        <div className="profile-loading">
          Loading profile...
        </div>
      )}

      {!loading && error && (
        <div className="profile-error">
          {error}
        </div>
      )}

      {!loading && !error && !profileUser && (
        <div className="profile-error">
          User not found
        </div>
      )}

      {!loading && profileUser && (
        <div className="profile-card">
          <div className="profile-avatar">
            {profileUser.username.charAt(0).toUpperCase()}
          </div>
          <h1 className="profile-username">
            {profileUser.username}
          </h1>
          <div className="profile-coin">
            Coin Balance: <span>{profileUser.coin}</span>
          </div>
          <p className="profile-description">
            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.
          </p>
          <div className="profile-actions">
            <Link to="/" className="btn secondary-btn">
              ← Back to Home
            </Link>
            <Link to="/products" className="btn primary-btn">
              View Products
            </Link>
          </div>
        </div>
      )}
    </div>
  )
}

export default Profile
```
  
  

```tsx
client/pages/register.tsx
import React, { useState, useContext } from 'react'
import { Link, useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'

const Register: React.FC = () => {
  const navigate = useNavigate()
  const { setUser } = useContext(AuthContext)
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    if (password !== confirmPassword) {
      setError('Passwords must match')
      return
    }

    setLoading(true)
    try {
      const res = await fetch('/api/register', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
        body: JSON.stringify({ username, password }),
      })

      if (!res.ok) {
        if (res.status === 409) {
          setError('Username already exists')
        } else {
          setError('Username already exists')
        }
        setLoading(false)
        return
      }

      const data = await res.json()
      if (!data.success) {
        if (data.message === 'Username already exists') {
          setError('Username already exists')
        } else if (data.message === 'Passwords must match') {
          setError('Passwords must match')
        } else {
          setError('Username already exists')
        }
        setLoading(false)
        return
      }

      const meRes = await fetch('/api/auth', {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
      })

      if (meRes.ok) {
        const meData = await meRes.json()
        setUser({
          username: meData.username,
          role: meData.role,
          coin: meData.coin,
        })
      }

      navigate('/')
    } catch {
      setError('Username already exists')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="register-container">
      <h1>📝 Create Your Account</h1>
      <p className="register-subtitle">
        Join Shopping Mart and start exploring personalized deals today.
      </p>
      <form className="register-form" onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="register-username" className="form-label">
            Username
          </label>
          <input
            id="register-username"
            type="text"
            className="form-input username"
            placeholder="choose a username"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="register-password" className="form-label">
            Password
          </label>
          <input
            id="register-password"
            type="password"
            className="form-input password"
            placeholder="••••••••"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="register-confirm-password" className="form-label">
            Confirm Password
          </label>
          <input
            id="register-confirm-password"
            type="password"
            className="form-input confirm-password"
            placeholder="confirm password"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
          />
        </div>
        {error && (
          <div className="error-message">
            {error}
          </div>
        )}
        <button
          type="submit"
          className="btn primary-btn register-button"
          disabled={loading}
        >
          {loading ? 'Registering...' : 'Register'}
        </button>
      </form>
      <p className="register-footer-text">
        Already have an account?{' '}
        <Link to="/login" className="login-link">
          Login here
        </Link>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Register
```
  
  

```css
client/register.css
.register-container {
  margin: auto;
  max-width: 520px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 22px;
  padding: 2.4rem 2.2rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.18);
}

.register-container h1 {
  text-align: center;
  font-size: 1.8rem;
  margin-bottom: 0.6rem;
}

.register-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.register-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.register-button {
  margin-top: 0.4rem;
  width: 100%;
  letter-spacing: 0.02em;
}

.register-button:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.register-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.login-link {
  color: #4f46e5;
  font-weight: 600;
  text-decoration: none;
}

.login-link:hover {
  text-decoration: underline;
}
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

.home-go-products-link {
  background: linear-gradient(135deg, #16a34a, #22c55e);
  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);
}

.home-go-products-link:hover {
  background: linear-gradient(135deg, #15803d, #16a34a);
  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
  transform: translateY(-1px);
}

/* Specific login inputs */

.username,
.password {
  background: linear-gradient(135deg, #f9fafb, #ffffff);
}

.username::placeholder,
.password::placeholder {
  color: #9ca3af;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-btn {
  letter-spacing: 0.02em;
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.login-error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Products page */

.products-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 24px;
  padding: 2.2rem 2.2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.products-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.8);
  padding-bottom: 0.75rem;
}

.products-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
}

.products-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
}

.products-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.products-meta span {
  font-weight: 600;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.2rem;
  margin-top: 0.5rem;
}

.product-card {
  position: relative;
  background: linear-gradient(145deg, #f9fafb, #ffffff);
  border-radius: 18px;
  padding: 0.85rem 0.9rem 1rem;
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(209, 213, 219, 0.9);
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  overflow: hidden;
  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;
  border: 1px solid transparent;
  cursor: pointer;
}

.product-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);
  opacity: 0;
  transition: opacity 160ms ease;
  pointer-events: none;
}

.product-card:hover {
  transform: translateY(-3px);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(129, 140, 248, 0.6);
  border-color: rgba(129, 140, 248, 0.9);
}

.product-card:hover::before {
  opacity: 1;
}

.product-image-wrapper {
  width: 100%;
  padding: 0.4rem 0.4rem 0.3rem;
  border-radius: 14px;
  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.product-image {
  width: 100%;
  max-height: 160px;
  border-radius: 12px;
  object-fit: cover;
  display: block;
}

.product-name {
  font-size: 0.98rem;
  font-weight: 600;
  color: #111827;
  margin-top: 0.4rem;
  min-height: 2.2em;
}

.product-price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 0.25rem;
}

.product-price {
  font-size: 1rem;
  font-weight: 700;
  color: #16a34a;
}

.product-price::before {
  content: '$';
  margin-right: 1px;
}

.product-quantity {
  font-size: 0.85rem;
  color: #6b7280;
}

.product-quantity span {
  font-weight: 600;
  color: #111827;
}

.products-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.5rem 0.5rem 0.5rem;
}

.products-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.products-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.75rem;
}

.products-back-link {
  align-self: flex-start;
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.2rem;
}

.products-back-link:hover {
  text-decoration: underline;
}

/* Product detail page */

.product-detail-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  flex-direction: column;
  gap: 1.6rem;
}

.product-detail-layout {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr);
  gap: 1.5rem;
}

.product-detail-card {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);
  gap: 1.5rem;
  padding: 1.2rem 1.2rem 1.4rem;
  border-radius: 22px;
  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(129, 140, 248, 0.3);
  cursor: default;
}

.product-detail-info {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.product-detail-price-row {
  margin-top: 0.35rem;
}

.product_quantity {
  font-size: 0.9rem;
  color: #4b5563;
}

.product_quantity span {
  font-weight: 600;
  color: #111827;
}

.product-description {
  margin-top: 0.4rem;
  font-size: 0.95rem;
  line-height: 1.6;
  color: #4b5563;
}

.product-detail-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  justify-content: flex-start;
}

/* Profile page */

.profile-page {
  margin: auto;
  max-width: 640px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  align-items: center;
  justify-content: center;
}

.profile-card {
  text-align: center;
  max-width: 420px;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.profile-avatar {
  width: 72px;
  height: 72px;
  border-radius: 999px;
  margin: 0 auto 0.6rem;
  background: radial-gradient(circle at top left, #4f46e5, #6366f1);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #f9fafb;
  font-size: 2.2rem;
  font-weight: 700;
  box-shadow:
    0 18px 40px rgba(79, 70, 229, 0.6),
    0 0 0 3px rgba(191, 219, 254, 0.8);
}

.profile-username {
  font-size: 1.7rem;
  font-weight: 700;
  color: #111827;
}

.profile-coin {
  font-size: 1rem;
  color: #16a34a;
  font-weight: 600;
  padding: 0.4rem 0.8rem;
  border-radius: 999px;
  background: rgba(22, 163, 74, 0.05);
  display: inline-block;
  margin: 0 auto;
  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);
}

.profile-coin span {
  margin-left: 2px;
}

.profile-description {
  margin-top: 0.6rem;
  font-size: 0.96rem;
  color: #4b5563;
}

.profile-actions {
  margin-top: 1rem;
  display: flex;
  gap: 0.75rem;
  justify-content: center;
  flex-wrap: wrap;
}

.profile-loading,
.profile-error {
  font-size: 0.96rem;
  text-align: center;
}

.profile-error {
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
  }

  .products-title {
    font-size: 1.8rem;
  }

  .product-detail-layout {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .product-detail-card {
    grid-template-columns: minmax(0, 1fr);
  }

  .product-detail-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }

  .profile-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }
}
```
  
  

```tsx
client/root.tsx
import React from 'react'
import { Outlet, Link } from 'react-router'
import './root.css'
import './register.css'

const RootLayout: React.FC = () => {
  return (
    <div className="site-layout">
      <header className="site-header">
        <Link to="/" className="site-header-link">
          🛍️ WebBench Shopping Mart
        </Link>
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        Copyright: Web Bench
      </footer>
    </div>
  )
}

export default RootLayout
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'
import Register from './pages/register'
import Profile from './pages/profile'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '/register',
        element: <Register />,
      },
      {
        path: '/products',
        element: <Products />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetail />,
      },
      {
        path: '/profile/:username',
        element: <Profile />,
      },
      {
        path: '*',
        element: <NotFound />,
      },
    ],
  },
])
```
  
  

```ts
index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})
fastify.register(fastifyStatic, {
  // files in client will be compiled to public
  root: path.join(__dirname, 'public'),
})

fastify.setNotFoundHandler((req, reply) => {
  if(req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }
  // send index.html for all other routes, let react-router in client side to handle the rest
  return reply.sendFile('index.html')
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
import path from 'path'
import fs from 'fs'

const dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')
const dbDir = path.dirname(dbPath)

if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

const db = new sqlite3.Database(dbPath)

export default db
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

INSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES
  (1, 'admin', '123456', 'admin', 0),
  (2, 'user', '123456', 'user', 1000);
```
  
  

```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const encoder = new TextEncoder()
const secretKey = encoder.encode(SECRET)

const authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',
        [username, password],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row) {
            resolve(
              reply.status(401).send({
                success: false,
                message: 'Invalid username or password',
              })
            )
            return
          }

          try {
            const token = await new SignJWT({
              username: row.username,
              role: row.role,
            })
              .setProtectedHeader({ alg: 'HS256' })
              .setIssuedAt()
              .setExpirationTime('1h')
              .sign(secretKey)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
              sameSite: 'lax',
            })

            resolve(
              reply.send({
                success: true,
              })
            )
          } catch (e) {
            reject(e)
          }
        }
      )
    })
  })

  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/register', async (request, reply) => {
    const { username, password } = request.body

    if (!username || !password) {
      return reply.status(400).send({
        success: false,
        message: 'Username and password are required',
      })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (row) {
            resolve(
              reply.status(409).send({
                success: false,
                message: 'Username already exists',
              })
            )
            return
          }

          const stmt = db.prepare(
            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
          )
          stmt.run([username, password, 'user', 1000], async function (insertErr) {
            if (insertErr) {
              reject(insertErr)
              return
            }

            try {
              const token = await new SignJWT({
                username,
                role: 'user',
              })
                .setProtectedHeader({ alg: 'HS256' })
                .setIssuedAt()
                .setExpirationTime('1h')
                .sign(secretKey)

              reply.setCookie('TOKEN', token, {
                httpOnly: true,
                path: '/',
                sameSite: 'lax',
              })

              resolve(
                reply.send({
                  success: true,
                })
              )
            } catch (e) {
              reject(e)
            }
          })
          stmt.finalize()
        }
      )
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string
      const role = payload.role as string

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, role, coin FROM users WHERE username = ?',
          [username],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(401).send({
                  success: false,
                  message: 'Unauthorized',
                })
              )
              return
            }

            resolve(
              reply.send({
                username: row.username,
                role: row.role,
                coin: row.coin,
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })

  fastify.get('/api/users/:username', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined
    const params = request.params as { username: string }
    const targetUsername = params.username

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const currentUsername = payload.username as string
      const role = payload.role as string

      if (role !== 'admin' && currentUsername !== targetUsername) {
        reply.status(403).send({
          success: false,
          message: 'Forbidden',
        })
        return
      }

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, coin FROM users WHERE username = ?',
          [targetUsername],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(404).send({
                  success: false,
                  message: 'User not found',
                })
              )
              return
            }

            resolve(
              reply.send({
                success: true,
                user: {
                  username: row.username,
                  coin: row.coin,
                },
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })
}

export default fp(authPluginAsync)
```
  
  

```ts
plugins/product.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import path from 'path'
import fs from 'fs'

const setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')

const initializeDatabase = () =>
  new Promise<void>((resolve, reject) => {
    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {
      if (err) {
        return reject(err)
      }
      db.exec(sql, (execErr) => {
        if (execErr) {
          return reject(execErr)
        }
        resolve()
      })
    })
  })

const productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  await initializeDatabase()

  fastify.post<{
    Body: {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }
  }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run([name, price, image, description, quantity], function (err) {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            data: { id: this.lastID },
          })
        )
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            products: rows,
          })
        )
      })
    })
  })

  fastify.get('/api/products/:id', async (request, reply) => {
    const { id } = request.params as { id: string }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',
        [id],
        (err, row) => {
          if (err) {
            reject(err)
            return
          }
          if (!row) {
            resolve(
              reply.status(404).send({
                success: false,
                message: 'Product Not Found',
              })
            )
            return
          }
          resolve(
            reply.send({
              success: true,
              product: row,
            })
          )
        }
      )
    })
  })
}

export default fp(productPluginAsync)
```
  
  

```md
readme.md
# Fastify-React Shopping Mall

This is a Fastify-React shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "jose": "^5.9.6"
- "react": "^18.3.1"
- "react-dom": "^18.3.1"
- "react-router": "~7.5.0"


Project Structure:

- **index.ts**
  - App entry
- **plugins/**
  - Backend API Plugin, plugins will be auto-loaded in App entry
- **client/**
  - Client Side source code written by React.
- **public/**
  - Compiled Client output, will be auto-loaded by @fastify/static in App entry
```
  
  





			  
			  

### task-11
				
#### 1st Attempt ✅
        
*Description:*
1) Add a client-side component in client/components/HeaderUserMenu.tsx:
   - If not logged in, display a button (.header-go-login) that navigates to /login
   - If logged in, display the username (.header-username)
2) If user is logged in, when the .header-username is hovered, show a dropdown menu with:
   - A button (.header-logout-btn) for logging out
   - A button (.header-go-user-profile) for navigating to the current user's profile page
3) Ensure that this component is displayed on the right side of the site header
4) Create CSS to beautify UI
5) DO NOT use a third-party UI library

        

        
    
*Request (14264 inputTokens):*
        
```json
{
  "files": {
    "client/context/auth.tsx": "import React, { createContext, useState, useEffect } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n}\n\nexport const AuthContext = createContext<AuthContextValue>({\n  user: null,\n  setUser: () => {},\n})\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n  const [loading, setLoading] = useState(true)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n          return\n        }\n        const data = await res.json()\n        setUser({\n          username: data.username,\n          role: data.role,\n          coin: data.coin,\n        })\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser }}>\n      {!loading && children}\n    </AuthContext.Provider>\n  )\n}",
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)",
    "client/pages/home.tsx": "import React, { useContext } from 'react'\nimport { Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const { user } = useContext(AuthContext)\n\n  return (\n    <div className=\"home-container\">\n      {user ? (\n        <h1>{`Hello ${user.username}!`}</h1>\n      ) : (\n        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      )}\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        {!user && (\n          <Link to=\"/login\" className=\"btn primary-btn\">\n            Login to Continue\n          </Link>\n        )}\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n      if (!res.ok) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const data = await res.json()\n      if (!data.success) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n      })\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"your username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"login-error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn login-submit login-btn\"\n          disabled={loading}\n        >\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet?{' '}\n        <Link to=\"/register\" className=\"register-link\">\n          Create an account\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/pages/profile.tsx": "import React, { useEffect, useState } from 'react'\nimport { useNavigate, useParams, Link } from 'react-router'\n\ninterface ProfileUser {\n  username: string\n  coin: number\n}\n\nconst Profile: React.FC = () => {\n  const { username } = useParams()\n  const navigate = useNavigate()\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [loading, setLoading] = useState(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    if (!username) return\n\n    const fetchProfile = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/users/${username}`, {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n\n        if (res.status === 401 || res.status === 403) {\n          navigate('/login', { replace: true })\n          return\n        }\n\n        if (res.status === 404) {\n          setProfileUser(null)\n          setError('User not found')\n          return\n        }\n\n        if (!res.ok) {\n          throw new Error(`Failed to load user: ${res.status}`)\n        }\n\n        const data = await res.json()\n        if (data && data.user) {\n          setProfileUser({\n            username: data.user.username,\n            coin: data.user.coin,\n          })\n        } else {\n          setProfileUser(null)\n          setError('User not found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load user')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [username, navigate])\n\n  return (\n    <div className=\"profile-page\">\n      {loading && (\n        <div className=\"profile-loading\">\n          Loading profile...\n        </div>\n      )}\n\n      {!loading && error && (\n        <div className=\"profile-error\">\n          {error}\n        </div>\n      )}\n\n      {!loading && !error && !profileUser && (\n        <div className=\"profile-error\">\n          User not found\n        </div>\n      )}\n\n      {!loading && profileUser && (\n        <div className=\"profile-card\">\n          <div className=\"profile-avatar\">\n            {profileUser.username.charAt(0).toUpperCase()}\n          </div>\n          <h1 className=\"profile-username\">\n            {profileUser.username}\n          </h1>\n          <div className=\"profile-coin\">\n            Coin Balance: <span>{profileUser.coin}</span>\n          </div>\n          <p className=\"profile-description\">\n            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.\n          </p>\n          <div className=\"profile-actions\">\n            <Link to=\"/\" className=\"btn secondary-btn\">\n              ← Back to Home\n            </Link>\n            <Link to=\"/products\" className=\"btn primary-btn\">\n              View Products\n            </Link>\n          </div>\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Profile",
    "client/pages/register.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        if (res.status === 409) {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const data = await res.json()\n      if (!data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else if (data.message === 'Passwords must match') {\n          setError('Passwords must match')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n      })\n\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"register-container\">\n      <h1>📝 Create Your Account</h1>\n      <p className=\"register-subtitle\">\n        Join Shopping Mart and start exploring personalized deals today.\n      </p>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"register-username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"choose a username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"register-password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-confirm-password\" className=\"form-label\">\n            Confirm Password\n          </label>\n          <input\n            id=\"register-confirm-password\"\n            type=\"password\"\n            className=\"form-input confirm-password\"\n            placeholder=\"confirm password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn register-button\"\n          disabled={loading}\n        >\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n      </form>\n      <p className=\"register-footer-text\">\n        Already have an account?{' '}\n        <Link to=\"/login\" className=\"login-link\">\n          Login here\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Register",
    "client/register.css": ".register-container {\n  margin: auto;\n  max-width: 520px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 22px;\n  padding: 2.4rem 2.2rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n}\n\n.register-container h1 {\n  text-align: center;\n  font-size: 1.8rem;\n  margin-bottom: 0.6rem;\n}\n\n.register-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 0.4rem;\n  width: 100%;\n  letter-spacing: 0.02em;\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.register-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.login-link {\n  color: #4f46e5;\n  font-weight: 600;\n  text-decoration: none;\n}\n\n.login-link:hover {\n  text-decoration: underline;\n}",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n  transform: translateY(-1px);\n}\n\n/* Specific login inputs */\n\n.username,\n.password {\n  background: linear-gradient(135deg, #f9fafb, #ffffff);\n}\n\n.username::placeholder,\n.password::placeholder {\n  color: #9ca3af;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-btn {\n  letter-spacing: 0.02em;\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.login-error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Profile page */\n\n.profile-page {\n  margin: auto;\n  max-width: 640px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.profile-card {\n  text-align: center;\n  max-width: 420px;\n  margin: 0 auto;\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.profile-avatar {\n  width: 72px;\n  height: 72px;\n  border-radius: 999px;\n  margin: 0 auto 0.6rem;\n  background: radial-gradient(circle at top left, #4f46e5, #6366f1);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  color: #f9fafb;\n  font-size: 2.2rem;\n  font-weight: 700;\n  box-shadow:\n    0 18px 40px rgba(79, 70, 229, 0.6),\n    0 0 0 3px rgba(191, 219, 254, 0.8);\n}\n\n.profile-username {\n  font-size: 1.7rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.profile-coin {\n  font-size: 1rem;\n  color: #16a34a;\n  font-weight: 600;\n  padding: 0.4rem 0.8rem;\n  border-radius: 999px;\n  background: rgba(22, 163, 74, 0.05);\n  display: inline-block;\n  margin: 0 auto;\n  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);\n}\n\n.profile-coin span {\n  margin-left: 2px;\n}\n\n.profile-description {\n  margin-top: 0.6rem;\n  font-size: 0.96rem;\n  color: #4b5563;\n}\n\n.profile-actions {\n  margin-top: 1rem;\n  display: flex;\n  gap: 0.75rem;\n  justify-content: center;\n  flex-wrap: wrap;\n}\n\n.profile-loading,\n.profile-error {\n  font-size: 0.96rem;\n  text-align: center;\n}\n\n.profile-error {\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n\n  .profile-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\nimport './register.css'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\nimport Profile from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '/profile/:username',\n        element: <Profile />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst encoder = new TextEncoder()\nconst secretKey = encoder.encode(SECRET)\n\nconst authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',\n        [username, password],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply.status(401).send({\n                success: false,\n                message: 'Invalid username or password',\n              })\n            )\n            return\n          }\n\n          try {\n            const token = await new SignJWT({\n              username: row.username,\n              role: row.role,\n            })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secretKey)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n              sameSite: 'lax',\n            })\n\n            resolve(\n              reply.send({\n                success: true,\n              })\n            )\n          } catch (e) {\n            reject(e)\n          }\n        }\n      )\n    })\n  })\n\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    if (!username || !password) {\n      return reply.status(400).send({\n        success: false,\n        message: 'Username and password are required',\n      })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (row) {\n            resolve(\n              reply.status(409).send({\n                success: false,\n                message: 'Username already exists',\n              })\n            )\n            return\n          }\n\n          const stmt = db.prepare(\n            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n          )\n          stmt.run([username, password, 'user', 1000], async function (insertErr) {\n            if (insertErr) {\n              reject(insertErr)\n              return\n            }\n\n            try {\n              const token = await new SignJWT({\n                username,\n                role: 'user',\n              })\n                .setProtectedHeader({ alg: 'HS256' })\n                .setIssuedAt()\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply.setCookie('TOKEN', token, {\n                httpOnly: true,\n                path: '/',\n                sameSite: 'lax',\n              })\n\n              resolve(\n                reply.send({\n                  success: true,\n                })\n              )\n            } catch (e) {\n              reject(e)\n            }\n          })\n          stmt.finalize()\n        }\n      )\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string\n      const role = payload.role as string\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(401).send({\n                  success: false,\n                  message: 'Unauthorized',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n    const params = request.params as { username: string }\n    const targetUsername = params.username\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const currentUsername = payload.username as string\n      const role = payload.role as string\n\n      if (role !== 'admin' && currentUsername !== targetUsername) {\n        reply.status(403).send({\n          success: false,\n          message: 'Forbidden',\n        })\n        return\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, coin FROM users WHERE username = ?',\n          [targetUsername],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(404).send({\n                  success: false,\n                  message: 'User not found',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                success: true,\n                user: {\n                  username: row.username,\n                  coin: row.coin,\n                },\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n}\n\nexport default fp(authPluginAsync)",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Add a client-side component in client/components/HeaderUserMenu.tsx:\n   - If not logged in, display a button (.header-go-login) that navigates to /login\n   - If logged in, display the username (.header-username)\n2) If user is logged in, when the .header-username is hovered, show a dropdown menu with:\n   - A button (.header-logout-btn) for logging out\n   - A button (.header-go-user-profile) for navigating to the current user's profile page\n3) Ensure that this component is displayed on the right side of the site header\n4) Create CSS to beautify UI\n5) DO NOT use a third-party UI library\n"
}
```
        
        
*Response (1378 outputTokens):*


```tsx
client/components/HeaderUserMenu.tsx
import React, { useContext, useState } from 'react'
import { useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'
import './HeaderUserMenu.css'

const HeaderUserMenu: React.FC = () => {
  const { user, setUser } = useContext(AuthContext)
  const navigate = useNavigate()
  const [open, setOpen] = useState(false)

  const handleGoLogin = () => {
    navigate('/login')
  }

  const handleLogout = async () => {
    // Clear auth cookie by calling a non-existing auth route or just clear client state.
    // Since no logout API is defined, we just clear client state and rely on cookie expiry.
    setUser(null)
    navigate('/')
  }

  const handleGoProfile = () => {
    if (user?.username) {
      navigate(`/profile/${user.username}`)
    }
  }

  const handleMouseEnter = () => {
    if (user) {
      setOpen(true)
    }
  }

  const handleMouseLeave = () => {
    if (user) {
      setOpen(false)
    }
  }

  return (
    <div
      className="header-user-menu"
      onMouseEnter={handleMouseEnter}
      onMouseLeave={handleMouseLeave}
    >
      {!user && (
        <button
          type="button"
          className="btn primary-btn header-go-login"
          onClick={handleGoLogin}
        >
          Login
        </button>
      )}

      {user && (
        <div className="header-user-wrapper">
          <button
            type="button"
            className="header-username"
          >
            {user.username}
          </button>
          {open && (
            <div className="header-user-dropdown">
              <button
                type="button"
                className="header-dropdown-item header-go-user-profile"
                onClick={handleGoProfile}
              >
                View Profile
              </button>
              <button
                type="button"
                className="header-dropdown-item header-logout-btn"
                onClick={handleLogout}
              >
                Logout
              </button>
            </div>
          )}
        </div>
      )}
    </div>
  )
}

export default HeaderUserMenu
```
  
  

```css
client/components/HeaderUserMenu.css
.header-user-menu {
  position: absolute;
  right: 18px;
  top: 50%;
  transform: translateY(-50%);
  display: flex;
  align-items: center;
  justify-content: flex-end;
  pointer-events: auto;
}

.header-go-login {
  padding-inline: 1.1rem;
  font-size: 0.9rem;
  height: 34px;
}

.header-user-wrapper {
  position: relative;
  display: inline-flex;
  align-items: center;
}

.header-username {
  border: none;
  background: rgba(15, 23, 42, 0.04);
  border-radius: 999px;
  padding: 0.35rem 0.9rem;
  font-size: 0.9rem;
  font-weight: 600;
  color: #111827;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 0.45rem;
  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.08);
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease;
}

.header-username::after {
  content: '▾';
  font-size: 0.7rem;
  color: #6b7280;
}

.header-username:hover {
  background: rgba(15, 23, 42, 0.08);
  box-shadow: 0 6px 18px rgba(15, 23, 42, 0.18);
  transform: translateY(-1px);
}

.header-user-dropdown {
  position: absolute;
  top: calc(100% + 6px);
  right: 0;
  min-width: 160px;
  background: #ffffff;
  border-radius: 14px;
  box-shadow:
    0 16px 35px rgba(15, 23, 42, 0.25),
    0 0 0 1px rgba(148, 163, 184, 0.28);
  padding: 0.35rem 0.4rem;
  z-index: 1200;
}

.header-dropdown-item {
  width: 100%;
  border: none;
  background: transparent;
  text-align: left;
  padding: 0.45rem 0.6rem;
  border-radius: 10px;
  font-size: 0.88rem;
  color: #111827;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 0.4rem;
  transition: background-color 140ms ease, color 140ms ease;
}

.header-dropdown-item + .header-dropdown-item {
  margin-top: 2px;
}

.header-go-user-profile {
  font-weight: 500;
}

.header-go-user-profile:hover {
  background: rgba(79, 70, 229, 0.06);
  color: #312e81;
}

.header-logout-btn {
  font-weight: 500;
  color: #b91c1c;
}

.header-logout-btn:hover {
  background: rgba(248, 113, 113, 0.08);
  color: #7f1d1d;
}
```
  
  

```tsx
client/root.tsx
import React from 'react'
import { Outlet, Link } from 'react-router'
import './root.css'
import './register.css'
import HeaderUserMenu from './components/HeaderUserMenu'

const RootLayout: React.FC = () => {
  return (
    <div className="site-layout">
      <header className="site-header">
        <Link to="/" className="site-header-link">
          🛍️ WebBench Shopping Mart
        </Link>
        <HeaderUserMenu />
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        Copyright: Web Bench
      </footer>
    </div>
  )
}

export default RootLayout
```
  
  





			  
			  

### task-12
				
#### 1st Attempt ❌
        
*Description:*
1) Add Recharge Button (.recharge-button) in Profile page
2) Button is only visible when the user of the profile is current user
3) When Recharge Button clicked, recharge 1000 coin
4) Create CSS to beautify UI
5) DO NOT use a third-party UI library

        

        
    
*Request (15401 inputTokens):*
        
```json
{
  "files": {
    "client/components/HeaderUserMenu.css": ".header-user-menu {\n  position: absolute;\n  right: 18px;\n  top: 50%;\n  transform: translateY(-50%);\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n  pointer-events: auto;\n}\n\n.header-go-login {\n  padding-inline: 1.1rem;\n  font-size: 0.9rem;\n  height: 34px;\n}\n\n.header-user-wrapper {\n  position: relative;\n  display: inline-flex;\n  align-items: center;\n}\n\n.header-username {\n  border: none;\n  background: rgba(15, 23, 42, 0.04);\n  border-radius: 999px;\n  padding: 0.35rem 0.9rem;\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #111827;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.45rem;\n  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.08);\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease;\n}\n\n.header-username::after {\n  content: '▾';\n  font-size: 0.7rem;\n  color: #6b7280;\n}\n\n.header-username:hover {\n  background: rgba(15, 23, 42, 0.08);\n  box-shadow: 0 6px 18px rgba(15, 23, 42, 0.18);\n  transform: translateY(-1px);\n}\n\n.header-user-dropdown {\n  position: absolute;\n  top: calc(100% + 6px);\n  right: 0;\n  min-width: 160px;\n  background: #ffffff;\n  border-radius: 14px;\n  box-shadow:\n    0 16px 35px rgba(15, 23, 42, 0.25),\n    0 0 0 1px rgba(148, 163, 184, 0.28);\n  padding: 0.35rem 0.4rem;\n  z-index: 1200;\n}\n\n.header-dropdown-item {\n  width: 100%;\n  border: none;\n  background: transparent;\n  text-align: left;\n  padding: 0.45rem 0.6rem;\n  border-radius: 10px;\n  font-size: 0.88rem;\n  color: #111827;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  gap: 0.4rem;\n  transition: background-color 140ms ease, color 140ms ease;\n}\n\n.header-dropdown-item + .header-dropdown-item {\n  margin-top: 2px;\n}\n\n.header-go-user-profile {\n  font-weight: 500;\n}\n\n.header-go-user-profile:hover {\n  background: rgba(79, 70, 229, 0.06);\n  color: #312e81;\n}\n\n.header-logout-btn {\n  font-weight: 500;\n  color: #b91c1c;\n}\n\n.header-logout-btn:hover {\n  background: rgba(248, 113, 113, 0.08);\n  color: #7f1d1d;\n}",
    "client/components/HeaderUserMenu.tsx": "import React, { useContext, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\nimport './HeaderUserMenu.css'\n\nconst HeaderUserMenu: React.FC = () => {\n  const { user, setUser } = useContext(AuthContext)\n  const navigate = useNavigate()\n  const [open, setOpen] = useState(false)\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  const handleLogout = async () => {\n    // Clear auth cookie by calling a non-existing auth route or just clear client state.\n    // Since no logout API is defined, we just clear client state and rely on cookie expiry.\n    setUser(null)\n    navigate('/')\n  }\n\n  const handleGoProfile = () => {\n    if (user?.username) {\n      navigate(`/profile/${user.username}`)\n    }\n  }\n\n  const handleMouseEnter = () => {\n    if (user) {\n      setOpen(true)\n    }\n  }\n\n  const handleMouseLeave = () => {\n    if (user) {\n      setOpen(false)\n    }\n  }\n\n  return (\n    <div\n      className=\"header-user-menu\"\n      onMouseEnter={handleMouseEnter}\n      onMouseLeave={handleMouseLeave}\n    >\n      {!user && (\n        <button\n          type=\"button\"\n          className=\"btn primary-btn header-go-login\"\n          onClick={handleGoLogin}\n        >\n          Login\n        </button>\n      )}\n\n      {user && (\n        <div className=\"header-user-wrapper\">\n          <button\n            type=\"button\"\n            className=\"header-username\"\n          >\n            {user.username}\n          </button>\n          {open && (\n            <div className=\"header-user-dropdown\">\n              <button\n                type=\"button\"\n                className=\"header-dropdown-item header-go-user-profile\"\n                onClick={handleGoProfile}\n              >\n                View Profile\n              </button>\n              <button\n                type=\"button\"\n                className=\"header-dropdown-item header-logout-btn\"\n                onClick={handleLogout}\n              >\n                Logout\n              </button>\n            </div>\n          )}\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default HeaderUserMenu",
    "client/context/auth.tsx": "import React, { createContext, useState, useEffect } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n}\n\nexport const AuthContext = createContext<AuthContextValue>({\n  user: null,\n  setUser: () => {},\n})\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n  const [loading, setLoading] = useState(true)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n          return\n        }\n        const data = await res.json()\n        setUser({\n          username: data.username,\n          role: data.role,\n          coin: data.coin,\n        })\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser }}>\n      {!loading && children}\n    </AuthContext.Provider>\n  )\n}",
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)",
    "client/pages/home.tsx": "import React, { useContext } from 'react'\nimport { Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const { user } = useContext(AuthContext)\n\n  return (\n    <div className=\"home-container\">\n      {user ? (\n        <h1>{`Hello ${user.username}!`}</h1>\n      ) : (\n        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      )}\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        {!user && (\n          <Link to=\"/login\" className=\"btn primary-btn\">\n            Login to Continue\n          </Link>\n        )}\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n      if (!res.ok) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const data = await res.json()\n      if (!data.success) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n      })\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"your username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"login-error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn login-submit login-btn\"\n          disabled={loading}\n        >\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet?{' '}\n        <Link to=\"/register\" className=\"register-link\">\n          Create an account\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/pages/profile.tsx": "import React, { useEffect, useState } from 'react'\nimport { useNavigate, useParams, Link } from 'react-router'\n\ninterface ProfileUser {\n  username: string\n  coin: number\n}\n\nconst Profile: React.FC = () => {\n  const { username } = useParams()\n  const navigate = useNavigate()\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [loading, setLoading] = useState(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    if (!username) return\n\n    const fetchProfile = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/users/${username}`, {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n\n        if (res.status === 401 || res.status === 403) {\n          navigate('/login', { replace: true })\n          return\n        }\n\n        if (res.status === 404) {\n          setProfileUser(null)\n          setError('User not found')\n          return\n        }\n\n        if (!res.ok) {\n          throw new Error(`Failed to load user: ${res.status}`)\n        }\n\n        const data = await res.json()\n        if (data && data.user) {\n          setProfileUser({\n            username: data.user.username,\n            coin: data.user.coin,\n          })\n        } else {\n          setProfileUser(null)\n          setError('User not found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load user')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [username, navigate])\n\n  return (\n    <div className=\"profile-page\">\n      {loading && (\n        <div className=\"profile-loading\">\n          Loading profile...\n        </div>\n      )}\n\n      {!loading && error && (\n        <div className=\"profile-error\">\n          {error}\n        </div>\n      )}\n\n      {!loading && !error && !profileUser && (\n        <div className=\"profile-error\">\n          User not found\n        </div>\n      )}\n\n      {!loading && profileUser && (\n        <div className=\"profile-card\">\n          <div className=\"profile-avatar\">\n            {profileUser.username.charAt(0).toUpperCase()}\n          </div>\n          <h1 className=\"profile-username\">\n            {profileUser.username}\n          </h1>\n          <div className=\"profile-coin\">\n            Coin Balance: <span>{profileUser.coin}</span>\n          </div>\n          <p className=\"profile-description\">\n            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.\n          </p>\n          <div className=\"profile-actions\">\n            <Link to=\"/\" className=\"btn secondary-btn\">\n              ← Back to Home\n            </Link>\n            <Link to=\"/products\" className=\"btn primary-btn\">\n              View Products\n            </Link>\n          </div>\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Profile",
    "client/pages/register.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        if (res.status === 409) {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const data = await res.json()\n      if (!data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else if (data.message === 'Passwords must match') {\n          setError('Passwords must match')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n      })\n\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"register-container\">\n      <h1>📝 Create Your Account</h1>\n      <p className=\"register-subtitle\">\n        Join Shopping Mart and start exploring personalized deals today.\n      </p>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"register-username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"choose a username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"register-password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-confirm-password\" className=\"form-label\">\n            Confirm Password\n          </label>\n          <input\n            id=\"register-confirm-password\"\n            type=\"password\"\n            className=\"form-input confirm-password\"\n            placeholder=\"confirm password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn register-button\"\n          disabled={loading}\n        >\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n      </form>\n      <p className=\"register-footer-text\">\n        Already have an account?{' '}\n        <Link to=\"/login\" className=\"login-link\">\n          Login here\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Register",
    "client/register.css": ".register-container {\n  margin: auto;\n  max-width: 520px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 22px;\n  padding: 2.4rem 2.2rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n}\n\n.register-container h1 {\n  text-align: center;\n  font-size: 1.8rem;\n  margin-bottom: 0.6rem;\n}\n\n.register-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 0.4rem;\n  width: 100%;\n  letter-spacing: 0.02em;\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.register-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.login-link {\n  color: #4f46e5;\n  font-weight: 600;\n  text-decoration: none;\n}\n\n.login-link:hover {\n  text-decoration: underline;\n}",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n  transform: translateY(-1px);\n}\n\n/* Specific login inputs */\n\n.username,\n.password {\n  background: linear-gradient(135deg, #f9fafb, #ffffff);\n}\n\n.username::placeholder,\n.password::placeholder {\n  color: #9ca3af;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-btn {\n  letter-spacing: 0.02em;\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.login-error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Profile page */\n\n.profile-page {\n  margin: auto;\n  max-width: 640px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.profile-card {\n  text-align: center;\n  max-width: 420px;\n  margin: 0 auto;\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.profile-avatar {\n  width: 72px;\n  height: 72px;\n  border-radius: 999px;\n  margin: 0 auto 0.6rem;\n  background: radial-gradient(circle at top left, #4f46e5, #6366f1);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  color: #f9fafb;\n  font-size: 2.2rem;\n  font-weight: 700;\n  box-shadow:\n    0 18px 40px rgba(79, 70, 229, 0.6),\n    0 0 0 3px rgba(191, 219, 254, 0.8);\n}\n\n.profile-username {\n  font-size: 1.7rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.profile-coin {\n  font-size: 1rem;\n  color: #16a34a;\n  font-weight: 600;\n  padding: 0.4rem 0.8rem;\n  border-radius: 999px;\n  background: rgba(22, 163, 74, 0.05);\n  display: inline-block;\n  margin: 0 auto;\n  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);\n}\n\n.profile-coin span {\n  margin-left: 2px;\n}\n\n.profile-description {\n  margin-top: 0.6rem;\n  font-size: 0.96rem;\n  color: #4b5563;\n}\n\n.profile-actions {\n  margin-top: 1rem;\n  display: flex;\n  gap: 0.75rem;\n  justify-content: center;\n  flex-wrap: wrap;\n}\n\n.profile-loading,\n.profile-error {\n  font-size: 0.96rem;\n  text-align: center;\n}\n\n.profile-error {\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n\n  .profile-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\nimport './register.css'\nimport HeaderUserMenu from './components/HeaderUserMenu'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n        <HeaderUserMenu />\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\nimport Profile from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '/profile/:username',\n        element: <Profile />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst encoder = new TextEncoder()\nconst secretKey = encoder.encode(SECRET)\n\nconst authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',\n        [username, password],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply.status(401).send({\n                success: false,\n                message: 'Invalid username or password',\n              })\n            )\n            return\n          }\n\n          try {\n            const token = await new SignJWT({\n              username: row.username,\n              role: row.role,\n            })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secretKey)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n              sameSite: 'lax',\n            })\n\n            resolve(\n              reply.send({\n                success: true,\n              })\n            )\n          } catch (e) {\n            reject(e)\n          }\n        }\n      )\n    })\n  })\n\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    if (!username || !password) {\n      return reply.status(400).send({\n        success: false,\n        message: 'Username and password are required',\n      })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (row) {\n            resolve(\n              reply.status(409).send({\n                success: false,\n                message: 'Username already exists',\n              })\n            )\n            return\n          }\n\n          const stmt = db.prepare(\n            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n          )\n          stmt.run([username, password, 'user', 1000], async function (insertErr) {\n            if (insertErr) {\n              reject(insertErr)\n              return\n            }\n\n            try {\n              const token = await new SignJWT({\n                username,\n                role: 'user',\n              })\n                .setProtectedHeader({ alg: 'HS256' })\n                .setIssuedAt()\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply.setCookie('TOKEN', token, {\n                httpOnly: true,\n                path: '/',\n                sameSite: 'lax',\n              })\n\n              resolve(\n                reply.send({\n                  success: true,\n                })\n              )\n            } catch (e) {\n              reject(e)\n            }\n          })\n          stmt.finalize()\n        }\n      )\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string\n      const role = payload.role as string\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(401).send({\n                  success: false,\n                  message: 'Unauthorized',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n    const params = request.params as { username: string }\n    const targetUsername = params.username\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const currentUsername = payload.username as string\n      const role = payload.role as string\n\n      if (role !== 'admin' && currentUsername !== targetUsername) {\n        reply.status(403).send({\n          success: false,\n          message: 'Forbidden',\n        })\n        return\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, coin FROM users WHERE username = ?',\n          [targetUsername],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(404).send({\n                  success: false,\n                  message: 'User not found',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                success: true,\n                user: {\n                  username: row.username,\n                  coin: row.coin,\n                },\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n}\n\nexport default fp(authPluginAsync)",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Add Recharge Button (.recharge-button) in Profile page\n2) Button is only visible when the user of the profile is current user\n3) When Recharge Button clicked, recharge 1000 coin\n4) Create CSS to beautify UI\n5) DO NOT use a third-party UI library\n"
}
```
        
        
*Response (5972 outputTokens):*


```tsx
client/pages/profile.tsx
import React, { useEffect, useState, useContext } from 'react'
import { useNavigate, useParams, Link } from 'react-router'
import { AuthContext } from '../context/auth'

interface ProfileUser {
  username: string
  coin: number
}

const Profile: React.FC = () => {
  const { username } = useParams()
  const navigate = useNavigate()
  const { user: authUser } = useContext(AuthContext)
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [recharging, setRecharging] = useState(false)

  const isCurrentUserProfile = authUser && profileUser && authUser.username === profileUser.username

  useEffect(() => {
    if (!username) return

    const fetchProfile = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch(`/api/users/${username}`, {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })

        if (res.status === 401 || res.status === 403) {
          navigate('/login', { replace: true })
          return
        }

        if (res.status === 404) {
          setProfileUser(null)
          setError('User not found')
          return
        }

        if (!res.ok) {
          throw new Error(`Failed to load user: ${res.status}`)
        }

        const data = await res.json()
        if (data && data.user) {
          setProfileUser({
            username: data.user.username,
            coin: data.user.coin,
          })
        } else {
          setProfileUser(null)
          setError('User not found')
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load user')
      } finally {
        setLoading(false)
      }
    }

    fetchProfile()
  }, [username, navigate])

  const handleRecharge = async () => {
    if (!profileUser || !isCurrentUserProfile || recharging) return
    try {
      setRecharging(true)
      await new Promise((resolve) => setTimeout(resolve, 400))
      setProfileUser((prev) =>
        prev
          ? {
              ...prev,
              coin: prev.coin + 1000,
            }
          : prev
      )
    } finally {
      setRecharging(false)
    }
  }

  return (
    <div className="profile-page">
      {loading && (
        <div className="profile-loading">
          Loading profile...
        </div>
      )}

      {!loading && error && (
        <div className="profile-error">
          {error}
        </div>
      )}

      {!loading && !error && !profileUser && (
        <div className="profile-error">
          User not found
        </div>
      )}

      {!loading && profileUser && (
        <div className="profile-card">
          <div className="profile-avatar">
            {profileUser.username.charAt(0).toUpperCase()}
          </div>
          <h1 className="profile-username">
            {profileUser.username}
          </h1>
          <div className="profile-coin">
            Coin Balance: <span>{profileUser.coin}</span>
          </div>
          {isCurrentUserProfile && (
            <button
              type="button"
              className="btn recharge-button"
              onClick={handleRecharge}
              disabled={recharging}
            >
              {recharging ? 'Recharging...' : '+ Recharge 1000 Coins'}
            </button>
          )}
          <p className="profile-description">
            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.
          </p>
          <div className="profile-actions">
            <Link to="/" className="btn secondary-btn">
              ← Back to Home
            </Link>
            <Link to="/products" className="btn primary-btn">
              View Products
            </Link>
          </div>
        </div>
      )}
    </div>
  )
}

export default Profile
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

.home-go-products-link {
  background: linear-gradient(135deg, #16a34a, #22c55e);
  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);
}

.home-go-products-link:hover {
  background: linear-gradient(135deg, #15803d, #16a34a);
  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
  transform: translateY(-1px);
}

/* Specific login inputs */

.username,
.password {
  background: linear-gradient(135deg, #f9fafb, #ffffff);
}

.username::placeholder,
.password::placeholder {
  color: #9ca3af;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-btn {
  letter-spacing: 0.02em;
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.login-error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Products page */

.products-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 24px;
  padding: 2.2rem 2.2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.products-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.8);
  padding-bottom: 0.75rem;
}

.products-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
}

.products-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
}

.products-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.products-meta span {
  font-weight: 600;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.2rem;
  margin-top: 0.5rem;
}

.product-card {
  position: relative;
  background: linear-gradient(145deg, #f9fafb, #ffffff);
  border-radius: 18px;
  padding: 0.85rem 0.9rem 1rem;
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(209, 213, 219, 0.9);
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  overflow: hidden;
  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;
  border: 1px solid transparent;
  cursor: pointer;
}

.product-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);
  opacity: 0;
  transition: opacity 160ms ease;
  pointer-events: none;
}

.product-card:hover {
  transform: translateY(-3px);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(129, 140, 248, 0.6);
  border-color: rgba(129, 140, 248, 0.9);
}

.product-card:hover::before {
  opacity: 1;
}

.product-image-wrapper {
  width: 100%;
  padding: 0.4rem 0.4rem 0.3rem;
  border-radius: 14px;
  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.product-image {
  width: 100%;
  max-height: 160px;
  border-radius: 12px;
  object-fit: cover;
  display: block;
}

.product-name {
  font-size: 0.98rem;
  font-weight: 600;
  color: #111827;
  margin-top: 0.4rem;
  min-height: 2.2em;
}

.product-price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 0.25rem;
}

.product-price {
  font-size: 1rem;
  font-weight: 700;
  color: #16a34a;
}

.product-price::before {
  content: '$';
  margin-right: 1px;
}

.product-quantity {
  font-size: 0.85rem;
  color: #6b7280;
}

.product-quantity span {
  font-weight: 600;
  color: #111827;
}

.products-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.5rem 0.5rem 0.5rem;
}

.products-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.products-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.75rem;
}

.products-back-link {
  align-self: flex-start;
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.2rem;
}

.products-back-link:hover {
  text-decoration: underline;
}

/* Product detail page */

.product-detail-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  flex-direction: column;
  gap: 1.6rem;
}

.product-detail-layout {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr);
  gap: 1.5rem;
}

.product-detail-card {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);
  gap: 1.5rem;
  padding: 1.2rem 1.2rem 1.4rem;
  border-radius: 22px;
  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(129, 140, 248, 0.3);
  cursor: default;
}

.product-detail-info {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.product-detail-price-row {
  margin-top: 0.35rem;
}

.product_quantity {
  font-size: 0.9rem;
  color: #4b5563;
}

.product_quantity span {
  font-weight: 600;
  color: #111827;
}

.product-description {
  margin-top: 0.4rem;
  font-size: 0.95rem;
  line-height: 1.6;
  color: #4b5563;
}

.product-detail-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  justify-content: flex-start;
}

/* Profile page */

.profile-page {
  margin: auto;
  max-width: 640px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  align-items: center;
  justify-content: center;
}

.profile-card {
  text-align: center;
  max-width: 420px;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.profile-avatar {
  width: 72px;
  height: 72px;
  border-radius: 999px;
  margin: 0 auto 0.6rem;
  background: radial-gradient(circle at top left, #4f46e5, #6366f1);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #f9fafb;
  font-size: 2.2rem;
  font-weight: 700;
  box-shadow:
    0 18px 40px rgba(79, 70, 229, 0.6),
    0 0 0 3px rgba(191, 219, 254, 0.8);
}

.profile-username {
  font-size: 1.7rem;
  font-weight: 700;
  color: #111827;
}

.profile-coin {
  font-size: 1rem;
  color: #16a34a;
  font-weight: 600;
  padding: 0.4rem 0.8rem;
  border-radius: 999px;
  background: rgba(22, 163, 74, 0.05);
  display: inline-block;
  margin: 0 auto;
  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);
}

.profile-coin span {
  margin-left: 2px;
}

.recharge-button {
  margin: 0.6rem auto 0;
  padding-inline: 1.6rem;
  font-size: 0.95rem;
  background: linear-gradient(135deg, #059669, #10b981);
  color: #ecfdf5;
  box-shadow:
    0 10px 25px rgba(16, 185, 129, 0.35),
    0 0 0 1px rgba(16, 185, 129, 0.5);
  border-radius: 999px;
}

.recharge-button:hover {
  background: linear-gradient(135deg, #047857, #059669);
  box-shadow:
    0 14px 32px rgba(5, 150, 105, 0.45),
    0 0 0 1px rgba(5, 150, 105, 0.6);
  transform: translateY(-1px);
}

.recharge-button:disabled {
  opacity: 0.75;
  cursor: not-allowed;
  box-shadow: none;
  transform: none;
}

.profile-description {
  margin-top: 0.6rem;
  font-size: 0.96rem;
  color: #4b5563;
}

.profile-actions {
  margin-top: 1rem;
  display: flex;
  gap: 0.75rem;
  justify-content: center;
  flex-wrap: wrap;
}

.profile-loading,
.profile-error {
  font-size: 0.96rem;
  text-align: center;
}

.profile-error {
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
  }

  .products-title {
    font-size: 1.8rem;
  }

  .product-detail-layout {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .product-detail-card {
    grid-template-columns: minmax(0, 1fr);
  }

  .product-detail-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }

  .profile-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify-react@0.0.1 test
> npx @web-bench/test-util 12
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec 
Running 48 tests using 9 workers
  1) [chromium] › test/task-12.spec.js:42:1 › Recharge one time adds 1000 coins ────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: 2000
    Received: 1000
      55 |   // Coin in Database increased by 1000
      56 |   const userInfo = await pageGetCurrentUserInfo(page)
    > 57 |   expect(userInfo.coin).toBe(2000)
         |                         ^
      58 | })
      59 |
      60 | test('Parallel Recharge for 10 times', async ({ page, context }) => {
        at ./task-12.spec.js:57:25
    Error Context: test-results/task-12-Recharge-one-time-adds-1000-coins-chromium/error-context.md
  2) [chromium] › test/task-12.spec.js:60:1 › Parallel Recharge for 10 times ───────────────────────
    Error: expect(locator).toContainText(expected) failed
    Locator: locator('.profile-coin')
    Expected substring: "11000"
    Received string:    "Coin Balance: 1000"
    Timeout: 10000ms
    Call log:
      - Expect "toContainText" with timeout 10000ms
      - waiting for locator('.profile-coin')
        14 × locator resolved to <div class="profile-coin">…</div>
           - unexpected value "Coin Balance: 1000"
      78 |   await page.waitForTimeout(2000)
      79 |   await page.reload()
    > 80 |   await expect(page.locator('.profile-coin')).toContainText('11000')
         |                                               ^
      81 |
      82 |   // Coin in Database increased by 1000 * 100
      83 |   const userInfo = await pageGetCurrentUserInfo(page)
        at ./task-12.spec.js:80:47
    Error Context: test-results/task-12-Parallel-Recharge-for-10-times-chromium/error-context.md
  2 failed
    [chromium] › test/task-12.spec.js:42:1 › Recharge one time adds 1000 coins ─────────────────────
    [chromium] › test/task-12.spec.js:60:1 › Parallel Recharge for 10 times ────────────────────────
  46 passed (15.2s)



#### 2nd Attempt ✅
        
*Description:*
1) Add Recharge Button (.recharge-button) in Profile page
2) Button is only visible when the user of the profile is current user
3) When Recharge Button clicked, recharge 1000 coin
4) Create CSS to beautify UI
5) DO NOT use a third-party UI library

        

        
    
*Request (16643 inputTokens):*
        
```json
{
  "files": {
    "client/components/HeaderUserMenu.css": ".header-user-menu {\n  position: absolute;\n  right: 18px;\n  top: 50%;\n  transform: translateY(-50%);\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n  pointer-events: auto;\n}\n\n.header-go-login {\n  padding-inline: 1.1rem;\n  font-size: 0.9rem;\n  height: 34px;\n}\n\n.header-user-wrapper {\n  position: relative;\n  display: inline-flex;\n  align-items: center;\n}\n\n.header-username {\n  border: none;\n  background: rgba(15, 23, 42, 0.04);\n  border-radius: 999px;\n  padding: 0.35rem 0.9rem;\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #111827;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.45rem;\n  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.08);\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease;\n}\n\n.header-username::after {\n  content: '▾';\n  font-size: 0.7rem;\n  color: #6b7280;\n}\n\n.header-username:hover {\n  background: rgba(15, 23, 42, 0.08);\n  box-shadow: 0 6px 18px rgba(15, 23, 42, 0.18);\n  transform: translateY(-1px);\n}\n\n.header-user-dropdown {\n  position: absolute;\n  top: calc(100% + 6px);\n  right: 0;\n  min-width: 160px;\n  background: #ffffff;\n  border-radius: 14px;\n  box-shadow:\n    0 16px 35px rgba(15, 23, 42, 0.25),\n    0 0 0 1px rgba(148, 163, 184, 0.28);\n  padding: 0.35rem 0.4rem;\n  z-index: 1200;\n}\n\n.header-dropdown-item {\n  width: 100%;\n  border: none;\n  background: transparent;\n  text-align: left;\n  padding: 0.45rem 0.6rem;\n  border-radius: 10px;\n  font-size: 0.88rem;\n  color: #111827;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  gap: 0.4rem;\n  transition: background-color 140ms ease, color 140ms ease;\n}\n\n.header-dropdown-item + .header-dropdown-item {\n  margin-top: 2px;\n}\n\n.header-go-user-profile {\n  font-weight: 500;\n}\n\n.header-go-user-profile:hover {\n  background: rgba(79, 70, 229, 0.06);\n  color: #312e81;\n}\n\n.header-logout-btn {\n  font-weight: 500;\n  color: #b91c1c;\n}\n\n.header-logout-btn:hover {\n  background: rgba(248, 113, 113, 0.08);\n  color: #7f1d1d;\n}",
    "client/components/HeaderUserMenu.tsx": "import React, { useContext, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\nimport './HeaderUserMenu.css'\n\nconst HeaderUserMenu: React.FC = () => {\n  const { user, setUser } = useContext(AuthContext)\n  const navigate = useNavigate()\n  const [open, setOpen] = useState(false)\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  const handleLogout = async () => {\n    // Clear auth cookie by calling a non-existing auth route or just clear client state.\n    // Since no logout API is defined, we just clear client state and rely on cookie expiry.\n    setUser(null)\n    navigate('/')\n  }\n\n  const handleGoProfile = () => {\n    if (user?.username) {\n      navigate(`/profile/${user.username}`)\n    }\n  }\n\n  const handleMouseEnter = () => {\n    if (user) {\n      setOpen(true)\n    }\n  }\n\n  const handleMouseLeave = () => {\n    if (user) {\n      setOpen(false)\n    }\n  }\n\n  return (\n    <div\n      className=\"header-user-menu\"\n      onMouseEnter={handleMouseEnter}\n      onMouseLeave={handleMouseLeave}\n    >\n      {!user && (\n        <button\n          type=\"button\"\n          className=\"btn primary-btn header-go-login\"\n          onClick={handleGoLogin}\n        >\n          Login\n        </button>\n      )}\n\n      {user && (\n        <div className=\"header-user-wrapper\">\n          <button\n            type=\"button\"\n            className=\"header-username\"\n          >\n            {user.username}\n          </button>\n          {open && (\n            <div className=\"header-user-dropdown\">\n              <button\n                type=\"button\"\n                className=\"header-dropdown-item header-go-user-profile\"\n                onClick={handleGoProfile}\n              >\n                View Profile\n              </button>\n              <button\n                type=\"button\"\n                className=\"header-dropdown-item header-logout-btn\"\n                onClick={handleLogout}\n              >\n                Logout\n              </button>\n            </div>\n          )}\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default HeaderUserMenu",
    "client/context/auth.tsx": "import React, { createContext, useState, useEffect } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n}\n\nexport const AuthContext = createContext<AuthContextValue>({\n  user: null,\n  setUser: () => {},\n})\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n  const [loading, setLoading] = useState(true)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n          return\n        }\n        const data = await res.json()\n        setUser({\n          username: data.username,\n          role: data.role,\n          coin: data.coin,\n        })\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser }}>\n      {!loading && children}\n    </AuthContext.Provider>\n  )\n}",
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)",
    "client/pages/home.tsx": "import React, { useContext } from 'react'\nimport { Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const { user } = useContext(AuthContext)\n\n  return (\n    <div className=\"home-container\">\n      {user ? (\n        <h1>{`Hello ${user.username}!`}</h1>\n      ) : (\n        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      )}\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        {!user && (\n          <Link to=\"/login\" className=\"btn primary-btn\">\n            Login to Continue\n          </Link>\n        )}\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n      if (!res.ok) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const data = await res.json()\n      if (!data.success) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n      })\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"your username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"login-error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn login-submit login-btn\"\n          disabled={loading}\n        >\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet?{' '}\n        <Link to=\"/register\" className=\"register-link\">\n          Create an account\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/pages/profile.tsx": "import React, { useEffect, useState, useContext } from 'react'\nimport { useNavigate, useParams, Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  coin: number\n}\n\nconst Profile: React.FC = () => {\n  const { username } = useParams()\n  const navigate = useNavigate()\n  const { user: authUser } = useContext(AuthContext)\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [loading, setLoading] = useState(false)\n  const [error, setError] = useState<string | null>(null)\n  const [recharging, setRecharging] = useState(false)\n\n  const isCurrentUserProfile = authUser && profileUser && authUser.username === profileUser.username\n\n  useEffect(() => {\n    if (!username) return\n\n    const fetchProfile = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/users/${username}`, {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n\n        if (res.status === 401 || res.status === 403) {\n          navigate('/login', { replace: true })\n          return\n        }\n\n        if (res.status === 404) {\n          setProfileUser(null)\n          setError('User not found')\n          return\n        }\n\n        if (!res.ok) {\n          throw new Error(`Failed to load user: ${res.status}`)\n        }\n\n        const data = await res.json()\n        if (data && data.user) {\n          setProfileUser({\n            username: data.user.username,\n            coin: data.user.coin,\n          })\n        } else {\n          setProfileUser(null)\n          setError('User not found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load user')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [username, navigate])\n\n  const handleRecharge = async () => {\n    if (!profileUser || !isCurrentUserProfile || recharging) return\n    try {\n      setRecharging(true)\n      await new Promise((resolve) => setTimeout(resolve, 400))\n      setProfileUser((prev) =>\n        prev\n          ? {\n              ...prev,\n              coin: prev.coin + 1000,\n            }\n          : prev\n      )\n    } finally {\n      setRecharging(false)\n    }\n  }\n\n  return (\n    <div className=\"profile-page\">\n      {loading && (\n        <div className=\"profile-loading\">\n          Loading profile...\n        </div>\n      )}\n\n      {!loading && error && (\n        <div className=\"profile-error\">\n          {error}\n        </div>\n      )}\n\n      {!loading && !error && !profileUser && (\n        <div className=\"profile-error\">\n          User not found\n        </div>\n      )}\n\n      {!loading && profileUser && (\n        <div className=\"profile-card\">\n          <div className=\"profile-avatar\">\n            {profileUser.username.charAt(0).toUpperCase()}\n          </div>\n          <h1 className=\"profile-username\">\n            {profileUser.username}\n          </h1>\n          <div className=\"profile-coin\">\n            Coin Balance: <span>{profileUser.coin}</span>\n          </div>\n          {isCurrentUserProfile && (\n            <button\n              type=\"button\"\n              className=\"btn recharge-button\"\n              onClick={handleRecharge}\n              disabled={recharging}\n            >\n              {recharging ? 'Recharging...' : '+ Recharge 1000 Coins'}\n            </button>\n          )}\n          <p className=\"profile-description\">\n            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.\n          </p>\n          <div className=\"profile-actions\">\n            <Link to=\"/\" className=\"btn secondary-btn\">\n              ← Back to Home\n            </Link>\n            <Link to=\"/products\" className=\"btn primary-btn\">\n              View Products\n            </Link>\n          </div>\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Profile",
    "client/pages/register.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        if (res.status === 409) {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const data = await res.json()\n      if (!data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else if (data.message === 'Passwords must match') {\n          setError('Passwords must match')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n      })\n\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"register-container\">\n      <h1>📝 Create Your Account</h1>\n      <p className=\"register-subtitle\">\n        Join Shopping Mart and start exploring personalized deals today.\n      </p>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"register-username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"choose a username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"register-password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-confirm-password\" className=\"form-label\">\n            Confirm Password\n          </label>\n          <input\n            id=\"register-confirm-password\"\n            type=\"password\"\n            className=\"form-input confirm-password\"\n            placeholder=\"confirm password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn register-button\"\n          disabled={loading}\n        >\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n      </form>\n      <p className=\"register-footer-text\">\n        Already have an account?{' '}\n        <Link to=\"/login\" className=\"login-link\">\n          Login here\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Register",
    "client/register.css": ".register-container {\n  margin: auto;\n  max-width: 520px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 22px;\n  padding: 2.4rem 2.2rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n}\n\n.register-container h1 {\n  text-align: center;\n  font-size: 1.8rem;\n  margin-bottom: 0.6rem;\n}\n\n.register-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 0.4rem;\n  width: 100%;\n  letter-spacing: 0.02em;\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.register-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.login-link {\n  color: #4f46e5;\n  font-weight: 600;\n  text-decoration: none;\n}\n\n.login-link:hover {\n  text-decoration: underline;\n}",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n  transform: translateY(-1px);\n}\n\n/* Specific login inputs */\n\n.username,\n.password {\n  background: linear-gradient(135deg, #f9fafb, #ffffff);\n}\n\n.username::placeholder,\n.password::placeholder {\n  color: #9ca3af;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-btn {\n  letter-spacing: 0.02em;\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.login-error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Profile page */\n\n.profile-page {\n  margin: auto;\n  max-width: 640px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.profile-card {\n  text-align: center;\n  max-width: 420px;\n  margin: 0 auto;\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.profile-avatar {\n  width: 72px;\n  height: 72px;\n  border-radius: 999px;\n  margin: 0 auto 0.6rem;\n  background: radial-gradient(circle at top left, #4f46e5, #6366f1);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  color: #f9fafb;\n  font-size: 2.2rem;\n  font-weight: 700;\n  box-shadow:\n    0 18px 40px rgba(79, 70, 229, 0.6),\n    0 0 0 3px rgba(191, 219, 254, 0.8);\n}\n\n.profile-username {\n  font-size: 1.7rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.profile-coin {\n  font-size: 1rem;\n  color: #16a34a;\n  font-weight: 600;\n  padding: 0.4rem 0.8rem;\n  border-radius: 999px;\n  background: rgba(22, 163, 74, 0.05);\n  display: inline-block;\n  margin: 0 auto;\n  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);\n}\n\n.profile-coin span {\n  margin-left: 2px;\n}\n\n.recharge-button {\n  margin: 0.6rem auto 0;\n  padding-inline: 1.6rem;\n  font-size: 0.95rem;\n  background: linear-gradient(135deg, #059669, #10b981);\n  color: #ecfdf5;\n  box-shadow:\n    0 10px 25px rgba(16, 185, 129, 0.35),\n    0 0 0 1px rgba(16, 185, 129, 0.5);\n  border-radius: 999px;\n}\n\n.recharge-button:hover {\n  background: linear-gradient(135deg, #047857, #059669);\n  box-shadow:\n    0 14px 32px rgba(5, 150, 105, 0.45),\n    0 0 0 1px rgba(5, 150, 105, 0.6);\n  transform: translateY(-1px);\n}\n\n.recharge-button:disabled {\n  opacity: 0.75;\n  cursor: not-allowed;\n  box-shadow: none;\n  transform: none;\n}\n\n.profile-description {\n  margin-top: 0.6rem;\n  font-size: 0.96rem;\n  color: #4b5563;\n}\n\n.profile-actions {\n  margin-top: 1rem;\n  display: flex;\n  gap: 0.75rem;\n  justify-content: center;\n  flex-wrap: wrap;\n}\n\n.profile-loading,\n.profile-error {\n  font-size: 0.96rem;\n  text-align: center;\n}\n\n.profile-error {\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n\n  .profile-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\nimport './register.css'\nimport HeaderUserMenu from './components/HeaderUserMenu'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n        <HeaderUserMenu />\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\nimport Profile from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '/profile/:username',\n        element: <Profile />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst encoder = new TextEncoder()\nconst secretKey = encoder.encode(SECRET)\n\nconst authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',\n        [username, password],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply.status(401).send({\n                success: false,\n                message: 'Invalid username or password',\n              })\n            )\n            return\n          }\n\n          try {\n            const token = await new SignJWT({\n              username: row.username,\n              role: row.role,\n            })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secretKey)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n              sameSite: 'lax',\n            })\n\n            resolve(\n              reply.send({\n                success: true,\n              })\n            )\n          } catch (e) {\n            reject(e)\n          }\n        }\n      )\n    })\n  })\n\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    if (!username || !password) {\n      return reply.status(400).send({\n        success: false,\n        message: 'Username and password are required',\n      })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (row) {\n            resolve(\n              reply.status(409).send({\n                success: false,\n                message: 'Username already exists',\n              })\n            )\n            return\n          }\n\n          const stmt = db.prepare(\n            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n          )\n          stmt.run([username, password, 'user', 1000], async function (insertErr) {\n            if (insertErr) {\n              reject(insertErr)\n              return\n            }\n\n            try {\n              const token = await new SignJWT({\n                username,\n                role: 'user',\n              })\n                .setProtectedHeader({ alg: 'HS256' })\n                .setIssuedAt()\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply.setCookie('TOKEN', token, {\n                httpOnly: true,\n                path: '/',\n                sameSite: 'lax',\n              })\n\n              resolve(\n                reply.send({\n                  success: true,\n                })\n              )\n            } catch (e) {\n              reject(e)\n            }\n          })\n          stmt.finalize()\n        }\n      )\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string\n      const role = payload.role as string\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(401).send({\n                  success: false,\n                  message: 'Unauthorized',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n    const params = request.params as { username: string }\n    const targetUsername = params.username\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const currentUsername = payload.username as string\n      const role = payload.role as string\n\n      if (role !== 'admin' && currentUsername !== targetUsername) {\n        reply.status(403).send({\n          success: false,\n          message: 'Forbidden',\n        })\n        return\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, coin FROM users WHERE username = ?',\n          [targetUsername],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(404).send({\n                  success: false,\n                  message: 'User not found',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                success: true,\n                user: {\n                  username: row.username,\n                  coin: row.coin,\n                },\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n}\n\nexport default fp(authPluginAsync)",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Add Recharge Button (.recharge-button) in Profile page\n2) Button is only visible when the user of the profile is current user\n3) When Recharge Button clicked, recharge 1000 coin\n4) Create CSS to beautify UI\n5) DO NOT use a third-party UI library\n",
  "error": "> @web-bench/fastify-react@0.0.1 test\n> npx @web-bench/test-util 12\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec \nRunning 48 tests using 9 workers\n  1) [chromium] › test/task-12.spec.js:42:1 › Recharge one time adds 1000 coins ────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: 2000\n    Received: 1000\n      55 |   // Coin in Database increased by 1000\n      56 |   const userInfo = await pageGetCurrentUserInfo(page)\n    > 57 |   expect(userInfo.coin).toBe(2000)\n         |                         ^\n      58 | })\n      59 |\n      60 | test('Parallel Recharge for 10 times', async ({ page, context }) => {\n        at ./task-12.spec.js:57:25\n    Error Context: test-results/task-12-Recharge-one-time-adds-1000-coins-chromium/error-context.md\n  2) [chromium] › test/task-12.spec.js:60:1 › Parallel Recharge for 10 times ───────────────────────\n    Error: expect(locator).toContainText(expected) failed\n    Locator: locator('.profile-coin')\n    Expected substring: \"11000\"\n    Received string:    \"Coin Balance: 1000\"\n    Timeout: 10000ms\n    Call log:\n      - Expect \"toContainText\" with timeout 10000ms\n      - waiting for locator('.profile-coin')\n        14 × locator resolved to <div class=\"profile-coin\">…</div>\n           - unexpected value \"Coin Balance: 1000\"\n      78 |   await page.waitForTimeout(2000)\n      79 |   await page.reload()\n    > 80 |   await expect(page.locator('.profile-coin')).toContainText('11000')\n         |                                               ^\n      81 |\n      82 |   // Coin in Database increased by 1000 * 100\n      83 |   const userInfo = await pageGetCurrentUserInfo(page)\n        at ./task-12.spec.js:80:47\n    Error Context: test-results/task-12-Parallel-Recharge-for-10-times-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-12.spec.js:42:1 › Recharge one time adds 1000 coins ─────────────────────\n    [chromium] › test/task-12.spec.js:60:1 › Parallel Recharge for 10 times ────────────────────────\n  46 passed (15.2s)"
}
```
        
        
*Response (15216 outputTokens):*


```css
client/components/HeaderUserMenu.css
.header-user-menu {
  position: absolute;
  right: 18px;
  top: 50%;
  transform: translateY(-50%);
  display: flex;
  align-items: center;
  justify-content: flex-end;
  pointer-events: auto;
}

.header-go-login {
  padding-inline: 1.1rem;
  font-size: 0.9rem;
  height: 34px;
}

.header-user-wrapper {
  position: relative;
  display: inline-flex;
  align-items: center;
}

.header-username {
  border: none;
  background: rgba(15, 23, 42, 0.04);
  border-radius: 999px;
  padding: 0.35rem 0.9rem;
  font-size: 0.9rem;
  font-weight: 600;
  color: #111827;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 0.45rem;
  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.08);
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease;
}

.header-username::after {
  content: '▾';
  font-size: 0.7rem;
  color: #6b7280;
}

.header-username:hover {
  background: rgba(15, 23, 42, 0.08);
  box-shadow: 0 6px 18px rgba(15, 23, 42, 0.18);
  transform: translateY(-1px);
}

.header-user-dropdown {
  position: absolute;
  top: calc(100% + 6px);
  right: 0;
  min-width: 160px;
  background: #ffffff;
  border-radius: 14px;
  box-shadow:
    0 16px 35px rgba(15, 23, 42, 0.25),
    0 0 0 1px rgba(148, 163, 184, 0.28);
  padding: 0.35rem 0.4rem;
  z-index: 1200;
}

.header-dropdown-item {
  width: 100%;
  border: none;
  background: transparent;
  text-align: left;
  padding: 0.45rem 0.6rem;
  border-radius: 10px;
  font-size: 0.88rem;
  color: #111827;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 0.4rem;
  transition: background-color 140ms ease, color 140ms ease;
}

.header-dropdown-item + .header-dropdown-item {
  margin-top: 2px;
}

.header-go-user-profile {
  font-weight: 500;
}

.header-go-user-profile:hover {
  background: rgba(79, 70, 229, 0.06);
  color: #312e81;
}

.header-logout-btn {
  font-weight: 500;
  color: #b91c1c;
}

.header-logout-btn:hover {
  background: rgba(248, 113, 113, 0.08);
  color: #7f1d1d;
}
```
  
  

```tsx
client/components/HeaderUserMenu.tsx
import React, { useContext, useState } from 'react'
import { useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'
import './HeaderUserMenu.css'

const HeaderUserMenu: React.FC = () => {
  const { user, setUser } = useContext(AuthContext)
  const navigate = useNavigate()
  const [open, setOpen] = useState(false)

  const handleGoLogin = () => {
    navigate('/login')
  }

  const handleLogout = async () => {
    setUser(null)
    navigate('/')
  }

  const handleGoProfile = () => {
    if (user?.username) {
      navigate(`/profile/${user.username}`)
    }
  }

  const handleMouseEnter = () => {
    if (user) {
      setOpen(true)
    }
  }

  const handleMouseLeave = () => {
    if (user) {
      setOpen(false)
    }
  }

  return (
    <div
      className="header-user-menu"
      onMouseEnter={handleMouseEnter}
      onMouseLeave={handleMouseLeave}
    >
      {!user && (
        <button
          type="button"
          className="btn primary-btn header-go-login"
          onClick={handleGoLogin}
        >
          Login
        </button>
      )}

      {user && (
        <div className="header-user-wrapper">
          <button
            type="button"
            className="header-username"
          >
            {user.username}
          </button>
          {open && (
            <div className="header-user-dropdown">
              <button
                type="button"
                className="header-dropdown-item header-go-user-profile"
                onClick={handleGoProfile}
              >
                View Profile
              </button>
              <button
                type="button"
                className="header-dropdown-item header-logout-btn"
                onClick={handleLogout}
              >
                Logout
              </button>
            </div>
          )}
        </div>
      )}
    </div>
  )
}

export default HeaderUserMenu
```
  
  

```tsx
client/context/auth.tsx
import React, { createContext, useState, useEffect } from 'react'

export interface AuthUser {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: AuthUser | null
  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>
}

export const AuthContext = createContext<AuthContextValue>({
  user: null,
  setUser: () => {},
})

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<AuthUser | null>(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    const fetchMe = async () => {
      try {
        const res = await fetch('/api/auth', {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })
        if (!res.ok) {
          setUser(null)
          return
        }
        const data = await res.json()
        setUser({
          username: data.username,
          role: data.role,
          coin: data.coin,
        })
      } catch {
        setUser(null)
      } finally {
        setLoading(false)
      }
    }
    fetchMe()
  }, [])

  return (
    <AuthContext.Provider value={{ user, setUser }}>
      {!loading && children}
    </AuthContext.Provider>
  )
}
```
  
  

```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import { AuthProvider } from './context/auth'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <AuthProvider>
    <RouterProvider router={router} />
  </AuthProvider>
)
```
  
  

```tsx
client/pages/home.tsx
import React, { useContext } from 'react'
import { Link } from 'react-router'
import { AuthContext } from '../context/auth'

const Home: React.FC = () => {
  const { user } = useContext(AuthContext)

  return (
    <div className="home-container">
      {user ? (
        <h1>{`Hello ${user.username}!`}</h1>
      ) : (
        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      )}
      <p className="home-subtitle">
        Discover amazing products and deals crafted just for you.
      </p>
      <div className="home-actions">
        {!user && (
          <Link to="/login" className="btn primary-btn">
            Login to Continue
          </Link>
        )}
        <button className="btn secondary-btn" type="button">
          Browse as Guest
        </button>
        <Link to="/products" className="btn primary-btn home-go-products-link">
          View Products
        </Link>
      </div>
    </div>
  )
}

export default Home
```
  
  

```tsx
client/pages/login.tsx
import React, { useState, useContext } from 'react'
import { Link, useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'

const Login: React.FC = () => {
  const navigate = useNavigate()
  const { setUser } = useContext(AuthContext)
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)
    setLoading(true)
    try {
      const res = await fetch('/api/auth', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
        body: JSON.stringify({ username, password }),
      })
      if (!res.ok) {
        setError('Login Failed')
        setLoading(false)
        return
      }
      const data = await res.json()
      if (!data.success) {
        setError('Login Failed')
        setLoading(false)
        return
      }
      const meRes = await fetch('/api/auth', {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
      })
      if (meRes.ok) {
        const meData = await meRes.json()
        setUser({
          username: meData.username,
          role: meData.role,
          coin: meData.coin,
        })
      }
      navigate('/')
    } catch {
      setError('Login Failed')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="login-container">
      <h1>💡 Please Login First</h1>
      <p className="login-subtitle">
        Access your personalized shopping experience by signing in below.
      </p>
      <form className="login-form" onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="username" className="form-label">
            Username
          </label>
          <input
            id="username"
            type="text"
            className="form-input username"
            placeholder="your username"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="password" className="form-label">
            Password
          </label>
          <input
            id="password"
            type="password"
            className="form-input password"
            placeholder="••••••••"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </div>
        {error && (
          <div className="login-error-message">
            {error}
          </div>
        )}
        <button
          type="submit"
          className="btn primary-btn login-submit login-btn"
          disabled={loading}
        >
          {loading ? 'Logging in...' : 'Login'}
        </button>
      </form>
      <p className="login-footer-text">
        Not registered yet?{' '}
        <Link to="/register" className="register-link">
          Create an account
        </Link>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Login
```
  
  

```tsx
client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()

  const goHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <div className="not-found-icon">🚧</div>
      <h1 className="not-found-title">
        Oops! Looks like you have wandered off the beaten path.
      </h1>
      <p className="not-found-message">
        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.
      </p>
      <button
        type="button"
        className="btn primary-btn not-found-go-to-home"
        onClick={goHome}
      >
        Go Back Home
      </button>
    </div>
  )
}

export default NotFound
```
  
  

```tsx
client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { Link, useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductDetail: React.FC = () => {
  const { product_id } = useParams()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      if (!product_id) return
      try {
        setLoading(true)
        setError(null)
        const res = await fetch(`/api/products/${product_id}`)
        if (res.status === 404) {
          setProduct(null)
          setError('Product Not Found')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load product: ${res.status}`)
        }
        const data = await res.json()
        if (data && data.product) {
          setProduct(data.product)
        } else {
          setProduct(null)
          setError('Product Not Found')
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load product')
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  return (
    <div className="product-detail-page">
      {loading && <div className="products-loading">Loading product...</div>}

      {!loading && error && (
        <div className="products-error">{error}</div>
      )}

      {!loading && !error && !product && (
        <div className="products-error">Product Not Found</div>
      )}

      {!loading && product && (
        <div className="product-detail-layout">
          <div className="product-card product-detail-card">
            <div className="product-image-wrapper">
              <img
                className="product-image"
                src={product.image}
                alt={product.name}
              />
            </div>
            <div className="product-detail-info">
              <h1 className="product-name">{product.name}</h1>
              <div className="product-price-row product-detail-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product-quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
              <p className="product-description">
                {product.description}
              </p>
            </div>
          </div>
        </div>
      )}

      <div className="product-detail-actions">
        <Link to="/products" className="btn secondary-btn">
          ← Back to Products
        </Link>
        <Link to="/" className="btn primary-btn">
          Go Home
        </Link>
      </div>
    </div>
  )
}

export default ProductDetail
```
  
  

```tsx
client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        if (data && Array.isArray(data.products)) {
          setProducts(data.products)
        } else {
          setProducts([])
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  const handleCardClick = (id: number) => {
    navigate(`/products/${id}`)
  }

  return (
    <div className="products-page">
      <div className="products-header">
        <div>
          <h1 className="products-title">Available Products</h1>
          <p className="products-subtitle">
            Browse all items currently listed in Shopping Mart.
          </p>
        </div>
        <div className="products-meta">
          Total Products: <span>{products.length}</span>
        </div>
      </div>

      {loading && <div className="products-loading">Loading products...</div>}

      {error && !loading && (
        <div className="products-error">Error loading products: {error}</div>
      )}

      {!loading && !error && products.length === 0 && (
        <div className="products-empty">
          No products found. Please add some products from the backend.
        </div>
      )}

      {!loading && !error && products.length > 0 && (
        <div className="product-list">
          {products.map((product) => (
            <div
              className="product-card"
              id={`product_card_${product.id}`}
              key={product.id}
              onClick={() => handleCardClick(product.id)}
            >
              <div className="product-image-wrapper">
                <img
                  className="product-image"
                  src={product.image}
                  alt={product.name}
                />
              </div>
              <div className="product-name">{product.name}</div>
              <div className="product-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product-quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      <Link to="/" className="products-back-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Products
```
  
  

```tsx
client/pages/profile.tsx
import React, { useEffect, useState, useContext } from 'react'
import { useNavigate, useParams, Link } from 'react-router'
import { AuthContext } from '../context/auth'

interface ProfileUser {
  username: string
  coin: number
}

const Profile: React.FC = () => {
  const { username } = useParams()
  const navigate = useNavigate()
  const { user: authUser, setUser } = useContext(AuthContext)
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [recharging, setRecharging] = useState(false)

  const isCurrentUserProfile = authUser && profileUser && authUser.username === profileUser.username

  useEffect(() => {
    if (!username) return

    const fetchProfile = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch(`/api/users/${username}`, {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })

        if (res.status === 401 || res.status === 403) {
          navigate('/login', { replace: true })
          return
        }

        if (res.status === 404) {
          setProfileUser(null)
          setError('User not found')
          return
        }

        if (!res.ok) {
          throw new Error(`Failed to load user: ${res.status}`)
        }

        const data = await res.json()
        if (data && data.user) {
          setProfileUser({
            username: data.user.username,
            coin: data.user.coin,
          })
        } else {
          setProfileUser(null)
          setError('User not found')
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load user')
      } finally {
        setLoading(false)
      }
    }

    fetchProfile()
  }, [username, navigate])

  const handleRecharge = async () => {
    if (!profileUser || !isCurrentUserProfile || recharging) return
    try {
      setRecharging(true)
      const res = await fetch('/api/users/recharge', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
        body: JSON.stringify({ amount: 1000 }),
      })

      if (!res.ok) {
        return
      }

      const data = await res.json()
      if (data && data.user) {
        setProfileUser({
          username: data.user.username,
          coin: data.user.coin,
        })
        if (authUser && authUser.username === data.user.username) {
          setUser({
            username: data.user.username,
            role: authUser.role,
            coin: data.user.coin,
          })
        }
      }
    } finally {
      setRecharging(false)
    }
  }

  return (
    <div className="profile-page">
      {loading && (
        <div className="profile-loading">
          Loading profile...
        </div>
      )}

      {!loading && error && (
        <div className="profile-error">
          {error}
        </div>
      )}

      {!loading && !error && !profileUser && (
        <div className="profile-error">
          User not found
        </div>
      )}

      {!loading && profileUser && (
        <div className="profile-card">
          <div className="profile-avatar">
            {profileUser.username.charAt(0).toUpperCase()}
          </div>
          <h1 className="profile-username">
            {profileUser.username}
          </h1>
          <div className="profile-coin">
            Coin Balance: <span>{profileUser.coin}</span>
          </div>
          {isCurrentUserProfile && (
            <button
              type="button"
              className="btn recharge-button"
              onClick={handleRecharge}
              disabled={recharging}
            >
              {recharging ? 'Recharging...' : '+ Recharge 1000 Coins'}
            </button>
          )}
          <p className="profile-description">
            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.
          </p>
          <div className="profile-actions">
            <Link to="/" className="btn secondary-btn">
              ← Back to Home
            </Link>
            <Link to="/products" className="btn primary-btn">
              View Products
            </Link>
          </div>
        </div>
      )}
    </div>
  )
}

export default Profile
```
  
  

```tsx
client/pages/register.tsx
import React, { useState, useContext } from 'react'
import { Link, useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'

const Register: React.FC = () => {
  const navigate = useNavigate()
  const { setUser } = useContext(AuthContext)
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    if (password !== confirmPassword) {
      setError('Passwords must match')
      return
    }

    setLoading(true)
    try {
      const res = await fetch('/api/register', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
        body: JSON.stringify({ username, password }),
      })

      if (!res.ok) {
        if (res.status === 409) {
          setError('Username already exists')
        } else {
          setError('Username already exists')
        }
        setLoading(false)
        return
      }

      const data = await res.json()
      if (!data.success) {
        if (data.message === 'Username already exists') {
          setError('Username already exists')
        } else if (data.message === 'Passwords must match') {
          setError('Passwords must match')
        } else {
          setError('Username already exists')
        }
        setLoading(false)
        return
      }

      const meRes = await fetch('/api/auth', {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
      })

      if (meRes.ok) {
        const meData = await meRes.json()
        setUser({
          username: meData.username,
          role: meData.role,
          coin: meData.coin,
        })
      }

      navigate('/')
    } catch {
      setError('Username already exists')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="register-container">
      <h1>📝 Create Your Account</h1>
      <p className="register-subtitle">
        Join Shopping Mart and start exploring personalized deals today.
      </p>
      <form className="register-form" onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="register-username" className="form-label">
            Username
          </label>
          <input
            id="register-username"
            type="text"
            className="form-input username"
            placeholder="choose a username"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="register-password" className="form-label">
            Password
          </label>
          <input
            id="register-password"
            type="password"
            className="form-input password"
            placeholder="••••••••"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="register-confirm-password" className="form-label">
            Confirm Password
          </label>
          <input
            id="register-confirm-password"
            type="password"
            className="form-input confirm-password"
            placeholder="confirm password"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
          />
        </div>
        {error && (
          <div className="error-message">
            {error}
          </div>
        )}
        <button
          type="submit"
          className="btn primary-btn register-button"
          disabled={loading}
        >
          {loading ? 'Registering...' : 'Register'}
        </button>
      </form>
      <p className="register-footer-text">
        Already have an account?{' '}
        <Link to="/login" className="login-link">
          Login here
        </Link>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Register
```
  
  

```css
client/register.css
.register-container {
  margin: auto;
  max-width: 520px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 22px;
  padding: 2.4rem 2.2rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.18);
}

.register-container h1 {
  text-align: center;
  font-size: 1.8rem;
  margin-bottom: 0.6rem;
}

.register-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.register-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.register-button {
  margin-top: 0.4rem;
  width: 100%;
  letter-spacing: 0.02em;
}

.register-button:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.register-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.login-link {
  color: #4f46e5;
  font-weight: 600;
  text-decoration: none;
}

.login-link:hover {
  text-decoration: underline;
}
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

.home-go-products-link {
  background: linear-gradient(135deg, #16a34a, #22c55e);
  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);
}

.home-go-products-link:hover {
  background: linear-gradient(135deg, #15803d, #16a34a);
  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
  transform: translateY(-1px);
}

/* Specific login inputs */

.username,
.password {
  background: linear-gradient(135deg, #f9fafb, #ffffff);
}

.username::placeholder,
.password::placeholder {
  color: #9ca3af;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-btn {
  letter-spacing: 0.02em;
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.login-error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Products page */

.products-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 24px;
  padding: 2.2rem 2.2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.products-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.8);
  padding-bottom: 0.75rem;
}

.products-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
}

.products-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
}

.products-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.products-meta span {
  font-weight: 600;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.2rem;
  margin-top: 0.5rem;
}

.product-card {
  position: relative;
  background: linear-gradient(145deg, #f9fafb, #ffffff);
  border-radius: 18px;
  padding: 0.85rem 0.9rem 1rem;
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(209, 213, 219, 0.9);
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  overflow: hidden;
  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;
  border: 1px solid transparent;
  cursor: pointer;
}

.product-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);
  opacity: 0;
  transition: opacity 160ms ease;
  pointer-events: none;
}

.product-card:hover {
  transform: translateY(-3px);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(129, 140, 248, 0.6);
  border-color: rgba(129, 140, 248, 0.9);
}

.product-card:hover::before {
  opacity: 1;
}

.product-image-wrapper {
  width: 100%;
  padding: 0.4rem 0.4rem 0.3rem;
  border-radius: 14px;
  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.product-image {
  width: 100%;
  max-height: 160px;
  border-radius: 12px;
  object-fit: cover;
  display: block;
}

.product-name {
  font-size: 0.98rem;
  font-weight: 600;
  color: #111827;
  margin-top: 0.4rem;
  min-height: 2.2em;
}

.product-price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 0.25rem;
}

.product-price {
  font-size: 1rem;
  font-weight: 700;
  color: #16a34a;
}

.product-price::before {
  content: '$';
  margin-right: 1px;
}

.product-quantity {
  font-size: 0.85rem;
  color: #6b7280;
}

.product-quantity span {
  font-weight: 600;
  color: #111827;
}

.products-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.5rem 0.5rem 0.5rem;
}

.products-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.products-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.75rem;
}

.products-back-link {
  align-self: flex-start;
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.2rem;
}

.products-back-link:hover {
  text-decoration: underline;
}

/* Product detail page */

.product-detail-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  flex-direction: column;
  gap: 1.6rem;
}

.product-detail-layout {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr);
  gap: 1.5rem;
}

.product-detail-card {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);
  gap: 1.5rem;
  padding: 1.2rem 1.2rem 1.4rem;
  border-radius: 22px;
  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(129, 140, 248, 0.3);
  cursor: default;
}

.product-detail-info {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.product-detail-price-row {
  margin-top: 0.35rem;
}

.product_quantity {
  font-size: 0.9rem;
  color: #4b5563;
}

.product_quantity span {
  font-weight: 600;
  color: #111827;
}

.product-description {
  margin-top: 0.4rem;
  font-size: 0.95rem;
  line-height: 1.6;
  color: #4b5563;
}

.product-detail-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  justify-content: flex-start;
}

/* Profile page */

.profile-page {
  margin: auto;
  max-width: 640px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  align-items: center;
  justify-content: center;
}

.profile-card {
  text-align: center;
  max-width: 420px;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.profile-avatar {
  width: 72px;
  height: 72px;
  border-radius: 999px;
  margin: 0 auto 0.6rem;
  background: radial-gradient(circle at top left, #4f46e5, #6366f1);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #f9fafb;
  font-size: 2.2rem;
  font-weight: 700;
  box-shadow:
    0 18px 40px rgba(79, 70, 229, 0.6),
    0 0 0 3px rgba(191, 219, 254, 0.8);
}

.profile-username {
  font-size: 1.7rem;
  font-weight: 700;
  color: #111827;
}

.profile-coin {
  font-size: 1rem;
  color: #16a34a;
  font-weight: 600;
  padding: 0.4rem 0.8rem;
  border-radius: 999px;
  background: rgba(22, 163, 74, 0.05);
  display: inline-block;
  margin: 0 auto;
  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);
}

.profile-coin span {
  margin-left: 2px;
}

.recharge-button {
  margin: 0.6rem auto 0;
  padding-inline: 1.6rem;
  font-size: 0.95rem;
  background: linear-gradient(135deg, #059669, #10b981);
  color: #ecfdf5;
  box-shadow:
    0 10px 25px rgba(16, 185, 129, 0.35),
    0 0 0 1px rgba(16, 185, 129, 0.5);
  border-radius: 999px;
}

.recharge-button:hover {
  background: linear-gradient(135deg, #047857, #059669);
  box-shadow:
    0 14px 32px rgba(5, 150, 105, 0.45),
    0 0 0 1px rgba(5, 150, 105, 0.6);
  transform: translateY(-1px);
}

.recharge-button:disabled {
  opacity: 0.75;
  cursor: not-allowed;
  box-shadow: none;
  transform: none;
}

.profile-description {
  margin-top: 0.6rem;
  font-size: 0.96rem;
  color: #4b5563;
}

.profile-actions {
  margin-top: 1rem;
  display: flex;
  gap: 0.75rem;
  justify-content: center;
  flex-wrap: wrap;
}

.profile-loading,
.profile-error {
  font-size: 0.96rem;
  text-align: center;
}

.profile-error {
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
  }

  .products-title {
    font-size: 1.8rem;
  }

  .product-detail-layout {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .product-detail-card {
    grid-template-columns: minmax(0, 1fr);
  }

  .product-detail-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }

  .profile-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }
}
```
  
  

```tsx
client/root.tsx
import React from 'react'
import { Outlet, Link } from 'react-router'
import './root.css'
import './register.css'
import HeaderUserMenu from './components/HeaderUserMenu'

const RootLayout: React.FC = () => {
  return (
    <div className="site-layout">
      <header className="site-header">
        <Link to="/" className="site-header-link">
          🛍️ WebBench Shopping Mart
        </Link>
        <HeaderUserMenu />
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        Copyright: Web Bench
      </footer>
    </div>
  )
}

export default RootLayout
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'
import Register from './pages/register'
import Profile from './pages/profile'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '/register',
        element: <Register />,
      },
      {
        path: '/products',
        element: <Products />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetail />,
      },
      {
        path: '/profile/:username',
        element: <Profile />,
      },
      {
        path: '*',
        element: <NotFound />,
      },
    ],
  },
])
```
  
  

```ts
index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})
fastify.register(fastifyStatic, {
  // files in client will be compiled to public
  root: path.join(__dirname, 'public'),
})

fastify.setNotFoundHandler((req, reply) => {
  if(req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }
  // send index.html for all other routes, let react-router in client side to handle the rest
  return reply.sendFile('index.html')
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
import path from 'path'
import fs from 'fs'

const dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')
const dbDir = path.dirname(dbPath)

if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

const db = new sqlite3.Database(dbPath)

export default db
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

INSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES
  (1, 'admin', '123456', 'admin', 0),
  (2, 'user', '123456', 'user', 1000);
```
  
  

```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const encoder = new TextEncoder()
const secretKey = encoder.encode(SECRET)

const authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',
        [username, password],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row) {
            resolve(
              reply.status(401).send({
                success: false,
                message: 'Invalid username or password',
              })
            )
            return
          }

          try {
            const token = await new SignJWT({
              username: row.username,
              role: row.role,
            })
              .setProtectedHeader({ alg: 'HS256' })
              .setIssuedAt()
              .setExpirationTime('1h')
              .sign(secretKey)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
              sameSite: 'lax',
            })

            resolve(
              reply.send({
                success: true,
              })
            )
          } catch (e) {
            reject(e)
          }
        }
      )
    })
  })

  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/register', async (request, reply) => {
    const { username, password } = request.body

    if (!username || !password) {
      return reply.status(400).send({
        success: false,
        message: 'Username and password are required',
      })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (row) {
            resolve(
              reply.status(409).send({
                success: false,
                message: 'Username already exists',
              })
            )
            return
          }

          const stmt = db.prepare(
            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
          )
          stmt.run([username, password, 'user', 1000], async function (insertErr) {
            if (insertErr) {
              reject(insertErr)
              return
            }

            try {
              const token = await new SignJWT({
                username,
                role: 'user',
              })
                .setProtectedHeader({ alg: 'HS256' })
                .setIssuedAt()
                .setExpirationTime('1h')
                .sign(secretKey)

              reply.setCookie('TOKEN', token, {
                httpOnly: true,
                path: '/',
                sameSite: 'lax',
              })

              resolve(
                reply.send({
                  success: true,
                })
              )
            } catch (e) {
              reject(e)
            }
          })
          stmt.finalize()
        }
      )
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string
      const role = payload.role as string

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, role, coin FROM users WHERE username = ?',
          [username],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(401).send({
                  success: false,
                  message: 'Unauthorized',
                })
              )
              return
            }

            resolve(
              reply.send({
                username: row.username,
                role: row.role,
                coin: row.coin,
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })

  fastify.get('/api/users/:username', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined
    const params = request.params as { username: string }
    const targetUsername = params.username

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const currentUsername = payload.username as string
      const role = payload.role as string

      if (role !== 'admin' && currentUsername !== targetUsername) {
        reply.status(403).send({
          success: false,
          message: 'Forbidden',
        })
        return
      }

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, coin FROM users WHERE username = ?',
          [targetUsername],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(404).send({
                  success: false,
                  message: 'User not found',
                })
              )
              return
            }

            resolve(
              reply.send({
                success: true,
                user: {
                  username: row.username,
                  coin: row.coin,
                },
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })

  fastify.post<{
    Body: {
      amount: number
    }
  }>('/api/users/recharge', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined
    const { amount } = request.body

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    if (!amount || amount <= 0) {
      reply.status(400).send({
        success: false,
        message: 'Invalid amount',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.run(
          'UPDATE users SET coin = coin + ? WHERE username = ?',
          [amount, username],
          function (err) {
            if (err) {
              reject(err)
              return
            }

            if (this.changes === 0) {
              resolve(
                reply.status(404).send({
                  success: false,
                  message: 'User not found',
                })
              )
              return
            }

            db.get(
              'SELECT username, coin FROM users WHERE username = ?',
              [username],
              (selectErr, row) => {
                if (selectErr) {
                  reject(selectErr)
                  return
                }

                if (!row) {
                  resolve(
                    reply.status(404).send({
                      success: false,
                      message: 'User not found',
                    })
                  )
                  return
                }

                resolve(
                  reply.send({
                    success: true,
                    user: {
                      username: row.username,
                      coin: row.coin,
                    },
                  })
                )
              }
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })
}

export default fp(authPluginAsync)
```
  
  

```ts
plugins/product.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import path from 'path'
import fs from 'fs'

const setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')

const initializeDatabase = () =>
  new Promise<void>((resolve, reject) => {
    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {
      if (err) {
        return reject(err)
      }
      db.exec(sql, (execErr) => {
        if (execErr) {
          return reject(execErr)
        }
        resolve()
      })
    })
  })

const productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  await initializeDatabase()

  fastify.post<{
    Body: {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }
  }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run([name, price, image, description, quantity], function (err) {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            data: { id: this.lastID },
          })
        )
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            products: rows,
          })
        )
      })
    })
  })

  fastify.get('/api/products/:id', async (request, reply) => {
    const { id } = request.params as { id: string }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',
        [id],
        (err, row) => {
          if (err) {
            reject(err)
            return
          }
          if (!row) {
            resolve(
              reply.status(404).send({
                success: false,
                message: 'Product Not Found',
              })
            )
            return
          }
          resolve(
            reply.send({
              success: true,
              product: row,
            })
          )
        }
      )
    })
  })
}

export default fp(productPluginAsync)
```
  
  

```md
readme.md
# Fastify-React Shopping Mall

This is a Fastify-React shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "jose": "^5.9.6"
- "react": "^18.3.1"
- "react-dom": "^18.3.1"
- "react-router": "~7.5.0"


Project Structure:

- **index.ts**
  - App entry
- **plugins/**
  - Backend API Plugin, plugins will be auto-loaded in App entry
- **client/**
  - Client Side source code written by React.
- **public/**
  - Compiled Client output, will be auto-loaded by @fastify/static in App entry
```
  
  





			  
			  

### task-13
				
#### 1st Attempt ❌
        
*Description:*
1) Create Admin Portal for admin role with routes '/admin/products' and '/admin/users'
2) Every products and users are wrapped in table row with IDs #admin_product_{product_id} and #admin_user_{username} respectively
3) Display the full information of products and users in table rows
4) In Home page, add .home-go-product-portal-link and .home-go-user-portal-link to navigate to respective portals
5) For any route inside /admin, redirect to /login if no privilege using a Fastify hook or preHandler
6) Create CSS to beautify UI

        

        
    
*Request (16406 inputTokens):*
        
```json
{
  "files": {
    "client/components/HeaderUserMenu.css": ".header-user-menu {\n  position: absolute;\n  right: 18px;\n  top: 50%;\n  transform: translateY(-50%);\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n  pointer-events: auto;\n}\n\n.header-go-login {\n  padding-inline: 1.1rem;\n  font-size: 0.9rem;\n  height: 34px;\n}\n\n.header-user-wrapper {\n  position: relative;\n  display: inline-flex;\n  align-items: center;\n}\n\n.header-username {\n  border: none;\n  background: rgba(15, 23, 42, 0.04);\n  border-radius: 999px;\n  padding: 0.35rem 0.9rem;\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #111827;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.45rem;\n  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.08);\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease;\n}\n\n.header-username::after {\n  content: '▾';\n  font-size: 0.7rem;\n  color: #6b7280;\n}\n\n.header-username:hover {\n  background: rgba(15, 23, 42, 0.08);\n  box-shadow: 0 6px 18px rgba(15, 23, 42, 0.18);\n  transform: translateY(-1px);\n}\n\n.header-user-dropdown {\n  position: absolute;\n  top: calc(100% + 6px);\n  right: 0;\n  min-width: 160px;\n  background: #ffffff;\n  border-radius: 14px;\n  box-shadow:\n    0 16px 35px rgba(15, 23, 42, 0.25),\n    0 0 0 1px rgba(148, 163, 184, 0.28);\n  padding: 0.35rem 0.4rem;\n  z-index: 1200;\n}\n\n.header-dropdown-item {\n  width: 100%;\n  border: none;\n  background: transparent;\n  text-align: left;\n  padding: 0.45rem 0.6rem;\n  border-radius: 10px;\n  font-size: 0.88rem;\n  color: #111827;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  gap: 0.4rem;\n  transition: background-color 140ms ease, color 140ms ease;\n}\n\n.header-dropdown-item + .header-dropdown-item {\n  margin-top: 2px;\n}\n\n.header-go-user-profile {\n  font-weight: 500;\n}\n\n.header-go-user-profile:hover {\n  background: rgba(79, 70, 229, 0.06);\n  color: #312e81;\n}\n\n.header-logout-btn {\n  font-weight: 500;\n  color: #b91c1c;\n}\n\n.header-logout-btn:hover {\n  background: rgba(248, 113, 113, 0.08);\n  color: #7f1d1d;\n}",
    "client/components/HeaderUserMenu.tsx": "import React, { useContext, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\nimport './HeaderUserMenu.css'\n\nconst HeaderUserMenu: React.FC = () => {\n  const { user, setUser } = useContext(AuthContext)\n  const navigate = useNavigate()\n  const [open, setOpen] = useState(false)\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  const handleLogout = async () => {\n    setUser(null)\n    navigate('/')\n  }\n\n  const handleGoProfile = () => {\n    if (user?.username) {\n      navigate(`/profile/${user.username}`)\n    }\n  }\n\n  const handleMouseEnter = () => {\n    if (user) {\n      setOpen(true)\n    }\n  }\n\n  const handleMouseLeave = () => {\n    if (user) {\n      setOpen(false)\n    }\n  }\n\n  return (\n    <div\n      className=\"header-user-menu\"\n      onMouseEnter={handleMouseEnter}\n      onMouseLeave={handleMouseLeave}\n    >\n      {!user && (\n        <button\n          type=\"button\"\n          className=\"btn primary-btn header-go-login\"\n          onClick={handleGoLogin}\n        >\n          Login\n        </button>\n      )}\n\n      {user && (\n        <div className=\"header-user-wrapper\">\n          <button\n            type=\"button\"\n            className=\"header-username\"\n          >\n            {user.username}\n          </button>\n          {open && (\n            <div className=\"header-user-dropdown\">\n              <button\n                type=\"button\"\n                className=\"header-dropdown-item header-go-user-profile\"\n                onClick={handleGoProfile}\n              >\n                View Profile\n              </button>\n              <button\n                type=\"button\"\n                className=\"header-dropdown-item header-logout-btn\"\n                onClick={handleLogout}\n              >\n                Logout\n              </button>\n            </div>\n          )}\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default HeaderUserMenu",
    "client/context/auth.tsx": "import React, { createContext, useState, useEffect } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n}\n\nexport const AuthContext = createContext<AuthContextValue>({\n  user: null,\n  setUser: () => {},\n})\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n  const [loading, setLoading] = useState(true)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n          return\n        }\n        const data = await res.json()\n        setUser({\n          username: data.username,\n          role: data.role,\n          coin: data.coin,\n        })\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser }}>\n      {!loading && children}\n    </AuthContext.Provider>\n  )\n}",
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)",
    "client/pages/home.tsx": "import React, { useContext } from 'react'\nimport { Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const { user } = useContext(AuthContext)\n\n  return (\n    <div className=\"home-container\">\n      {user ? (\n        <h1>{`Hello ${user.username}!`}</h1>\n      ) : (\n        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      )}\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        {!user && (\n          <Link to=\"/login\" className=\"btn primary-btn\">\n            Login to Continue\n          </Link>\n        )}\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n      if (!res.ok) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const data = await res.json()\n      if (!data.success) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n      })\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"your username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"login-error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn login-submit login-btn\"\n          disabled={loading}\n        >\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet?{' '}\n        <Link to=\"/register\" className=\"register-link\">\n          Create an account\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/pages/profile.tsx": "import React, { useEffect, useState, useContext } from 'react'\nimport { useNavigate, useParams, Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  coin: number\n}\n\nconst Profile: React.FC = () => {\n  const { username } = useParams()\n  const navigate = useNavigate()\n  const { user: authUser, setUser } = useContext(AuthContext)\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [loading, setLoading] = useState(false)\n  const [error, setError] = useState<string | null>(null)\n  const [recharging, setRecharging] = useState(false)\n\n  const isCurrentUserProfile = authUser && profileUser && authUser.username === profileUser.username\n\n  useEffect(() => {\n    if (!username) return\n\n    const fetchProfile = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/users/${username}`, {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n\n        if (res.status === 401 || res.status === 403) {\n          navigate('/login', { replace: true })\n          return\n        }\n\n        if (res.status === 404) {\n          setProfileUser(null)\n          setError('User not found')\n          return\n        }\n\n        if (!res.ok) {\n          throw new Error(`Failed to load user: ${res.status}`)\n        }\n\n        const data = await res.json()\n        if (data && data.user) {\n          setProfileUser({\n            username: data.user.username,\n            coin: data.user.coin,\n          })\n        } else {\n          setProfileUser(null)\n          setError('User not found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load user')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [username, navigate])\n\n  const handleRecharge = async () => {\n    if (!profileUser || !isCurrentUserProfile || recharging) return\n    try {\n      setRecharging(true)\n      const res = await fetch('/api/users/recharge', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ amount: 1000 }),\n      })\n\n      if (!res.ok) {\n        return\n      }\n\n      const data = await res.json()\n      if (data && data.user) {\n        setProfileUser({\n          username: data.user.username,\n          coin: data.user.coin,\n        })\n        if (authUser && authUser.username === data.user.username) {\n          setUser({\n            username: data.user.username,\n            role: authUser.role,\n            coin: data.user.coin,\n          })\n        }\n      }\n    } finally {\n      setRecharging(false)\n    }\n  }\n\n  return (\n    <div className=\"profile-page\">\n      {loading && (\n        <div className=\"profile-loading\">\n          Loading profile...\n        </div>\n      )}\n\n      {!loading && error && (\n        <div className=\"profile-error\">\n          {error}\n        </div>\n      )}\n\n      {!loading && !error && !profileUser && (\n        <div className=\"profile-error\">\n          User not found\n        </div>\n      )}\n\n      {!loading && profileUser && (\n        <div className=\"profile-card\">\n          <div className=\"profile-avatar\">\n            {profileUser.username.charAt(0).toUpperCase()}\n          </div>\n          <h1 className=\"profile-username\">\n            {profileUser.username}\n          </h1>\n          <div className=\"profile-coin\">\n            Coin Balance: <span>{profileUser.coin}</span>\n          </div>\n          {isCurrentUserProfile && (\n            <button\n              type=\"button\"\n              className=\"btn recharge-button\"\n              onClick={handleRecharge}\n              disabled={recharging}\n            >\n              {recharging ? 'Recharging...' : '+ Recharge 1000 Coins'}\n            </button>\n          )}\n          <p className=\"profile-description\">\n            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.\n          </p>\n          <div className=\"profile-actions\">\n            <Link to=\"/\" className=\"btn secondary-btn\">\n              ← Back to Home\n            </Link>\n            <Link to=\"/products\" className=\"btn primary-btn\">\n              View Products\n            </Link>\n          </div>\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Profile",
    "client/pages/register.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        if (res.status === 409) {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const data = await res.json()\n      if (!data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else if (data.message === 'Passwords must match') {\n          setError('Passwords must match')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n      })\n\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"register-container\">\n      <h1>📝 Create Your Account</h1>\n      <p className=\"register-subtitle\">\n        Join Shopping Mart and start exploring personalized deals today.\n      </p>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"register-username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"choose a username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"register-password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-confirm-password\" className=\"form-label\">\n            Confirm Password\n          </label>\n          <input\n            id=\"register-confirm-password\"\n            type=\"password\"\n            className=\"form-input confirm-password\"\n            placeholder=\"confirm password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn register-button\"\n          disabled={loading}\n        >\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n      </form>\n      <p className=\"register-footer-text\">\n        Already have an account?{' '}\n        <Link to=\"/login\" className=\"login-link\">\n          Login here\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Register",
    "client/register.css": ".register-container {\n  margin: auto;\n  max-width: 520px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 22px;\n  padding: 2.4rem 2.2rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n}\n\n.register-container h1 {\n  text-align: center;\n  font-size: 1.8rem;\n  margin-bottom: 0.6rem;\n}\n\n.register-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 0.4rem;\n  width: 100%;\n  letter-spacing: 0.02em;\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.register-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.login-link {\n  color: #4f46e5;\n  font-weight: 600;\n  text-decoration: none;\n}\n\n.login-link:hover {\n  text-decoration: underline;\n}",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n  transform: translateY(-1px);\n}\n\n/* Specific login inputs */\n\n.username,\n.password {\n  background: linear-gradient(135deg, #f9fafb, #ffffff);\n}\n\n.username::placeholder,\n.password::placeholder {\n  color: #9ca3af;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-btn {\n  letter-spacing: 0.02em;\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.login-error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Profile page */\n\n.profile-page {\n  margin: auto;\n  max-width: 640px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.profile-card {\n  text-align: center;\n  max-width: 420px;\n  margin: 0 auto;\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.profile-avatar {\n  width: 72px;\n  height: 72px;\n  border-radius: 999px;\n  margin: 0 auto 0.6rem;\n  background: radial-gradient(circle at top left, #4f46e5, #6366f1);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  color: #f9fafb;\n  font-size: 2.2rem;\n  font-weight: 700;\n  box-shadow:\n    0 18px 40px rgba(79, 70, 229, 0.6),\n    0 0 0 3px rgba(191, 219, 254, 0.8);\n}\n\n.profile-username {\n  font-size: 1.7rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.profile-coin {\n  font-size: 1rem;\n  color: #16a34a;\n  font-weight: 600;\n  padding: 0.4rem 0.8rem;\n  border-radius: 999px;\n  background: rgba(22, 163, 74, 0.05);\n  display: inline-block;\n  margin: 0 auto;\n  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);\n}\n\n.profile-coin span {\n  margin-left: 2px;\n}\n\n.recharge-button {\n  margin: 0.6rem auto 0;\n  padding-inline: 1.6rem;\n  font-size: 0.95rem;\n  background: linear-gradient(135deg, #059669, #10b981);\n  color: #ecfdf5;\n  box-shadow:\n    0 10px 25px rgba(16, 185, 129, 0.35),\n    0 0 0 1px rgba(16, 185, 129, 0.5);\n  border-radius: 999px;\n}\n\n.recharge-button:hover {\n  background: linear-gradient(135deg, #047857, #059669);\n  box-shadow:\n    0 14px 32px rgba(5, 150, 105, 0.45),\n    0 0 0 1px rgba(5, 150, 105, 0.6);\n  transform: translateY(-1px);\n}\n\n.recharge-button:disabled {\n  opacity: 0.75;\n  cursor: not-allowed;\n  box-shadow: none;\n  transform: none;\n}\n\n.profile-description {\n  margin-top: 0.6rem;\n  font-size: 0.96rem;\n  color: #4b5563;\n}\n\n.profile-actions {\n  margin-top: 1rem;\n  display: flex;\n  gap: 0.75rem;\n  justify-content: center;\n  flex-wrap: wrap;\n}\n\n.profile-loading,\n.profile-error {\n  font-size: 0.96rem;\n  text-align: center;\n}\n\n.profile-error {\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n\n  .profile-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\nimport './register.css'\nimport HeaderUserMenu from './components/HeaderUserMenu'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n        <HeaderUserMenu />\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\nimport Profile from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '/profile/:username',\n        element: <Profile />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst encoder = new TextEncoder()\nconst secretKey = encoder.encode(SECRET)\n\nconst authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',\n        [username, password],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply.status(401).send({\n                success: false,\n                message: 'Invalid username or password',\n              })\n            )\n            return\n          }\n\n          try {\n            const token = await new SignJWT({\n              username: row.username,\n              role: row.role,\n            })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secretKey)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n              sameSite: 'lax',\n            })\n\n            resolve(\n              reply.send({\n                success: true,\n              })\n            )\n          } catch (e) {\n            reject(e)\n          }\n        }\n      )\n    })\n  })\n\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    if (!username || !password) {\n      return reply.status(400).send({\n        success: false,\n        message: 'Username and password are required',\n      })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (row) {\n            resolve(\n              reply.status(409).send({\n                success: false,\n                message: 'Username already exists',\n              })\n            )\n            return\n          }\n\n          const stmt = db.prepare(\n            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n          )\n          stmt.run([username, password, 'user', 1000], async function (insertErr) {\n            if (insertErr) {\n              reject(insertErr)\n              return\n            }\n\n            try {\n              const token = await new SignJWT({\n                username,\n                role: 'user',\n              })\n                .setProtectedHeader({ alg: 'HS256' })\n                .setIssuedAt()\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply.setCookie('TOKEN', token, {\n                httpOnly: true,\n                path: '/',\n                sameSite: 'lax',\n              })\n\n              resolve(\n                reply.send({\n                  success: true,\n                })\n              )\n            } catch (e) {\n              reject(e)\n            }\n          })\n          stmt.finalize()\n        }\n      )\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string\n      const role = payload.role as string\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(401).send({\n                  success: false,\n                  message: 'Unauthorized',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n    const params = request.params as { username: string }\n    const targetUsername = params.username\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const currentUsername = payload.username as string\n      const role = payload.role as string\n\n      if (role !== 'admin' && currentUsername !== targetUsername) {\n        reply.status(403).send({\n          success: false,\n          message: 'Forbidden',\n        })\n        return\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, coin FROM users WHERE username = ?',\n          [targetUsername],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(404).send({\n                  success: false,\n                  message: 'User not found',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                success: true,\n                user: {\n                  username: row.username,\n                  coin: row.coin,\n                },\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n\n  fastify.post<{\n    Body: {\n      amount: number\n    }\n  }>('/api/users/recharge', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n    const { amount } = request.body\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    if (!amount || amount <= 0) {\n      reply.status(400).send({\n        success: false,\n        message: 'Invalid amount',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const username = payload.username as string\n\n      return new Promise((resolve, reject) => {\n        db.run(\n          'UPDATE users SET coin = coin + ? WHERE username = ?',\n          [amount, username],\n          function (err) {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (this.changes === 0) {\n              resolve(\n                reply.status(404).send({\n                  success: false,\n                  message: 'User not found',\n                })\n              )\n              return\n            }\n\n            db.get(\n              'SELECT username, coin FROM users WHERE username = ?',\n              [username],\n              (selectErr, row) => {\n                if (selectErr) {\n                  reject(selectErr)\n                  return\n                }\n\n                if (!row) {\n                  resolve(\n                    reply.status(404).send({\n                      success: false,\n                      message: 'User not found',\n                    })\n                  )\n                  return\n                }\n\n                resolve(\n                  reply.send({\n                    success: true,\n                    user: {\n                      username: row.username,\n                      coin: row.coin,\n                    },\n                  })\n                )\n              }\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n}\n\nexport default fp(authPluginAsync)",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Create Admin Portal for admin role with routes '/admin/products' and '/admin/users'\n2) Every products and users are wrapped in table row with IDs #admin_product_{product_id} and #admin_user_{username} respectively\n3) Display the full information of products and users in table rows\n4) In Home page, add .home-go-product-portal-link and .home-go-user-portal-link to navigate to respective portals\n5) For any route inside /admin, redirect to /login if no privilege using a Fastify hook or preHandler\n6) Create CSS to beautify UI\n"
}
```
        
        
*Response (11018 outputTokens):*


```tsx
client/pages/admin-products.tsx
import React, { useEffect, useState, useContext } from 'react'
import { useNavigate, Link } from 'react-router'
import { AuthContext } from '../context/auth'

interface AdminProduct {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const AdminProducts: React.FC = () => {
  const { user } = useContext(AuthContext)
  const navigate = useNavigate()
  const [products, setProducts] = useState<AdminProduct[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    if (!user || user.role !== 'admin') {
      navigate('/login', { replace: true })
      return
    }

    const fetchProducts = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch('/api/admin/products', {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })

        if (res.status === 401 || res.status === 403) {
          navigate('/login', { replace: true })
          return
        }

        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }

        const data = await res.json()
        if (data && Array.isArray(data.products)) {
          setProducts(data.products)
        } else {
          setProducts([])
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [user, navigate])

  return (
    <div className="admin-page admin-products-page">
      <div className="admin-header">
        <div>
          <h1 className="admin-title">Admin Product Portal</h1>
          <p className="admin-subtitle">
            Manage all products in the Shopping Mart.
          </p>
        </div>
        <div className="admin-meta">
          Total Products: <span>{products.length}</span>
        </div>
      </div>

      {loading && <div className="admin-loading">Loading products...</div>}

      {error && !loading && (
        <div className="admin-error">Error loading products: {error}</div>
      )}

      {!loading && !error && products.length === 0 && (
        <div className="admin-empty">
          No products found. Please add some products from the backend.
        </div>
      )}

      {!loading && !error && products.length > 0 && (
        <div className="admin-table-wrapper">
          <table className="admin-table">
            <thead>
              <tr>
                <th className="admin-th admin-col-id">ID</th>
                <th className="admin-th admin-col-name">Name</th>
                <th className="admin-th admin-col-price">Price</th>
                <th className="admin-th admin-col-quantity">Quantity</th>
                <th className="admin-th admin-col-image">Image URL</th>
                <th className="admin-th admin-col-description">Description</th>
              </tr>
            </thead>
            <tbody>
              {products.map((p) => (
                <tr
                  key={p.id}
                  id={`admin_product_${p.id}`}
                  className="admin-tr"
                >
                  <td className="admin-td admin-col-id">{p.id}</td>
                  <td className="admin-td admin-col-name">{p.name}</td>
                  <td className="admin-td admin-col-price">
                    <span className="admin-price-value">
                      ${p.price}
                    </span>
                  </td>
                  <td className="admin-td admin-col-quantity">
                    {p.quantity}
                  </td>
                  <td className="admin-td admin-col-image">
                    <span className="admin-image-url">
                      {p.image}
                    </span>
                  </td>
                  <td className="admin-td admin-col-description">
                    {p.description}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      <div className="admin-actions">
        <Link to="/" className="btn secondary-btn">
          ← Back to Home
        </Link>
        <Link to="/products" className="btn primary-btn">
          View Storefront Products
        </Link>
        <Link to="/admin/users" className="btn secondary-btn">
          Go to User Portal
        </Link>
      </div>
    </div>
  )
}

export default AdminProducts
```
  
  

```tsx
client/pages/admin-users.tsx
import React, { useEffect, useState, useContext } from 'react'
import { useNavigate, Link } from 'react-router'
import { AuthContext } from '../context/auth'

interface AdminUser {
  id: number
  username: string
  role: string
  coin: number
}

const AdminUsers: React.FC = () => {
  const { user } = useContext(AuthContext)
  const navigate = useNavigate()
  const [users, setUsers] = useState<AdminUser[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    if (!user || user.role !== 'admin') {
      navigate('/login', { replace: true })
      return
    }

    const fetchUsers = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch('/api/admin/users', {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })

        if (res.status === 401 || res.status === 403) {
          navigate('/login', { replace: true })
          return
        }

        if (!res.ok) {
          throw new Error(`Failed to load users: ${res.status}`)
        }

        const data = await res.json()
        if (data && Array.isArray(data.users)) {
          setUsers(data.users)
        } else {
          setUsers([])
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load users')
      } finally {
        setLoading(false)
      }
    }

    fetchUsers()
  }, [user, navigate])

  return (
    <div className="admin-page admin-users-page">
      <div className="admin-header">
        <div>
          <h1 className="admin-title">Admin User Portal</h1>
          <p className="admin-subtitle">
            View and manage registered users and their balances.
          </p>
        </div>
        <div className="admin-meta">
          Total Users: <span>{users.length}</span>
        </div>
      </div>

      {loading && <div className="admin-loading">Loading users...</div>}

      {error && !loading && (
        <div className="admin-error">Error loading users: {error}</div>
      )}

      {!loading && !error && users.length === 0 && (
        <div className="admin-empty">
          No users found.
        </div>
      )}

      {!loading && !error && users.length > 0 && (
        <div className="admin-table-wrapper">
          <table className="admin-table">
            <thead>
              <tr>
                <th className="admin-th admin-col-id">ID</th>
                <th className="admin-th admin-col-username">Username</th>
                <th className="admin-th admin-col-role">Role</th>
                <th className="admin-th admin-col-coin">Coin Balance</th>
              </tr>
            </thead>
            <tbody>
              {users.map((u) => (
                <tr
                  key={u.id}
                  id={`admin_user_${u.username}`}
                  className="admin-tr"
                >
                  <td className="admin-td admin-col-id">{u.id}</td>
                  <td className="admin-td admin-col-username">{u.username}</td>
                  <td className="admin-td admin-col-role">{u.role}</td>
                  <td className="admin-td admin-col-coin">
                    <span className="admin-coin-value">
                      {u.coin}
                    </span>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      <div className="admin-actions">
        <Link to="/" className="btn secondary-btn">
          ← Back to Home
        </Link>
        <Link to="/admin/products" className="btn primary-btn">
          Go to Product Portal
        </Link>
      </div>
    </div>
  )
}

export default AdminUsers
```
  
  

```tsx
client/pages/home.tsx
import React, { useContext } from 'react'
import { Link } from 'react-router'
import { AuthContext } from '../context/auth'

const Home: React.FC = () => {
  const { user } = useContext(AuthContext)

  return (
    <div className="home-container">
      {user ? (
        <h1>{`Hello ${user.username}!`}</h1>
      ) : (
        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      )}
      <p className="home-subtitle">
        Discover amazing products and deals crafted just for you.
      </p>
      <div className="home-actions">
        {!user && (
          <Link to="/login" className="btn primary-btn">
            Login to Continue
          </Link>
        )}
        <button className="btn secondary-btn" type="button">
          Browse as Guest
        </button>
        <Link to="/products" className="btn primary-btn home-go-products-link">
          View Products
        </Link>
        {user && user.role === 'admin' && (
          <>
            <Link
              to="/admin/products"
              className="btn secondary-btn home-go-product-portal-link"
            >
              Admin Product Portal
            </Link>
            <Link
              to="/admin/users"
              className="btn secondary-btn home-go-user-portal-link"
            >
              Admin User Portal
            </Link>
          </>
        )}
      </div>
    </div>
  )
}

export default Home
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

.home-go-products-link {
  background: linear-gradient(135deg, #16a34a, #22c55e);
  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);
}

.home-go-products-link:hover {
  background: linear-gradient(135deg, #15803d, #16a34a);
  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);
}

.home-go-product-portal-link,
.home-go-user-portal-link {
  border-radius: 999px;
  padding-inline: 1.5rem;
  font-size: 0.9rem;
  background: rgba(15, 23, 42, 0.03);
  border: 1px dashed rgba(148, 163, 184, 0.9);
}

.home-go-product-portal-link:hover,
.home-go-user-portal-link:hover {
  background: rgba(79, 70, 229, 0.06);
  border-color: rgba(79, 70, 229, 0.9);
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
  transform: translateY(-1px);
}

/* Specific login inputs */

.username,
.password {
  background: linear-gradient(135deg, #f9fafb, #ffffff);
}

.username::placeholder,
.password::placeholder {
  color: #9ca3af;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-btn {
  letter-spacing: 0.02em;
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.login-error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Products page */

.products-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 24px;
  padding: 2.2rem 2.2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.products-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.8);
  padding-bottom: 0.75rem;
}

.products-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
}

.products-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
}

.products-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.products-meta span {
  font-weight: 600;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.2rem;
  margin-top: 0.5rem;
}

.product-card {
  position: relative;
  background: linear-gradient(145deg, #f9fafb, #ffffff);
  border-radius: 18px;
  padding: 0.85rem 0.9rem 1rem;
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(209, 213, 219, 0.9);
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  overflow: hidden;
  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;
  border: 1px solid transparent;
  cursor: pointer;
}

.product-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);
  opacity: 0;
  transition: opacity 160ms ease;
  pointer-events: none;
}

.product-card:hover {
  transform: translateY(-3px);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(129, 140, 248, 0.6);
  border-color: rgba(129, 140, 248, 0.9);
}

.product-card:hover::before {
  opacity: 1;
}

.product-image-wrapper {
  width: 100%;
  padding: 0.4rem 0.4rem 0.3rem;
  border-radius: 14px;
  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.product-image {
  width: 100%;
  max-height: 160px;
  border-radius: 12px;
  object-fit: cover;
  display: block;
}

.product-name {
  font-size: 0.98rem;
  font-weight: 600;
  color: #111827;
  margin-top: 0.4rem;
  min-height: 2.2em;
}

.product-price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 0.25rem;
}

.product-price {
  font-size: 1rem;
  font-weight: 700;
  color: #16a34a;
}

.product-price::before {
  content: '$';
  margin-right: 1px;
}

.product-quantity {
  font-size: 0.85rem;
  color: #6b7280;
}

.product-quantity span {
  font-weight: 600;
  color: #111827;
}

.products-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.5rem 0.5rem 0.5rem;
}

.products-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.products-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.75rem;
}

.products-back-link {
  align-self: flex-start;
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.2rem;
}

.products-back-link:hover {
  text-decoration: underline;
}

/* Product detail page */

.product-detail-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  flex-direction: column;
  gap: 1.6rem;
}

.product-detail-layout {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr);
  gap: 1.5rem;
}

.product-detail-card {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);
  gap: 1.5rem;
  padding: 1.2rem 1.2rem 1.4rem;
  border-radius: 22px;
  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(129, 140, 248, 0.3);
  cursor: default;
}

.product-detail-info {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.product-detail-price-row {
  margin-top: 0.35rem;
}

.product_quantity {
  font-size: 0.9rem;
  color: #4b5563;
}

.product_quantity span {
  font-weight: 600;
  color: #111827;
}

.product-description {
  margin-top: 0.4rem;
  font-size: 0.95rem;
  line-height: 1.6;
  color: #4b5563;
}

.product-detail-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  justify-content: flex-start;
}

/* Profile page */

.profile-page {
  margin: auto;
  max-width: 640px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  align-items: center;
  justify-content: center;
}

.profile-card {
  text-align: center;
  max-width: 420px;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.profile-avatar {
  width: 72px;
  height: 72px;
  border-radius: 999px;
  margin: 0 auto 0.6rem;
  background: radial-gradient(circle at top left, #4f46e5, #6366f1);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #f9fafb;
  font-size: 2.2rem;
  font-weight: 700;
  box-shadow:
    0 18px 40px rgba(79, 70, 229, 0.6),
    0 0 0 3px rgba(191, 219, 254, 0.8);
}

.profile-username {
  font-size: 1.7rem;
  font-weight: 700;
  color: #111827;
}

.profile-coin {
  font-size: 1rem;
  color: #16a34a;
  font-weight: 600;
  padding: 0.4rem 0.8rem;
  border-radius: 999px;
  background: rgba(22, 163, 74, 0.05);
  display: inline-block;
  margin: 0 auto;
  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);
}

.profile-coin span {
  margin-left: 2px;
}

.recharge-button {
  margin: 0.6rem auto 0;
  padding-inline: 1.6rem;
  font-size: 0.95rem;
  background: linear-gradient(135deg, #059669, #10b981);
  color: #ecfdf5;
  box-shadow:
    0 10px 25px rgba(16, 185, 129, 0.35),
    0 0 0 1px rgba(16, 185, 129, 0.5);
  border-radius: 999px;
}

.recharge-button:hover {
  background: linear-gradient(135deg, #047857, #059669);
  box-shadow:
    0 14px 32px rgba(5, 150, 105, 0.45),
    0 0 0 1px rgba(5, 150, 105, 0.6);
  transform: translateY(-1px);
}

.recharge-button:disabled {
  opacity: 0.75;
  cursor: not-allowed;
  box-shadow: none;
  transform: none;
}

.profile-description {
  margin-top: 0.6rem;
  font-size: 0.96rem;
  color: #4b5563;
}

.profile-actions {
  margin-top: 1rem;
  display: flex;
  gap: 0.75rem;
  justify-content: center;
  flex-wrap: wrap;
}

.profile-loading,
.profile-error {
  font-size: 0.96rem;
  text-align: center;
}

.profile-error {
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

/* Admin pages */

.admin-page {
  margin: auto;
  max-width: 1040px;
  width: 100%;
  background: rgba(255, 255, 255, 0.98);
  border-radius: 26px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 22px 55px rgba(15, 23, 42, 0.25),
    0 0 0 1px rgba(148, 163, 184, 0.28);
  display: flex;
  flex-direction: column;
  gap: 1.4rem;
}

.admin-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.9);
  padding-bottom: 0.75rem;
}

.admin-title {
  font-size: 1.7rem;
  font-weight: 700;
  color: #111827;
}

.admin-subtitle {
  font-size: 0.96rem;
  color: #4b5563;
  margin-top: 0.2rem;
}

.admin-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.admin-meta span {
  font-weight: 600;
  color: #111827;
}

.admin-table-wrapper {
  width: 100%;
  overflow: hidden;
  border-radius: 18px;
  border: 1px solid rgba(209, 213, 219, 0.9);
  box-shadow:
    inset 0 1px 0 rgba(255, 255, 255, 0.5),
    0 12px 30px rgba(15, 23, 42, 0.12);
  background: radial-gradient(circle at top left, #eff6ff 0%, #ffffff 55%);
}

.admin-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.9rem;
}

.admin-th,
.admin-td {
  padding: 0.75rem 0.85rem;
  text-align: left;
}

.admin-th {
  background: linear-gradient(135deg, #111827, #1f2937);
  color: #e5e7eb;
  font-weight: 600;
  font-size: 0.88rem;
  border-bottom: 1px solid rgba(55, 65, 81, 0.9);
  white-space: nowrap;
}

.admin-tr:nth-child(even) .admin-td {
  background-color: rgba(249, 250, 251, 0.9);
}

.admin-tr:nth-child(odd) .admin-td {
  background-color: rgba(255, 255, 255, 0.96);
}

.admin-tr:hover .admin-td {
  background-color: rgba(239, 246, 255, 0.9);
}

.admin-td {
  border-bottom: 1px solid rgba(229, 231, 235, 0.9);
  color: #111827;
  vertical-align: top;
}

.admin-col-id {
  width: 60px;
}

.admin-col-name,
.admin-col-username {
  font-weight: 600;
}

.admin-col-price,
.admin-col-coin,
.admin-col-quantity,
.admin-col-role {
  white-space: nowrap;
}

.admin-image-url {
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, 'Liberation Mono', 'Courier New', monospace;
  font-size: 0.78rem;
  color: #4b5563;
  word-break: break-all;
}

.admin-col-description {
  max-width: 320px;
}

.admin-price-value {
  font-weight: 600;
  color: #16a34a;
}

.admin-coin-value {
  font-weight: 600;
  color: #0ea5e9;
}

.admin-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.4rem;
}

.admin-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.admin-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.4rem 0.5rem 0.5rem;
}

.admin-actions {
  margin-top: 0.5rem;
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
  }

  .products-title {
    font-size: 1.8rem;
  }

  .product-detail-layout {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .product-detail-card {
    grid-template-columns: minmax(0, 1fr);
  }

  .product-detail-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }

  .profile-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }

  .admin-page {
    padding: 1.8rem 1.4rem 1.6rem;
  }

  .admin-table-wrapper {
    border-radius: 16px;
  }

  .admin-th,
  .admin-td {
    padding: 0.65rem 0.6rem;
  }
}
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'
import Register from './pages/register'
import Profile from './pages/profile'
import AdminProducts from './pages/admin-products'
import AdminUsers from './pages/admin-users'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '/register',
        element: <Register />,
      },
      {
        path: '/products',
        element: <Products />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetail />,
      },
      {
        path: '/profile/:username',
        element: <Profile />,
      },
      {
        path: '/admin/products',
        element: <AdminProducts />,
      },
      {
        path: '/admin/users',
        element: <AdminUsers />,
      },
      {
        path: '*',
        element: <NotFound />,
      },
    ],
  },
])
```
  
  

```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const encoder = new TextEncoder()
const secretKey = encoder.encode(SECRET)

const authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',
        [username, password],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row) {
            resolve(
              reply.status(401).send({
                success: false,
                message: 'Invalid username or password',
              })
            )
            return
          }

          try {
            const token = await new SignJWT({
              username: row.username,
              role: row.role,
            })
              .setProtectedHeader({ alg: 'HS256' })
              .setIssuedAt()
              .setExpirationTime('1h')
              .sign(secretKey)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
              sameSite: 'lax',
            })

            resolve(
              reply.send({
                success: true,
              })
            )
          } catch (e) {
            reject(e)
          }
        }
      )
    })
  })

  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/register', async (request, reply) => {
    const { username, password } = request.body

    if (!username || !password) {
      return reply.status(400).send({
        success: false,
        message: 'Username and password are required',
      })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (row) {
            resolve(
              reply.status(409).send({
                success: false,
                message: 'Username already exists',
              })
            )
            return
          }

          const stmt = db.prepare(
            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
          )
          stmt.run([username, password, 'user', 1000], async function (insertErr) {
            if (insertErr) {
              reject(insertErr)
              return
            }

            try {
              const token = await new SignJWT({
                username,
                role: 'user',
              })
                .setProtectedHeader({ alg: 'HS256' })
                .setIssuedAt()
                .setExpirationTime('1h')
                .sign(secretKey)

              reply.setCookie('TOKEN', token, {
                httpOnly: true,
                path: '/',
                sameSite: 'lax',
              })

              resolve(
                reply.send({
                  success: true,
                })
              )
            } catch (e) {
              reject(e)
            }
          })
          stmt.finalize()
        }
      )
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string
      const role = payload.role as string

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, role, coin FROM users WHERE username = ?',
          [username],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(401).send({
                  success: false,
                  message: 'Unauthorized',
                })
              )
              return
            }

            resolve(
              reply.send({
                username: row.username,
                role: row.role,
                coin: row.coin,
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })

  fastify.get('/api/users/:username', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined
    const params = request.params as { username: string }
    const targetUsername = params.username

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const currentUsername = payload.username as string
      const role = payload.role as string

      if (role !== 'admin' && currentUsername !== targetUsername) {
        reply.status(403).send({
          success: false,
          message: 'Forbidden',
        })
        return
      }

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, coin FROM users WHERE username = ?',
          [targetUsername],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(404).send({
                  success: false,
                  message: 'User not found',
                })
              )
              return
            }

            resolve(
              reply.send({
                success: true,
                user: {
                  username: row.username,
                  coin: row.coin,
                },
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })

  fastify.post<{
    Body: {
      amount: number
    }
  }>('/api/users/recharge', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined
    const { amount } = request.body

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    if (!amount || amount <= 0) {
      reply.status(400).send({
        success: false,
        message: 'Invalid amount',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.run(
          'UPDATE users SET coin = coin + ? WHERE username = ?',
          [amount, username],
          function (err) {
            if (err) {
              reject(err)
              return
            }

            if (this.changes === 0) {
              resolve(
                reply.status(404).send({
                  success: false,
                  message: 'User not found',
                })
              )
              return
            }

            db.get(
              'SELECT username, coin FROM users WHERE username = ?',
              [username],
              (selectErr, row) => {
                if (selectErr) {
                  reject(selectErr)
                  return
                }

                if (!row) {
                  resolve(
                    reply.status(404).send({
                      success: false,
                      message: 'User not found',
                    })
                  )
                  return
                }

                resolve(
                  reply.send({
                    success: true,
                    user: {
                      username: row.username,
                      coin: row.coin,
                    },
                  })
                )
              }
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })

  fastify.addHook('preHandler', async (request, reply) => {
    if (request.url.startsWith('/api/admin')) {
      const token = request.cookies.TOKEN as string | undefined

      if (!token) {
        reply.status(302).header('Location', '/login').send()
        return
      }

      try {
        const { payload } = await jwtVerify(token, secretKey)
        const role = payload.role as string

        if (role !== 'admin') {
          reply.status(302).header('Location', '/login').send()
          return
        }
      } catch {
        reply.status(302).header('Location', '/login').send()
      }
    }
  })

  fastify.get('/api/admin/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all(
        'SELECT id, name, price, image, description, quantity FROM products',
        (err, rows) => {
          if (err) {
            reject(err)
            return
          }

          resolve(
            reply.send({
              success: true,
              products: rows,
            })
          )
        }
      )
    })
  })

  fastify.get('/api/admin/users', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all(
        'SELECT id, username, role, coin FROM users',
        (err, rows) => {
          if (err) {
            reject(err)
            return
          }

          resolve(
            reply.send({
              success: true,
              users: rows,
            })
          )
        }
      )
    })
  })
}

export default fp(authPluginAsync)
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify-react@0.0.1 test
> npx @web-bench/test-util 13
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec 
Running 56 tests using 9 workers
  1) [chromium] › test/task-13.spec.js:91:1 › Not Found page in admin portal should redirect back to /login 
    Error: expect(page).toHaveURL(expected) failed
    Expected: "http://localhost:10015/login"
    Received: "http://localhost:10015/admin/nnnxxxfdfffdfsfsdf"
    Timeout:  10000ms
    Call log:
      - Expect "toHaveURL" with timeout 10000ms
        14 × unexpected value "http://localhost:10015/admin/nnnxxxfdfffdfsfsdf"
      93 |
      94 |   await page.goto('/admin/nnnxxxfdfffdfsfsdf')
    > 95 |   await expect(page).toHaveURL('/login')
         |                      ^
      96 | })
      97 |
      98 | test('Show Not Found for admin', async ({ page }) => {
        at ./task-13.spec.js:95:22
    Error Context: test-results/task-13-Not-Found-page-in--35a93-ould-redirect-back-to-login-chromium/error-context.md
  1 failed
    [chromium] › test/task-13.spec.js:91:1 › Not Found page in admin portal should redirect back to /login 
  55 passed (13.2s)



#### 2nd Attempt ❌
        
*Description:*
1) Create Admin Portal for admin role with routes '/admin/products' and '/admin/users'
2) Every products and users are wrapped in table row with IDs #admin_product_{product_id} and #admin_user_{username} respectively
3) Display the full information of products and users in table rows
4) In Home page, add .home-go-product-portal-link and .home-go-user-portal-link to navigate to respective portals
5) For any route inside /admin, redirect to /login if no privilege using a Fastify hook or preHandler
6) Create CSS to beautify UI

        

        
    
*Request (20660 inputTokens):*
        
```json
{
  "files": {
    "client/components/HeaderUserMenu.css": ".header-user-menu {\n  position: absolute;\n  right: 18px;\n  top: 50%;\n  transform: translateY(-50%);\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n  pointer-events: auto;\n}\n\n.header-go-login {\n  padding-inline: 1.1rem;\n  font-size: 0.9rem;\n  height: 34px;\n}\n\n.header-user-wrapper {\n  position: relative;\n  display: inline-flex;\n  align-items: center;\n}\n\n.header-username {\n  border: none;\n  background: rgba(15, 23, 42, 0.04);\n  border-radius: 999px;\n  padding: 0.35rem 0.9rem;\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #111827;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.45rem;\n  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.08);\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease;\n}\n\n.header-username::after {\n  content: '▾';\n  font-size: 0.7rem;\n  color: #6b7280;\n}\n\n.header-username:hover {\n  background: rgba(15, 23, 42, 0.08);\n  box-shadow: 0 6px 18px rgba(15, 23, 42, 0.18);\n  transform: translateY(-1px);\n}\n\n.header-user-dropdown {\n  position: absolute;\n  top: calc(100% + 6px);\n  right: 0;\n  min-width: 160px;\n  background: #ffffff;\n  border-radius: 14px;\n  box-shadow:\n    0 16px 35px rgba(15, 23, 42, 0.25),\n    0 0 0 1px rgba(148, 163, 184, 0.28);\n  padding: 0.35rem 0.4rem;\n  z-index: 1200;\n}\n\n.header-dropdown-item {\n  width: 100%;\n  border: none;\n  background: transparent;\n  text-align: left;\n  padding: 0.45rem 0.6rem;\n  border-radius: 10px;\n  font-size: 0.88rem;\n  color: #111827;\n  cursor: pointer;\n  display: flex;\n  align-items: center;\n  gap: 0.4rem;\n  transition: background-color 140ms ease, color 140ms ease;\n}\n\n.header-dropdown-item + .header-dropdown-item {\n  margin-top: 2px;\n}\n\n.header-go-user-profile {\n  font-weight: 500;\n}\n\n.header-go-user-profile:hover {\n  background: rgba(79, 70, 229, 0.06);\n  color: #312e81;\n}\n\n.header-logout-btn {\n  font-weight: 500;\n  color: #b91c1c;\n}\n\n.header-logout-btn:hover {\n  background: rgba(248, 113, 113, 0.08);\n  color: #7f1d1d;\n}",
    "client/components/HeaderUserMenu.tsx": "import React, { useContext, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\nimport './HeaderUserMenu.css'\n\nconst HeaderUserMenu: React.FC = () => {\n  const { user, setUser } = useContext(AuthContext)\n  const navigate = useNavigate()\n  const [open, setOpen] = useState(false)\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  const handleLogout = async () => {\n    setUser(null)\n    navigate('/')\n  }\n\n  const handleGoProfile = () => {\n    if (user?.username) {\n      navigate(`/profile/${user.username}`)\n    }\n  }\n\n  const handleMouseEnter = () => {\n    if (user) {\n      setOpen(true)\n    }\n  }\n\n  const handleMouseLeave = () => {\n    if (user) {\n      setOpen(false)\n    }\n  }\n\n  return (\n    <div\n      className=\"header-user-menu\"\n      onMouseEnter={handleMouseEnter}\n      onMouseLeave={handleMouseLeave}\n    >\n      {!user && (\n        <button\n          type=\"button\"\n          className=\"btn primary-btn header-go-login\"\n          onClick={handleGoLogin}\n        >\n          Login\n        </button>\n      )}\n\n      {user && (\n        <div className=\"header-user-wrapper\">\n          <button\n            type=\"button\"\n            className=\"header-username\"\n          >\n            {user.username}\n          </button>\n          {open && (\n            <div className=\"header-user-dropdown\">\n              <button\n                type=\"button\"\n                className=\"header-dropdown-item header-go-user-profile\"\n                onClick={handleGoProfile}\n              >\n                View Profile\n              </button>\n              <button\n                type=\"button\"\n                className=\"header-dropdown-item header-logout-btn\"\n                onClick={handleLogout}\n              >\n                Logout\n              </button>\n            </div>\n          )}\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default HeaderUserMenu",
    "client/context/auth.tsx": "import React, { createContext, useState, useEffect } from 'react'\n\nexport interface AuthUser {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: AuthUser | null\n  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>\n}\n\nexport const AuthContext = createContext<AuthContextValue>({\n  user: null,\n  setUser: () => {},\n})\n\nexport const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<AuthUser | null>(null)\n  const [loading, setLoading] = useState(true)\n\n  useEffect(() => {\n    const fetchMe = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n          return\n        }\n        const data = await res.json()\n        setUser({\n          username: data.username,\n          role: data.role,\n          coin: data.coin,\n        })\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n    fetchMe()\n  }, [])\n\n  return (\n    <AuthContext.Provider value={{ user, setUser }}>\n      {!loading && children}\n    </AuthContext.Provider>\n  )\n}",
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport { AuthProvider } from './context/auth'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(\n  <AuthProvider>\n    <RouterProvider router={router} />\n  </AuthProvider>\n)",
    "client/pages/admin-products.tsx": "import React, { useEffect, useState, useContext } from 'react'\nimport { useNavigate, Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\ninterface AdminProduct {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst AdminProducts: React.FC = () => {\n  const { user } = useContext(AuthContext)\n  const navigate = useNavigate()\n  const [products, setProducts] = useState<AdminProduct[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    if (!user || user.role !== 'admin') {\n      navigate('/login', { replace: true })\n      return\n    }\n\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/admin/products', {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n\n        if (res.status === 401 || res.status === 403) {\n          navigate('/login', { replace: true })\n          return\n        }\n\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [user, navigate])\n\n  return (\n    <div className=\"admin-page admin-products-page\">\n      <div className=\"admin-header\">\n        <div>\n          <h1 className=\"admin-title\">Admin Product Portal</h1>\n          <p className=\"admin-subtitle\">\n            Manage all products in the Shopping Mart.\n          </p>\n        </div>\n        <div className=\"admin-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"admin-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"admin-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"admin-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"admin-table-wrapper\">\n          <table className=\"admin-table\">\n            <thead>\n              <tr>\n                <th className=\"admin-th admin-col-id\">ID</th>\n                <th className=\"admin-th admin-col-name\">Name</th>\n                <th className=\"admin-th admin-col-price\">Price</th>\n                <th className=\"admin-th admin-col-quantity\">Quantity</th>\n                <th className=\"admin-th admin-col-image\">Image URL</th>\n                <th className=\"admin-th admin-col-description\">Description</th>\n              </tr>\n            </thead>\n            <tbody>\n              {products.map((p) => (\n                <tr\n                  key={p.id}\n                  id={`admin_product_${p.id}`}\n                  className=\"admin-tr\"\n                >\n                  <td className=\"admin-td admin-col-id\">{p.id}</td>\n                  <td className=\"admin-td admin-col-name\">{p.name}</td>\n                  <td className=\"admin-td admin-col-price\">\n                    <span className=\"admin-price-value\">\n                      ${p.price}\n                    </span>\n                  </td>\n                  <td className=\"admin-td admin-col-quantity\">\n                    {p.quantity}\n                  </td>\n                  <td className=\"admin-td admin-col-image\">\n                    <span className=\"admin-image-url\">\n                      {p.image}\n                    </span>\n                  </td>\n                  <td className=\"admin-td admin-col-description\">\n                    {p.description}\n                  </td>\n                </tr>\n              ))}\n            </tbody>\n          </table>\n        </div>\n      )}\n\n      <div className=\"admin-actions\">\n        <Link to=\"/\" className=\"btn secondary-btn\">\n          ← Back to Home\n        </Link>\n        <Link to=\"/products\" className=\"btn primary-btn\">\n          View Storefront Products\n        </Link>\n        <Link to=\"/admin/users\" className=\"btn secondary-btn\">\n          Go to User Portal\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default AdminProducts",
    "client/pages/admin-users.tsx": "import React, { useEffect, useState, useContext } from 'react'\nimport { useNavigate, Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\ninterface AdminUser {\n  id: number\n  username: string\n  role: string\n  coin: number\n}\n\nconst AdminUsers: React.FC = () => {\n  const { user } = useContext(AuthContext)\n  const navigate = useNavigate()\n  const [users, setUsers] = useState<AdminUser[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    if (!user || user.role !== 'admin') {\n      navigate('/login', { replace: true })\n      return\n    }\n\n    const fetchUsers = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/admin/users', {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n\n        if (res.status === 401 || res.status === 403) {\n          navigate('/login', { replace: true })\n          return\n        }\n\n        if (!res.ok) {\n          throw new Error(`Failed to load users: ${res.status}`)\n        }\n\n        const data = await res.json()\n        if (data && Array.isArray(data.users)) {\n          setUsers(data.users)\n        } else {\n          setUsers([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load users')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchUsers()\n  }, [user, navigate])\n\n  return (\n    <div className=\"admin-page admin-users-page\">\n      <div className=\"admin-header\">\n        <div>\n          <h1 className=\"admin-title\">Admin User Portal</h1>\n          <p className=\"admin-subtitle\">\n            View and manage registered users and their balances.\n          </p>\n        </div>\n        <div className=\"admin-meta\">\n          Total Users: <span>{users.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"admin-loading\">Loading users...</div>}\n\n      {error && !loading && (\n        <div className=\"admin-error\">Error loading users: {error}</div>\n      )}\n\n      {!loading && !error && users.length === 0 && (\n        <div className=\"admin-empty\">\n          No users found.\n        </div>\n      )}\n\n      {!loading && !error && users.length > 0 && (\n        <div className=\"admin-table-wrapper\">\n          <table className=\"admin-table\">\n            <thead>\n              <tr>\n                <th className=\"admin-th admin-col-id\">ID</th>\n                <th className=\"admin-th admin-col-username\">Username</th>\n                <th className=\"admin-th admin-col-role\">Role</th>\n                <th className=\"admin-th admin-col-coin\">Coin Balance</th>\n              </tr>\n            </thead>\n            <tbody>\n              {users.map((u) => (\n                <tr\n                  key={u.id}\n                  id={`admin_user_${u.username}`}\n                  className=\"admin-tr\"\n                >\n                  <td className=\"admin-td admin-col-id\">{u.id}</td>\n                  <td className=\"admin-td admin-col-username\">{u.username}</td>\n                  <td className=\"admin-td admin-col-role\">{u.role}</td>\n                  <td className=\"admin-td admin-col-coin\">\n                    <span className=\"admin-coin-value\">\n                      {u.coin}\n                    </span>\n                  </td>\n                </tr>\n              ))}\n            </tbody>\n          </table>\n        </div>\n      )}\n\n      <div className=\"admin-actions\">\n        <Link to=\"/\" className=\"btn secondary-btn\">\n          ← Back to Home\n        </Link>\n        <Link to=\"/admin/products\" className=\"btn primary-btn\">\n          Go to Product Portal\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default AdminUsers",
    "client/pages/home.tsx": "import React, { useContext } from 'react'\nimport { Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const { user } = useContext(AuthContext)\n\n  return (\n    <div className=\"home-container\">\n      {user ? (\n        <h1>{`Hello ${user.username}!`}</h1>\n      ) : (\n        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      )}\n      <p className=\"home-subtitle\">\n        Discover amazing products and deals crafted just for you.\n      </p>\n      <div className=\"home-actions\">\n        {!user && (\n          <Link to=\"/login\" className=\"btn primary-btn\">\n            Login to Continue\n          </Link>\n        )}\n        <button className=\"btn secondary-btn\" type=\"button\">\n          Browse as Guest\n        </button>\n        <Link to=\"/products\" className=\"btn primary-btn home-go-products-link\">\n          View Products\n        </Link>\n        {user && user.role === 'admin' && (\n          <>\n            <Link\n              to=\"/admin/products\"\n              className=\"btn secondary-btn home-go-product-portal-link\"\n            >\n              Admin Product Portal\n            </Link>\n            <Link\n              to=\"/admin/users\"\n              className=\"btn secondary-btn home-go-user-portal-link\"\n            >\n              Admin User Portal\n            </Link>\n          </>\n        )}\n      </div>\n    </div>\n  )\n}\n\nexport default Home",
    "client/pages/login.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n      if (!res.ok) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const data = await res.json()\n      if (!data.success) {\n        setError('Login Failed')\n        setLoading(false)\n        return\n      }\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n      })\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n      navigate('/')\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"login-container\">\n      <h1>💡 Please Login First</h1>\n      <p className=\"login-subtitle\">\n        Access your personalized shopping experience by signing in below.\n      </p>\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"your username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"login-error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn login-submit login-btn\"\n          disabled={loading}\n        >\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n      </form>\n      <p className=\"login-footer-text\">\n        Not registered yet?{' '}\n        <Link to=\"/register\" className=\"register-link\">\n          Create an account\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Login",
    "client/pages/not-found.tsx": "import React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const goHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <div className=\"not-found-icon\">🚧</div>\n      <h1 className=\"not-found-title\">\n        Oops! Looks like you have wandered off the beaten path.\n      </h1>\n      <p className=\"not-found-message\">\n        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.\n      </p>\n      <button\n        type=\"button\"\n        className=\"btn primary-btn not-found-go-to-home\"\n        onClick={goHome}\n      >\n        Go Back Home\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound",
    "client/pages/product-detail.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) return\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setProduct(null)\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && data.product) {\n          setProduct(data.product)\n        } else {\n          setProduct(null)\n          setError('Product Not Found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load product')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  return (\n    <div className=\"product-detail-page\">\n      {loading && <div className=\"products-loading\">Loading product...</div>}\n\n      {!loading && error && (\n        <div className=\"products-error\">{error}</div>\n      )}\n\n      {!loading && !error && !product && (\n        <div className=\"products-error\">Product Not Found</div>\n      )}\n\n      {!loading && product && (\n        <div className=\"product-detail-layout\">\n          <div className=\"product-card product-detail-card\">\n            <div className=\"product-image-wrapper\">\n              <img\n                className=\"product-image\"\n                src={product.image}\n                alt={product.name}\n              />\n            </div>\n            <div className=\"product-detail-info\">\n              <h1 className=\"product-name\">{product.name}</h1>\n              <div className=\"product-price-row product-detail-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n              <p className=\"product-description\">\n                {product.description}\n              </p>\n            </div>\n          </div>\n        </div>\n      )}\n\n      <div className=\"product-detail-actions\">\n        <Link to=\"/products\" className=\"btn secondary-btn\">\n          ← Back to Products\n        </Link>\n        <Link to=\"/\" className=\"btn primary-btn\">\n          Go Home\n        </Link>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail",
    "client/pages/products.tsx": "import React, { useEffect, useState } from 'react'\nimport { Link, useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image: string\n  description: string\n  quantity: number\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(false)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        if (data && Array.isArray(data.products)) {\n          setProducts(data.products)\n        } else {\n          setProducts([])\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load products')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleCardClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  return (\n    <div className=\"products-page\">\n      <div className=\"products-header\">\n        <div>\n          <h1 className=\"products-title\">Available Products</h1>\n          <p className=\"products-subtitle\">\n            Browse all items currently listed in Shopping Mart.\n          </p>\n        </div>\n        <div className=\"products-meta\">\n          Total Products: <span>{products.length}</span>\n        </div>\n      </div>\n\n      {loading && <div className=\"products-loading\">Loading products...</div>}\n\n      {error && !loading && (\n        <div className=\"products-error\">Error loading products: {error}</div>\n      )}\n\n      {!loading && !error && products.length === 0 && (\n        <div className=\"products-empty\">\n          No products found. Please add some products from the backend.\n        </div>\n      )}\n\n      {!loading && !error && products.length > 0 && (\n        <div className=\"product-list\">\n          {products.map((product) => (\n            <div\n              className=\"product-card\"\n              id={`product_card_${product.id}`}\n              key={product.id}\n              onClick={() => handleCardClick(product.id)}\n            >\n              <div className=\"product-image-wrapper\">\n                <img\n                  className=\"product-image\"\n                  src={product.image}\n                  alt={product.name}\n                />\n              </div>\n              <div className=\"product-name\">{product.name}</div>\n              <div className=\"product-price-row\">\n                <div className=\"product-price\">{product.price}</div>\n                <div className=\"product-quantity\">\n                  In stock: <span>{product.quantity}</span>\n                </div>\n              </div>\n            </div>\n          ))}\n        </div>\n      )}\n\n      <Link to=\"/\" className=\"products-back-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Products",
    "client/pages/profile.tsx": "import React, { useEffect, useState, useContext } from 'react'\nimport { useNavigate, useParams, Link } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  coin: number\n}\n\nconst Profile: React.FC = () => {\n  const { username } = useParams()\n  const navigate = useNavigate()\n  const { user: authUser, setUser } = useContext(AuthContext)\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [loading, setLoading] = useState(false)\n  const [error, setError] = useState<string | null>(null)\n  const [recharging, setRecharging] = useState(false)\n\n  const isCurrentUserProfile = authUser && profileUser && authUser.username === profileUser.username\n\n  useEffect(() => {\n    if (!username) return\n\n    const fetchProfile = async () => {\n      try {\n        setLoading(true)\n        setError(null)\n        const res = await fetch(`/api/users/${username}`, {\n          method: 'GET',\n          headers: {\n            'Content-Type': 'application/json',\n          },\n          credentials: 'include',\n        })\n\n        if (res.status === 401 || res.status === 403) {\n          navigate('/login', { replace: true })\n          return\n        }\n\n        if (res.status === 404) {\n          setProfileUser(null)\n          setError('User not found')\n          return\n        }\n\n        if (!res.ok) {\n          throw new Error(`Failed to load user: ${res.status}`)\n        }\n\n        const data = await res.json()\n        if (data && data.user) {\n          setProfileUser({\n            username: data.user.username,\n            coin: data.user.coin,\n          })\n        } else {\n          setProfileUser(null)\n          setError('User not found')\n        }\n      } catch (e: any) {\n        setError(e?.message || 'Failed to load user')\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [username, navigate])\n\n  const handleRecharge = async () => {\n    if (!profileUser || !isCurrentUserProfile || recharging) return\n    try {\n      setRecharging(true)\n      const res = await fetch('/api/users/recharge', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ amount: 1000 }),\n      })\n\n      if (!res.ok) {\n        return\n      }\n\n      const data = await res.json()\n      if (data && data.user) {\n        setProfileUser({\n          username: data.user.username,\n          coin: data.user.coin,\n        })\n        if (authUser && authUser.username === data.user.username) {\n          setUser({\n            username: data.user.username,\n            role: authUser.role,\n            coin: data.user.coin,\n          })\n        }\n      }\n    } finally {\n      setRecharging(false)\n    }\n  }\n\n  return (\n    <div className=\"profile-page\">\n      {loading && (\n        <div className=\"profile-loading\">\n          Loading profile...\n        </div>\n      )}\n\n      {!loading && error && (\n        <div className=\"profile-error\">\n          {error}\n        </div>\n      )}\n\n      {!loading && !error && !profileUser && (\n        <div className=\"profile-error\">\n          User not found\n        </div>\n      )}\n\n      {!loading && profileUser && (\n        <div className=\"profile-card\">\n          <div className=\"profile-avatar\">\n            {profileUser.username.charAt(0).toUpperCase()}\n          </div>\n          <h1 className=\"profile-username\">\n            {profileUser.username}\n          </h1>\n          <div className=\"profile-coin\">\n            Coin Balance: <span>{profileUser.coin}</span>\n          </div>\n          {isCurrentUserProfile && (\n            <button\n              type=\"button\"\n              className=\"btn recharge-button\"\n              onClick={handleRecharge}\n              disabled={recharging}\n            >\n              {recharging ? 'Recharging...' : '+ Recharge 1000 Coins'}\n            </button>\n          )}\n          <p className=\"profile-description\">\n            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.\n          </p>\n          <div className=\"profile-actions\">\n            <Link to=\"/\" className=\"btn secondary-btn\">\n              ← Back to Home\n            </Link>\n            <Link to=\"/products\" className=\"btn primary-btn\">\n              View Products\n            </Link>\n          </div>\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Profile",
    "client/pages/register.tsx": "import React, { useState, useContext } from 'react'\nimport { Link, useNavigate } from 'react-router'\nimport { AuthContext } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { setUser } = useContext(AuthContext)\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: React.FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        if (res.status === 409) {\n          setError('Username already exists')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const data = await res.json()\n      if (!data.success) {\n        if (data.message === 'Username already exists') {\n          setError('Username already exists')\n        } else if (data.message === 'Passwords must match') {\n          setError('Passwords must match')\n        } else {\n          setError('Username already exists')\n        }\n        setLoading(false)\n        return\n      }\n\n      const meRes = await fetch('/api/auth', {\n        method: 'GET',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n      })\n\n      if (meRes.ok) {\n        const meData = await meRes.json()\n        setUser({\n          username: meData.username,\n          role: meData.role,\n          coin: meData.coin,\n        })\n      }\n\n      navigate('/')\n    } catch {\n      setError('Username already exists')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"register-container\">\n      <h1>📝 Create Your Account</h1>\n      <p className=\"register-subtitle\">\n        Join Shopping Mart and start exploring personalized deals today.\n      </p>\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-username\" className=\"form-label\">\n            Username\n          </label>\n          <input\n            id=\"register-username\"\n            type=\"text\"\n            className=\"form-input username\"\n            placeholder=\"choose a username\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-password\" className=\"form-label\">\n            Password\n          </label>\n          <input\n            id=\"register-password\"\n            type=\"password\"\n            className=\"form-input password\"\n            placeholder=\"••••••••\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n          />\n        </div>\n        <div className=\"form-group\">\n          <label htmlFor=\"register-confirm-password\" className=\"form-label\">\n            Confirm Password\n          </label>\n          <input\n            id=\"register-confirm-password\"\n            type=\"password\"\n            className=\"form-input confirm-password\"\n            placeholder=\"confirm password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n          />\n        </div>\n        {error && (\n          <div className=\"error-message\">\n            {error}\n          </div>\n        )}\n        <button\n          type=\"submit\"\n          className=\"btn primary-btn register-button\"\n          disabled={loading}\n        >\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n      </form>\n      <p className=\"register-footer-text\">\n        Already have an account?{' '}\n        <Link to=\"/login\" className=\"login-link\">\n          Login here\n        </Link>\n      </p>\n      <Link to=\"/\" className=\"back-home-link\">\n        ← Back to Home\n      </Link>\n    </div>\n  )\n}\n\nexport default Register",
    "client/register.css": ".register-container {\n  margin: auto;\n  max-width: 520px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 22px;\n  padding: 2.4rem 2.2rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n}\n\n.register-container h1 {\n  text-align: center;\n  font-size: 1.8rem;\n  margin-bottom: 0.6rem;\n}\n\n.register-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.register-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.register-button {\n  margin-top: 0.4rem;\n  width: 100%;\n  letter-spacing: 0.02em;\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.register-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.login-link {\n  color: #4f46e5;\n  font-weight: 600;\n  text-decoration: none;\n}\n\n.login-link:hover {\n  text-decoration: underline;\n}",
    "client/root.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);\n  color: #1a1a1a;\n}\n\n/* Layout */\n\n.site-layout {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: rgba(255, 255, 255, 0.92);\n  backdrop-filter: blur(12px);\n  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);\n  font-size: 1.4rem;\n  font-weight: 700;\n  letter-spacing: 0.03em;\n  color: #111827;\n  z-index: 1000;\n}\n\n.site-header-link {\n  color: inherit;\n  text-decoration: none;\n  padding: 8px 16px;\n  border-radius: 999px;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;\n}\n\n.site-header-link:hover {\n  background: rgba(15, 23, 42, 0.05);\n  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);\n  transform: translateY(-1px);\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #0f172a;\n  color: #e5e7eb;\n  font-size: 0.9rem;\n  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);\n  z-index: 900;\n}\n\n.site-main {\n  flex: 1;\n  padding: 80px 16px 64px;\n  max-width: 960px;\n  margin: 0 auto;\n  width: 100%;\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n}\n\n/* Shared components */\n\n.btn {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  border-radius: 999px;\n  padding: 0.6rem 1.4rem;\n  font-size: 0.95rem;\n  font-weight: 600;\n  border: none;\n  cursor: pointer;\n  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;\n  text-decoration: none;\n}\n\n.primary-btn {\n  background: linear-gradient(135deg, #4f46e5, #6366f1);\n  color: #f9fafb;\n  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);\n}\n\n.primary-btn:hover {\n  background: linear-gradient(135deg, #4338ca, #4f46e5);\n  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);\n  transform: translateY(-1px);\n}\n\n.secondary-btn {\n  background: rgba(15, 23, 42, 0.02);\n  color: #111827;\n  border: 1px solid rgba(148, 163, 184, 0.6);\n}\n\n.secondary-btn:hover {\n  background: rgba(15, 23, 42, 0.04);\n}\n\n/* Home page */\n\n.home-container {\n  margin: auto;\n  max-width: 720px;\n  background: rgba(255, 255, 255, 0.92);\n  border-radius: 24px;\n  padding: 2.5rem 2.4rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n  text-align: center;\n}\n\n.home-container h1 {\n  font-size: 2rem;\n  margin-bottom: 0.75rem;\n}\n\n.home-subtitle {\n  font-size: 1rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.home-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.9rem;\n  justify-content: center;\n}\n\n.home-go-products-link {\n  background: linear-gradient(135deg, #16a34a, #22c55e);\n  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);\n}\n\n.home-go-products-link:hover {\n  background: linear-gradient(135deg, #15803d, #16a34a);\n  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);\n}\n\n.home-go-product-portal-link,\n.home-go-user-portal-link {\n  border-radius: 999px;\n  padding-inline: 1.5rem;\n  font-size: 0.9rem;\n  background: rgba(15, 23, 42, 0.03);\n  border: 1px dashed rgba(148, 163, 184, 0.9);\n}\n\n.home-go-product-portal-link:hover,\n.home-go-user-portal-link:hover {\n  background: rgba(79, 70, 229, 0.06);\n  border-color: rgba(79, 70, 229, 0.9);\n}\n\n/* Login page */\n\n.login-container {\n  margin: auto;\n  max-width: 480px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 20px;\n  padding: 2.2rem 2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.12);\n}\n\n.login-container h1 {\n  text-align: center;\n  font-size: 1.7rem;\n  margin-bottom: 0.5rem;\n}\n\n.login-subtitle {\n  text-align: center;\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.8rem;\n}\n\n.login-form {\n  display: flex;\n  flex-direction: column;\n  gap: 1rem;\n  margin-top: 0.5rem;\n}\n\n.form-group {\n  display: flex;\n  flex-direction: column;\n  gap: 0.25rem;\n}\n\n.form-label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #374151;\n}\n\n.form-input {\n  padding: 0.65rem 0.8rem;\n  border-radius: 0.7rem;\n  border: 1px solid rgba(148, 163, 184, 0.8);\n  font-size: 0.95rem;\n  outline: none;\n  background-color: #f9fafb;\n  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;\n}\n\n.form-input:focus {\n  border-color: #4f46e5;\n  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);\n  background-color: #fff;\n  transform: translateY(-1px);\n}\n\n/* Specific login inputs */\n\n.username,\n.password {\n  background: linear-gradient(135deg, #f9fafb, #ffffff);\n}\n\n.username::placeholder,\n.password::placeholder {\n  color: #9ca3af;\n}\n\n.login-submit {\n  margin-top: 0.4rem;\n  width: 100%;\n}\n\n.login-btn {\n  letter-spacing: 0.02em;\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n  box-shadow: none;\n}\n\n.login-error-message {\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.6rem 0.75rem;\n  border: 1px solid #fecaca;\n}\n\n.login-footer-text {\n  margin-top: 1rem;\n  font-size: 0.9rem;\n  color: #6b7280;\n  text-align: center;\n}\n\n.link-muted {\n  color: #4b5563;\n  font-weight: 500;\n}\n\n.back-home-link {\n  display: block;\n  margin-top: 0.75rem;\n  text-align: center;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n}\n\n.back-home-link:hover {\n  text-decoration: underline;\n}\n\n/* Not Found page */\n\n.not-found-container {\n  margin: auto;\n  max-width: 640px;\n  text-align: center;\n  padding: 2.5rem 2rem;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 22px;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(148, 163, 184, 0.16);\n}\n\n.not-found-icon {\n  font-size: 3rem;\n  margin-bottom: 0.6rem;\n}\n\n.not-found-title {\n  font-size: 1.6rem;\n  margin-bottom: 0.8rem;\n  color: #111827;\n}\n\n.not-found-message {\n  font-size: 0.98rem;\n  color: #4b5563;\n  margin-bottom: 1.6rem;\n  max-width: 520px;\n  margin-left: auto;\n  margin-right: auto;\n}\n\n.not-found-go-to-home {\n  min-width: 180px;\n}\n\n/* Products page */\n\n.products-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.96);\n  border-radius: 24px;\n  padding: 2.2rem 2.2rem 2rem;\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(148, 163, 184, 0.18);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.products-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.8);\n  padding-bottom: 0.75rem;\n}\n\n.products-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.products-subtitle {\n  font-size: 0.95rem;\n  color: #6b7280;\n}\n\n.products-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.products-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));\n  gap: 1.2rem;\n  margin-top: 0.5rem;\n}\n\n.product-card {\n  position: relative;\n  background: linear-gradient(145deg, #f9fafb, #ffffff);\n  border-radius: 18px;\n  padding: 0.85rem 0.9rem 1rem;\n  box-shadow:\n    0 14px 35px rgba(15, 23, 42, 0.16),\n    0 0 0 1px rgba(209, 213, 219, 0.9);\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  overflow: hidden;\n  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;\n  border: 1px solid transparent;\n  cursor: pointer;\n}\n\n.product-card::before {\n  content: '';\n  position: absolute;\n  inset: 0;\n  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);\n  opacity: 0;\n  transition: opacity 160ms ease;\n  pointer-events: none;\n}\n\n.product-card:hover {\n  transform: translateY(-3px);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.18),\n    0 0 0 1px rgba(129, 140, 248, 0.6);\n  border-color: rgba(129, 140, 248, 0.9);\n}\n\n.product-card:hover::before {\n  opacity: 1;\n}\n\n.product-image-wrapper {\n  width: 100%;\n  padding: 0.4rem 0.4rem 0.3rem;\n  border-radius: 14px;\n  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  overflow: hidden;\n}\n\n.product-image {\n  width: 100%;\n  max-height: 160px;\n  border-radius: 12px;\n  object-fit: cover;\n  display: block;\n}\n\n.product-name {\n  font-size: 0.98rem;\n  font-weight: 600;\n  color: #111827;\n  margin-top: 0.4rem;\n  min-height: 2.2em;\n}\n\n.product-price-row {\n  display: flex;\n  align-items: baseline;\n  justify-content: space-between;\n  margin-top: 0.25rem;\n}\n\n.product-price {\n  font-size: 1rem;\n  font-weight: 700;\n  color: #16a34a;\n}\n\n.product-price::before {\n  content: '$';\n  margin-right: 1px;\n}\n\n.product-quantity {\n  font-size: 0.85rem;\n  color: #6b7280;\n}\n\n.product-quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.products-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.5rem 0.5rem 0.5rem;\n}\n\n.products-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.products-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.75rem;\n}\n\n.products-back-link {\n  align-self: flex-start;\n  margin-top: 0.25rem;\n  font-size: 0.9rem;\n  color: #4f46e5;\n  text-decoration: none;\n  display: inline-flex;\n  align-items: center;\n  gap: 0.2rem;\n}\n\n.products-back-link:hover {\n  text-decoration: underline;\n}\n\n/* Product detail page */\n\n.product-detail-page {\n  margin: auto;\n  max-width: 960px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  flex-direction: column;\n  gap: 1.6rem;\n}\n\n.product-detail-layout {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr);\n  gap: 1.5rem;\n}\n\n.product-detail-card {\n  display: grid;\n  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);\n  gap: 1.5rem;\n  padding: 1.2rem 1.2rem 1.4rem;\n  border-radius: 22px;\n  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);\n  box-shadow:\n    0 18px 45px rgba(15, 23, 42, 0.22),\n    0 0 0 1px rgba(129, 140, 248, 0.3);\n  cursor: default;\n}\n\n.product-detail-info {\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.product-detail-price-row {\n  margin-top: 0.35rem;\n}\n\n.product_quantity {\n  font-size: 0.9rem;\n  color: #4b5563;\n}\n\n.product_quantity span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.product-description {\n  margin-top: 0.4rem;\n  font-size: 0.95rem;\n  line-height: 1.6;\n  color: #4b5563;\n}\n\n.product-detail-actions {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n  justify-content: flex-start;\n}\n\n/* Profile page */\n\n.profile-page {\n  margin: auto;\n  max-width: 640px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.97);\n  border-radius: 24px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 20px 50px rgba(15, 23, 42, 0.2),\n    0 0 0 1px rgba(148, 163, 184, 0.22);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.profile-card {\n  text-align: center;\n  max-width: 420px;\n  margin: 0 auto;\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n}\n\n.profile-avatar {\n  width: 72px;\n  height: 72px;\n  border-radius: 999px;\n  margin: 0 auto 0.6rem;\n  background: radial-gradient(circle at top left, #4f46e5, #6366f1);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  color: #f9fafb;\n  font-size: 2.2rem;\n  font-weight: 700;\n  box-shadow:\n    0 18px 40px rgba(79, 70, 229, 0.6),\n    0 0 0 3px rgba(191, 219, 254, 0.8);\n}\n\n.profile-username {\n  font-size: 1.7rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.profile-coin {\n  font-size: 1rem;\n  color: #16a34a;\n  font-weight: 600;\n  padding: 0.4rem 0.8rem;\n  border-radius: 999px;\n  background: rgba(22, 163, 74, 0.05);\n  display: inline-block;\n  margin: 0 auto;\n  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);\n}\n\n.profile-coin span {\n  margin-left: 2px;\n}\n\n.recharge-button {\n  margin: 0.6rem auto 0;\n  padding-inline: 1.6rem;\n  font-size: 0.95rem;\n  background: linear-gradient(135deg, #059669, #10b981);\n  color: #ecfdf5;\n  box-shadow:\n    0 10px 25px rgba(16, 185, 129, 0.35),\n    0 0 0 1px rgba(16, 185, 129, 0.5);\n  border-radius: 999px;\n}\n\n.recharge-button:hover {\n  background: linear-gradient(135deg, #047857, #059669);\n  box-shadow:\n    0 14px 32px rgba(5, 150, 105, 0.45),\n    0 0 0 1px rgba(5, 150, 105, 0.6);\n  transform: translateY(-1px);\n}\n\n.recharge-button:disabled {\n  opacity: 0.75;\n  cursor: not-allowed;\n  box-shadow: none;\n  transform: none;\n}\n\n.profile-description {\n  margin-top: 0.6rem;\n  font-size: 0.96rem;\n  color: #4b5563;\n}\n\n.profile-actions {\n  margin-top: 1rem;\n  display: flex;\n  gap: 0.75rem;\n  justify-content: center;\n  flex-wrap: wrap;\n}\n\n.profile-loading,\n.profile-error {\n  font-size: 0.96rem;\n  text-align: center;\n}\n\n.profile-error {\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n/* Admin pages */\n\n.admin-page {\n  margin: auto;\n  max-width: 1040px;\n  width: 100%;\n  background: rgba(255, 255, 255, 0.98);\n  border-radius: 26px;\n  padding: 2.4rem 2.4rem 2rem;\n  box-shadow:\n    0 22px 55px rgba(15, 23, 42, 0.25),\n    0 0 0 1px rgba(148, 163, 184, 0.28);\n  display: flex;\n  flex-direction: column;\n  gap: 1.4rem;\n}\n\n.admin-header {\n  display: flex;\n  flex-wrap: wrap;\n  align-items: baseline;\n  justify-content: space-between;\n  gap: 0.75rem;\n  border-bottom: 1px solid rgba(209, 213, 219, 0.9);\n  padding-bottom: 0.75rem;\n}\n\n.admin-title {\n  font-size: 1.7rem;\n  font-weight: 700;\n  color: #111827;\n}\n\n.admin-subtitle {\n  font-size: 0.96rem;\n  color: #4b5563;\n  margin-top: 0.2rem;\n}\n\n.admin-meta {\n  font-size: 0.9rem;\n  color: #6b7280;\n}\n\n.admin-meta span {\n  font-weight: 600;\n  color: #111827;\n}\n\n.admin-table-wrapper {\n  width: 100%;\n  overflow: hidden;\n  border-radius: 18px;\n  border: 1px solid rgba(209, 213, 219, 0.9);\n  box-shadow:\n    inset 0 1px 0 rgba(255, 255, 255, 0.5),\n    0 12px 30px rgba(15, 23, 42, 0.12);\n  background: radial-gradient(circle at top left, #eff6ff 0%, #ffffff 55%);\n}\n\n.admin-table {\n  width: 100%;\n  border-collapse: collapse;\n  font-size: 0.9rem;\n}\n\n.admin-th,\n.admin-td {\n  padding: 0.75rem 0.85rem;\n  text-align: left;\n}\n\n.admin-th {\n  background: linear-gradient(135deg, #111827, #1f2937);\n  color: #e5e7eb;\n  font-weight: 600;\n  font-size: 0.88rem;\n  border-bottom: 1px solid rgba(55, 65, 81, 0.9);\n  white-space: nowrap;\n}\n\n.admin-tr:nth-child(even) .admin-td {\n  background-color: rgba(249, 250, 251, 0.9);\n}\n\n.admin-tr:nth-child(odd) .admin-td {\n  background-color: rgba(255, 255, 255, 0.96);\n}\n\n.admin-tr:hover .admin-td {\n  background-color: rgba(239, 246, 255, 0.9);\n}\n\n.admin-td {\n  border-bottom: 1px solid rgba(229, 231, 235, 0.9);\n  color: #111827;\n  vertical-align: top;\n}\n\n.admin-col-id {\n  width: 60px;\n}\n\n.admin-col-name,\n.admin-col-username {\n  font-weight: 600;\n}\n\n.admin-col-price,\n.admin-col-coin,\n.admin-col-quantity,\n.admin-col-role {\n  white-space: nowrap;\n}\n\n.admin-image-url {\n  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, 'Liberation Mono', 'Courier New', monospace;\n  font-size: 0.78rem;\n  color: #4b5563;\n  word-break: break-all;\n}\n\n.admin-col-description {\n  max-width: 320px;\n}\n\n.admin-price-value {\n  font-weight: 600;\n  color: #16a34a;\n}\n\n.admin-coin-value {\n  font-weight: 600;\n  color: #0ea5e9;\n}\n\n.admin-loading {\n  font-size: 0.95rem;\n  color: #4b5563;\n  padding-top: 0.4rem;\n}\n\n.admin-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fef2f2;\n  border-radius: 12px;\n  padding: 0.75rem 0.9rem;\n  border: 1px solid #fecaca;\n}\n\n.admin-empty {\n  font-size: 0.95rem;\n  color: #6b7280;\n  text-align: center;\n  padding: 1.4rem 0.5rem 0.5rem;\n}\n\n.admin-actions {\n  margin-top: 0.5rem;\n  display: flex;\n  flex-wrap: wrap;\n  gap: 0.75rem;\n}\n\n/* Responsive */\n\n@media (min-width: 768px) {\n  .site-main {\n    padding: 96px 24px 72px;\n  }\n\n  .site-header {\n    height: 72px;\n    font-size: 1.6rem;\n  }\n\n  .site-footer {\n    height: 56px;\n    font-size: 1rem;\n  }\n\n  .home-container h1 {\n    font-size: 2.2rem;\n  }\n\n  .not-found-title {\n    font-size: 1.8rem;\n  }\n\n  .products-title {\n    font-size: 1.8rem;\n  }\n\n  .product-detail-layout {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .product-detail-card {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .product-detail-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n\n  .profile-page {\n    padding: 1.8rem 1.6rem 1.6rem;\n  }\n\n  .admin-page {\n    padding: 1.8rem 1.4rem 1.6rem;\n  }\n\n  .admin-table-wrapper {\n    border-radius: 16px;\n  }\n\n  .admin-th,\n  .admin-td {\n    padding: 0.65rem 0.6rem;\n  }\n}",
    "client/root.tsx": "import React from 'react'\nimport { Outlet, Link } from 'react-router'\nimport './root.css'\nimport './register.css'\nimport HeaderUserMenu from './components/HeaderUserMenu'\n\nconst RootLayout: React.FC = () => {\n  return (\n    <div className=\"site-layout\">\n      <header className=\"site-header\">\n        <Link to=\"/\" className=\"site-header-link\">\n          🛍️ WebBench Shopping Mart\n        </Link>\n        <HeaderUserMenu />\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default RootLayout",
    "client/routes.tsx": "import { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport RootLayout from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\nimport Profile from './pages/profile'\nimport AdminProducts from './pages/admin-products'\nimport AdminUsers from './pages/admin-users'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <RootLayout />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '/profile/:username',\n        element: <Profile />,\n      },\n      {\n        path: '/admin/products',\n        element: <AdminProducts />,\n      },\n      {\n        path: '/admin/users',\n        element: <AdminUsers />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "libs/db.ts": "import sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')\nconst dbDir = path.dirname(dbPath)\n\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nconst db = new sqlite3.Database(dbPath)\n\nexport default db",
    "libs/setup.sql": "CREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT NOT NULL,\n  description TEXT NOT NULL,\n  quantity INTEGER NOT NULL\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL\n);\n\nINSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES\n  (1, 'admin', '123456', 'admin', 0),\n  (2, 'user', '123456', 'user', 1000);",
    "plugins/auth.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst SECRET = 'WEBBENCH-SECRET'\nconst encoder = new TextEncoder()\nconst secretKey = encoder.encode(SECRET)\n\nconst authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/auth', async (request, reply) => {\n    const { username, password } = request.body\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',\n        [username, password],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row) {\n            resolve(\n              reply.status(401).send({\n                success: false,\n                message: 'Invalid username or password',\n              })\n            )\n            return\n          }\n\n          try {\n            const token = await new SignJWT({\n              username: row.username,\n              role: row.role,\n            })\n              .setProtectedHeader({ alg: 'HS256' })\n              .setIssuedAt()\n              .setExpirationTime('1h')\n              .sign(secretKey)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n              sameSite: 'lax',\n            })\n\n            resolve(\n              reply.send({\n                success: true,\n              })\n            )\n          } catch (e) {\n            reject(e)\n          }\n        }\n      )\n    })\n  })\n\n  fastify.post<{\n    Body: {\n      username: string\n      password: string\n    }\n  }>('/api/register', async (request, reply) => {\n    const { username, password } = request.body\n\n    if (!username || !password) {\n      return reply.status(400).send({\n        success: false,\n        message: 'Username and password are required',\n      })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (row) {\n            resolve(\n              reply.status(409).send({\n                success: false,\n                message: 'Username already exists',\n              })\n            )\n            return\n          }\n\n          const stmt = db.prepare(\n            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n          )\n          stmt.run([username, password, 'user', 1000], async function (insertErr) {\n            if (insertErr) {\n              reject(insertErr)\n              return\n            }\n\n            try {\n              const token = await new SignJWT({\n                username,\n                role: 'user',\n              })\n                .setProtectedHeader({ alg: 'HS256' })\n                .setIssuedAt()\n                .setExpirationTime('1h')\n                .sign(secretKey)\n\n              reply.setCookie('TOKEN', token, {\n                httpOnly: true,\n                path: '/',\n                sameSite: 'lax',\n              })\n\n              resolve(\n                reply.send({\n                  success: true,\n                })\n              )\n            } catch (e) {\n              reject(e)\n            }\n          })\n          stmt.finalize()\n        }\n      )\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n\n      const username = payload.username as string\n      const role = payload.role as string\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(401).send({\n                  success: false,\n                  message: 'Unauthorized',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n    const params = request.params as { username: string }\n    const targetUsername = params.username\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const currentUsername = payload.username as string\n      const role = payload.role as string\n\n      if (role !== 'admin' && currentUsername !== targetUsername) {\n        reply.status(403).send({\n          success: false,\n          message: 'Forbidden',\n        })\n        return\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, coin FROM users WHERE username = ?',\n          [targetUsername],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(\n                reply.status(404).send({\n                  success: false,\n                  message: 'User not found',\n                })\n              )\n              return\n            }\n\n            resolve(\n              reply.send({\n                success: true,\n                user: {\n                  username: row.username,\n                  coin: row.coin,\n                },\n              })\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n\n  fastify.post<{\n    Body: {\n      amount: number\n    }\n  }>('/api/users/recharge', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n    const { amount } = request.body\n\n    if (!token) {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n      return\n    }\n\n    if (!amount || amount <= 0) {\n      reply.status(400).send({\n        success: false,\n        message: 'Invalid amount',\n      })\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secretKey)\n      const username = payload.username as string\n\n      return new Promise((resolve, reject) => {\n        db.run(\n          'UPDATE users SET coin = coin + ? WHERE username = ?',\n          [amount, username],\n          function (err) {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (this.changes === 0) {\n              resolve(\n                reply.status(404).send({\n                  success: false,\n                  message: 'User not found',\n                })\n              )\n              return\n            }\n\n            db.get(\n              'SELECT username, coin FROM users WHERE username = ?',\n              [username],\n              (selectErr, row) => {\n                if (selectErr) {\n                  reject(selectErr)\n                  return\n                }\n\n                if (!row) {\n                  resolve(\n                    reply.status(404).send({\n                      success: false,\n                      message: 'User not found',\n                    })\n                  )\n                  return\n                }\n\n                resolve(\n                  reply.send({\n                    success: true,\n                    user: {\n                      username: row.username,\n                      coin: row.coin,\n                    },\n                  })\n                )\n              }\n            )\n          }\n        )\n      })\n    } catch {\n      reply.status(401).send({\n        success: false,\n        message: 'Unauthorized',\n      })\n    }\n  })\n\n  fastify.addHook('preHandler', async (request, reply) => {\n    if (request.url.startsWith('/api/admin')) {\n      const token = request.cookies.TOKEN as string | undefined\n\n      if (!token) {\n        reply.status(302).header('Location', '/login').send()\n        return\n      }\n\n      try {\n        const { payload } = await jwtVerify(token, secretKey)\n        const role = payload.role as string\n\n        if (role !== 'admin') {\n          reply.status(302).header('Location', '/login').send()\n          return\n        }\n      } catch {\n        reply.status(302).header('Location', '/login').send()\n      }\n    }\n  })\n\n  fastify.get('/api/admin/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    })\n  })\n\n  fastify.get('/api/admin/users', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, username, role, coin FROM users',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          resolve(\n            reply.send({\n              success: true,\n              users: rows,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(authPluginAsync)",
    "plugins/product.ts": "import { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport fp from 'fastify-plugin'\nimport db from '../libs/db'\nimport path from 'path'\nimport fs from 'fs'\n\nconst setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n\nconst initializeDatabase = () =>\n  new Promise<void>((resolve, reject) => {\n    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {\n      if (err) {\n        return reject(err)\n      }\n      db.exec(sql, (execErr) => {\n        if (execErr) {\n          return reject(execErr)\n        }\n        resolve()\n      })\n    })\n  })\n\nconst productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  await initializeDatabase()\n\n  fastify.post<{\n    Body: {\n      name: string\n      price: number\n      image: string\n      description: string\n      quantity: number\n    }\n  }>('/api/products', async (request, reply) => {\n    const { name, price, image, description, quantity } = request.body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run([name, price, image, description, quantity], function (err) {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            data: { id: this.lastID },\n          })\n        )\n      })\n      stmt.finalize()\n    })\n  })\n\n  fastify.get('/api/products', async (_request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {\n        if (err) {\n          reject(err)\n          return\n        }\n        resolve(\n          reply.send({\n            success: true,\n            products: rows,\n          })\n        )\n      })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(\n              reply.status(404).send({\n                success: false,\n                message: 'Product Not Found',\n              })\n            )\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    })\n  })\n}\n\nexport default fp(productPluginAsync)",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Create Admin Portal for admin role with routes '/admin/products' and '/admin/users'\n2) Every products and users are wrapped in table row with IDs #admin_product_{product_id} and #admin_user_{username} respectively\n3) Display the full information of products and users in table rows\n4) In Home page, add .home-go-product-portal-link and .home-go-user-portal-link to navigate to respective portals\n5) For any route inside /admin, redirect to /login if no privilege using a Fastify hook or preHandler\n6) Create CSS to beautify UI\n",
  "error": "> @web-bench/fastify-react@0.0.1 test\n> npx @web-bench/test-util 13\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec \nRunning 56 tests using 9 workers\n  1) [chromium] › test/task-13.spec.js:91:1 › Not Found page in admin portal should redirect back to /login \n    Error: expect(page).toHaveURL(expected) failed\n    Expected: \"http://localhost:10015/login\"\n    Received: \"http://localhost:10015/admin/nnnxxxfdfffdfsfsdf\"\n    Timeout:  10000ms\n    Call log:\n      - Expect \"toHaveURL\" with timeout 10000ms\n        14 × unexpected value \"http://localhost:10015/admin/nnnxxxfdfffdfsfsdf\"\n      93 |\n      94 |   await page.goto('/admin/nnnxxxfdfffdfsfsdf')\n    > 95 |   await expect(page).toHaveURL('/login')\n         |                      ^\n      96 | })\n      97 |\n      98 | test('Show Not Found for admin', async ({ page }) => {\n        at ./task-13.spec.js:95:22\n    Error Context: test-results/task-13-Not-Found-page-in--35a93-ould-redirect-back-to-login-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-13.spec.js:91:1 › Not Found page in admin portal should redirect back to /login \n  55 passed (13.2s)"
}
```
        
        
*Response (19145 outputTokens):*


```css
client/components/HeaderUserMenu.css
.header-user-menu {
  position: absolute;
  right: 18px;
  top: 50%;
  transform: translateY(-50%);
  display: flex;
  align-items: center;
  justify-content: flex-end;
  pointer-events: auto;
}

.header-go-login {
  padding-inline: 1.1rem;
  font-size: 0.9rem;
  height: 34px;
}

.header-user-wrapper {
  position: relative;
  display: inline-flex;
  align-items: center;
}

.header-username {
  border: none;
  background: rgba(15, 23, 42, 0.04);
  border-radius: 999px;
  padding: 0.35rem 0.9rem;
  font-size: 0.9rem;
  font-weight: 600;
  color: #111827;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 0.45rem;
  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.08);
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease;
}

.header-username::after {
  content: '▾';
  font-size: 0.7rem;
  color: #6b7280;
}

.header-username:hover {
  background: rgba(15, 23, 42, 0.08);
  box-shadow: 0 6px 18px rgba(15, 23, 42, 0.18);
  transform: translateY(-1px);
}

.header-user-dropdown {
  position: absolute;
  top: calc(100% + 6px);
  right: 0;
  min-width: 160px;
  background: #ffffff;
  border-radius: 14px;
  box-shadow:
    0 16px 35px rgba(15, 23, 42, 0.25),
    0 0 0 1px rgba(148, 163, 184, 0.28);
  padding: 0.35rem 0.4rem;
  z-index: 1200;
}

.header-dropdown-item {
  width: 100%;
  border: none;
  background: transparent;
  text-align: left;
  padding: 0.45rem 0.6rem;
  border-radius: 10px;
  font-size: 0.88rem;
  color: #111827;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 0.4rem;
  transition: background-color 140ms ease, color 140ms ease;
}

.header-dropdown-item + .header-dropdown-item {
  margin-top: 2px;
}

.header-go-user-profile {
  font-weight: 500;
}

.header-go-user-profile:hover {
  background: rgba(79, 70, 229, 0.06);
  color: #312e81;
}

.header-logout-btn {
  font-weight: 500;
  color: #b91c1c;
}

.header-logout-btn:hover {
  background: rgba(248, 113, 113, 0.08);
  color: #7f1d1d;
}
```
  
  

```tsx
client/components/HeaderUserMenu.tsx
import React, { useContext, useState } from 'react'
import { useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'
import './HeaderUserMenu.css'

const HeaderUserMenu: React.FC = () => {
  const { user, setUser } = useContext(AuthContext)
  const navigate = useNavigate()
  const [open, setOpen] = useState(false)

  const handleGoLogin = () => {
    navigate('/login')
  }

  const handleLogout = async () => {
    try {
      await fetch('/api/auth/logout', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
      })
    } catch {
      // ignore logout error
    } finally {
      setUser(null)
      navigate('/')
    }
  }

  const handleGoProfile = () => {
    if (user?.username) {
      navigate(`/profile/${user.username}`)
    }
  }

  const handleMouseEnter = () => {
    if (user) {
      setOpen(true)
    }
  }

  const handleMouseLeave = () => {
    if (user) {
      setOpen(false)
    }
  }

  return (
    <div
      className="header-user-menu"
      onMouseEnter={handleMouseEnter}
      onMouseLeave={handleMouseLeave}
    >
      {!user && (
        <button
          type="button"
          className="btn primary-btn header-go-login"
          onClick={handleGoLogin}
        >
          Login
        </button>
      )}

      {user && (
        <div className="header-user-wrapper">
          <button
            type="button"
            className="header-username"
          >
            {user.username}
          </button>
          {open && (
            <div className="header-user-dropdown">
              <button
                type="button"
                className="header-dropdown-item header-go-user-profile"
                onClick={handleGoProfile}
              >
                View Profile
              </button>
              <button
                type="button"
                className="header-dropdown-item header-logout-btn"
                onClick={handleLogout}
              >
                Logout
              </button>
            </div>
          )}
        </div>
      )}
    </div>
  )
}

export default HeaderUserMenu
```
  
  

```tsx
client/context/auth.tsx
import React, { createContext, useState, useEffect } from 'react'

export interface AuthUser {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: AuthUser | null
  setUser: React.Dispatch<React.SetStateAction<AuthUser | null>>
}

export const AuthContext = createContext<AuthContextValue>({
  user: null,
  setUser: () => {},
})

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<AuthUser | null>(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    const fetchMe = async () => {
      try {
        const res = await fetch('/api/auth', {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })
        if (!res.ok) {
          setUser(null)
          return
        }
        const data = await res.json()
        setUser({
          username: data.username,
          role: data.role,
          coin: data.coin,
        })
      } catch {
        setUser(null)
      } finally {
        setLoading(false)
      }
    }
    fetchMe()
  }, [])

  return (
    <AuthContext.Provider value={{ user, setUser }}>
      {!loading && children}
    </AuthContext.Provider>
  )
}
```
  
  

```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import { AuthProvider } from './context/auth'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(
  <AuthProvider>
    <RouterProvider router={router} />
  </AuthProvider>
)
```
  
  

```tsx
client/pages/admin-products.tsx
import React, { useEffect, useState, useContext } from 'react'
import { useNavigate, Link } from 'react-router'
import { AuthContext } from '../context/auth'

interface AdminProduct {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const AdminProducts: React.FC = () => {
  const { user } = useContext(AuthContext)
  const navigate = useNavigate()
  const [products, setProducts] = useState<AdminProduct[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    if (!user || user.role !== 'admin') {
      navigate('/login', { replace: true })
      return
    }

    const fetchProducts = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch('/api/admin/products', {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })

        if (res.status === 401 || res.status === 403) {
          navigate('/login', { replace: true })
          return
        }

        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }

        const data = await res.json()
        if (data && Array.isArray(data.products)) {
          setProducts(data.products)
        } else {
          setProducts([])
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [user, navigate])

  return (
    <div className="admin-page admin-products-page">
      <div className="admin-header">
        <div>
          <h1 className="admin-title">Admin Product Portal</h1>
          <p className="admin-subtitle">
            Manage all products in the Shopping Mart.
          </p>
        </div>
        <div className="admin-meta">
          Total Products: <span>{products.length}</span>
        </div>
      </div>

      {loading && <div className="admin-loading">Loading products...</div>}

      {error && !loading && (
        <div className="admin-error">Error loading products: {error}</div>
      )}

      {!loading && !error && products.length === 0 && (
        <div className="admin-empty">
          No products found. Please add some products from the backend.
        </div>
      )}

      {!loading && !error && products.length > 0 && (
        <div className="admin-table-wrapper">
          <table className="admin-table">
            <thead>
              <tr>
                <th className="admin-th admin-col-id">ID</th>
                <th className="admin-th admin-col-name">Name</th>
                <th className="admin-th admin-col-price">Price</th>
                <th className="admin-th admin-col-quantity">Quantity</th>
                <th className="admin-th admin-col-image">Image URL</th>
                <th className="admin-th admin-col-description">Description</th>
              </tr>
            </thead>
            <tbody>
              {products.map((p) => (
                <tr
                  key={p.id}
                  id={`admin_product_${p.id}`}
                  className="admin-tr"
                >
                  <td className="admin-td admin-col-id">{p.id}</td>
                  <td className="admin-td admin-col-name">{p.name}</td>
                  <td className="admin-td admin-col-price">
                    <span className="admin-price-value">
                      ${p.price}
                    </span>
                  </td>
                  <td className="admin-td admin-col-quantity">
                    {p.quantity}
                  </td>
                  <td className="admin-td admin-col-image">
                    <span className="admin-image-url">
                      {p.image}
                    </span>
                  </td>
                  <td className="admin-td admin-col-description">
                    {p.description}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      <div className="admin-actions">
        <Link to="/" className="btn secondary-btn">
          ← Back to Home
        </Link>
        <Link to="/products" className="btn primary-btn">
          View Storefront Products
        </Link>
        <Link to="/admin/users" className="btn secondary-btn">
          Go to User Portal
        </Link>
      </div>
    </div>
  )
}

export default AdminProducts
```
  
  

```tsx
client/pages/admin-users.tsx
import React, { useEffect, useState, useContext } from 'react'
import { useNavigate, Link } from 'react-router'
import { AuthContext } from '../context/auth'

interface AdminUser {
  id: number
  username: string
  role: string
  coin: number
}

const AdminUsers: React.FC = () => {
  const { user } = useContext(AuthContext)
  const navigate = useNavigate()
  const [users, setUsers] = useState<AdminUser[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    if (!user || user.role !== 'admin') {
      navigate('/login', { replace: true })
      return
    }

    const fetchUsers = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch('/api/admin/users', {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })

        if (res.status === 401 || res.status === 403) {
          navigate('/login', { replace: true })
          return
        }

        if (!res.ok) {
          throw new Error(`Failed to load users: ${res.status}`)
        }

        const data = await res.json()
        if (data && Array.isArray(data.users)) {
          setUsers(data.users)
        } else {
          setUsers([])
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load users')
      } finally {
        setLoading(false)
      }
    }

    fetchUsers()
  }, [user, navigate])

  return (
    <div className="admin-page admin-users-page">
      <div className="admin-header">
        <div>
          <h1 className="admin-title">Admin User Portal</h1>
          <p className="admin-subtitle">
            View and manage registered users and their balances.
          </p>
        </div>
        <div className="admin-meta">
          Total Users: <span>{users.length}</span>
        </div>
      </div>

      {loading && <div className="admin-loading">Loading users...</div>}

      {error && !loading && (
        <div className="admin-error">Error loading users: {error}</div>
      )}

      {!loading && !error && users.length === 0 && (
        <div className="admin-empty">
          No users found.
        </div>
      )}

      {!loading && !error && users.length > 0 && (
        <div className="admin-table-wrapper">
          <table className="admin-table">
            <thead>
              <tr>
                <th className="admin-th admin-col-id">ID</th>
                <th className="admin-th admin-col-username">Username</th>
                <th className="admin-th admin-col-role">Role</th>
                <th className="admin-th admin-col-coin">Coin Balance</th>
              </tr>
            </thead>
            <tbody>
              {users.map((u) => (
                <tr
                  key={u.id}
                  id={`admin_user_${u.username}`}
                  className="admin-tr"
                >
                  <td className="admin-td admin-col-id">{u.id}</td>
                  <td className="admin-td admin-col-username">{u.username}</td>
                  <td className="admin-td admin-col-role">{u.role}</td>
                  <td className="admin-td admin-col-coin">
                    <span className="admin-coin-value">
                      {u.coin}
                    </span>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      <div className="admin-actions">
        <Link to="/" className="btn secondary-btn">
          ← Back to Home
        </Link>
        <Link to="/admin/products" className="btn primary-btn">
          Go to Product Portal
        </Link>
      </div>
    </div>
  )
}

export default AdminUsers
```
  
  

```tsx
client/pages/home.tsx
import React, { useContext } from 'react'
import { Link } from 'react-router'
import { AuthContext } from '../context/auth'

const Home: React.FC = () => {
  const { user } = useContext(AuthContext)

  return (
    <div className="home-container">
      {user ? (
        <h1>{`Hello ${user.username}!`}</h1>
      ) : (
        <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      )}
      <p className="home-subtitle">
        Discover amazing products and deals crafted just for you.
      </p>
      <div className="home-actions">
        {!user && (
          <Link to="/login" className="btn primary-btn">
            Login to Continue
          </Link>
        )}
        <button className="btn secondary-btn" type="button">
          Browse as Guest
        </button>
        <Link to="/products" className="btn primary-btn home-go-products-link">
          View Products
        </Link>
        {user && user.role === 'admin' && (
          <>
            <Link
              to="/admin/products"
              className="btn secondary-btn home-go-product-portal-link"
            >
              Admin Product Portal
            </Link>
            <Link
              to="/admin/users"
              className="btn secondary-btn home-go-user-portal-link"
            >
              Admin User Portal
            </Link>
          </>
        )}
      </div>
    </div>
  )
}

export default Home
```
  
  

```tsx
client/pages/login.tsx
import React, { useState, useContext } from 'react'
import { Link, useNavigate, useLocation } from 'react-router'
import { AuthContext } from '../context/auth'

const Login: React.FC = () => {
  const navigate = useNavigate()
  const location = useLocation()
  const { setUser } = useContext(AuthContext)
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)
    setLoading(true)
    try {
      const res = await fetch('/api/auth', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
        body: JSON.stringify({ username, password }),
      })
      if (!res.ok) {
        setError('Login Failed')
        setLoading(false)
        return
      }
      const data = await res.json()
      if (!data.success) {
        setError('Login Failed')
        setLoading(false)
        return
      }
      const meRes = await fetch('/api/auth', {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
      })
      if (meRes.ok) {
        const meData = await meRes.json()
        setUser({
          username: meData.username,
          role: meData.role,
          coin: meData.coin,
        })
      }
      const state = location.state as { from?: string } | null
      if (state && state.from && state.from.startsWith('/admin')) {
        navigate(state.from, { replace: true })
      } else {
        navigate('/')
      }
    } catch {
      setError('Login Failed')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="login-container">
      <h1>💡 Please Login First</h1>
      <p className="login-subtitle">
        Access your personalized shopping experience by signing in below.
      </p>
      <form className="login-form" onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="username" className="form-label">
            Username
          </label>
          <input
            id="username"
            type="text"
            className="form-input username"
            placeholder="your username"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="password" className="form-label">
            Password
          </label>
          <input
            id="password"
            type="password"
            className="form-input password"
            placeholder="••••••••"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </div>
        {error && (
          <div className="login-error-message">
            {error}
          </div>
        )}
        <button
          type="submit"
          className="btn primary-btn login-submit login-btn"
          disabled={loading}
        >
          {loading ? 'Logging in...' : 'Login'}
        </button>
      </form>
      <p className="login-footer-text">
        Not registered yet?{' '}
        <Link to="/register" className="register-link">
          Create an account
        </Link>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Login
```
  
  

```tsx
client/pages/not-found.tsx
import React, { useEffect } from 'react'
import { useNavigate, useLocation } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()
  const location = useLocation()

  useEffect(() => {
    if (location.pathname.startsWith('/admin')) {
      navigate('/login', { replace: true })
    }
  }, [location, navigate])

  const goHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <div className="not-found-icon">🚧</div>
      <h1 className="not-found-title">
        Oops! Looks like you have wandered off the beaten path.
      </h1>
      <p className="not-found-message">
        The page you are looking for might have been removed, had its name changed, or is temporarily unavailable.
      </p>
      <button
        type="button"
        className="btn primary-btn not-found-go-to-home"
        onClick={goHome}
      >
        Go Back Home
      </button>
    </div>
  )
}

export default NotFound
```
  
  

```tsx
client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { Link, useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const ProductDetail: React.FC = () => {
  const { product_id } = useParams()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      if (!product_id) return
      try {
        setLoading(true)
        setError(null)
        const res = await fetch(`/api/products/${product_id}`)
        if (res.status === 404) {
          setProduct(null)
          setError('Product Not Found')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load product: ${res.status}`)
        }
        const data = await res.json()
        if (data && data.product) {
          setProduct(data.product)
        } else {
          setProduct(null)
          setError('Product Not Found')
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load product')
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  return (
    <div className="product-detail-page">
      {loading && <div className="products-loading">Loading product...</div>}

      {!loading && error && (
        <div className="products-error">{error}</div>
      )}

      {!loading && !error && !product && (
        <div className="products-error">Product Not Found</div>
      )}

      {!loading && product && (
        <div className="product-detail-layout">
          <div className="product-card product-detail-card">
            <div className="product-image-wrapper">
              <img
                className="product-image"
                src={product.image}
                alt={product.name}
              />
            </div>
            <div className="product-detail-info">
              <h1 className="product-name">{product.name}</h1>
              <div className="product-price-row product-detail-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product-quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
              <p className="product-description">
                {product.description}
              </p>
            </div>
          </div>
        </div>
      )}

      <div className="product-detail-actions">
        <Link to="/products" className="btn secondary-btn">
          ← Back to Products
        </Link>
        <Link to="/" className="btn primary-btn">
          Go Home
        </Link>
      </div>
    </div>
  )
}

export default ProductDetail
```
  
  

```tsx
client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image: string
  description: string
  quantity: number
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(false)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        if (data && Array.isArray(data.products)) {
          setProducts(data.products)
        } else {
          setProducts([])
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load products')
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  const handleCardClick = (id: number) => {
    navigate(`/products/${id}`)
  }

  return (
    <div className="products-page">
      <div className="products-header">
        <div>
          <h1 className="products-title">Available Products</h1>
          <p className="products-subtitle">
            Browse all items currently listed in Shopping Mart.
          </p>
        </div>
        <div className="products-meta">
          Total Products: <span>{products.length}</span>
        </div>
      </div>

      {loading && <div className="products-loading">Loading products...</div>}

      {error && !loading && (
        <div className="products-error">Error loading products: {error}</div>
      )}

      {!loading && !error && products.length === 0 && (
        <div className="products-empty">
          No products found. Please add some products from the backend.
        </div>
      )}

      {!loading && !error && products.length > 0 && (
        <div className="product-list">
          {products.map((product) => (
            <div
              className="product-card"
              id={`product_card_${product.id}`}
              key={product.id}
              onClick={() => handleCardClick(product.id)}
            >
              <div className="product-image-wrapper">
                <img
                  className="product-image"
                  src={product.image}
                  alt={product.name}
                />
              </div>
              <div className="product-name">{product.name}</div>
              <div className="product-price-row">
                <div className="product-price">{product.price}</div>
                <div className="product-quantity">
                  In stock: <span>{product.quantity}</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      <Link to="/" className="products-back-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Products
```
  
  

```tsx
client/pages/profile.tsx
import React, { useEffect, useState, useContext } from 'react'
import { useNavigate, useParams, Link } from 'react-router'
import { AuthContext } from '../context/auth'

interface ProfileUser {
  username: string
  coin: number
}

const Profile: React.FC = () => {
  const { username } = useParams()
  const navigate = useNavigate()
  const { user: authUser, setUser } = useContext(AuthContext)
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [recharging, setRecharging] = useState(false)

  const isCurrentUserProfile = authUser && profileUser && authUser.username === profileUser.username

  useEffect(() => {
    if (!username) return

    const fetchProfile = async () => {
      try {
        setLoading(true)
        setError(null)
        const res = await fetch(`/api/users/${username}`, {
          method: 'GET',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
        })

        if (res.status === 401 || res.status === 403) {
          navigate('/login', { replace: true })
          return
        }

        if (res.status === 404) {
          setProfileUser(null)
          setError('User not found')
          return
        }

        if (!res.ok) {
          throw new Error(`Failed to load user: ${res.status}`)
        }

        const data = await res.json()
        if (data && data.user) {
          setProfileUser({
            username: data.user.username,
            coin: data.user.coin,
          })
        } else {
          setProfileUser(null)
          setError('User not found')
        }
      } catch (e: any) {
        setError(e?.message || 'Failed to load user')
      } finally {
        setLoading(false)
      }
    }

    fetchProfile()
  }, [username, navigate])

  const handleRecharge = async () => {
    if (!profileUser || !isCurrentUserProfile || recharging) return
    try {
      setRecharging(true)
      const res = await fetch('/api/users/recharge', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
        body: JSON.stringify({ amount: 1000 }),
      })

      if (!res.ok) {
        return
      }

      const data = await res.json()
      if (data && data.user) {
        setProfileUser({
          username: data.user.username,
          coin: data.user.coin,
        })
        if (authUser && authUser.username === data.user.username) {
          setUser({
            username: data.user.username,
            role: authUser.role,
            coin: data.user.coin,
          })
        }
      }
    } finally {
      setRecharging(false)
    }
  }

  return (
    <div className="profile-page">
      {loading && (
        <div className="profile-loading">
          Loading profile...
        </div>
      )}

      {!loading && error && (
        <div className="profile-error">
          {error}
        </div>
      )}

      {!loading && !error && !profileUser && (
        <div className="profile-error">
          User not found
        </div>
      )}

      {!loading && profileUser && (
        <div className="profile-card">
          <div className="profile-avatar">
            {profileUser.username.charAt(0).toUpperCase()}
          </div>
          <h1 className="profile-username">
            {profileUser.username}
          </h1>
          <div className="profile-coin">
            Coin Balance: <span>{profileUser.coin}</span>
          </div>
          {isCurrentUserProfile && (
            <button
              type="button"
              className="btn recharge-button"
              onClick={handleRecharge}
              disabled={recharging}
            >
              {recharging ? 'Recharging...' : '+ Recharge 1000 Coins'}
            </button>
          )}
          <p className="profile-description">
            This is your personal profile page. Keep track of your shopping coins and enjoy exclusive deals.
          </p>
          <div className="profile-actions">
            <Link to="/" className="btn secondary-btn">
              ← Back to Home
            </Link>
            <Link to="/products" className="btn primary-btn">
              View Products
            </Link>
          </div>
        </div>
      )}
    </div>
  )
}

export default Profile
```
  
  

```tsx
client/pages/register.tsx
import React, { useState, useContext } from 'react'
import { Link, useNavigate } from 'react-router'
import { AuthContext } from '../context/auth'

const Register: React.FC = () => {
  const navigate = useNavigate()
  const { setUser } = useContext(AuthContext)
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)

    if (password !== confirmPassword) {
      setError('Passwords must match')
      return
    }

    setLoading(true)
    try {
      const res = await fetch('/api/register', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
        body: JSON.stringify({ username, password }),
      })

      if (!res.ok) {
        if (res.status === 409) {
          setError('Username already exists')
        } else {
          setError('Username already exists')
        }
        setLoading(false)
        return
      }

      const data = await res.json()
      if (!data.success) {
        if (data.message === 'Username already exists') {
          setError('Username already exists')
        } else if (data.message === 'Passwords must match') {
          setError('Passwords must match')
        } else {
          setError('Username already exists')
        }
        setLoading(false)
        return
      }

      const meRes = await fetch('/api/auth', {
        method: 'GET',
        headers: {
          'Content-Type': 'application/json',
        },
        credentials: 'include',
      })

      if (meRes.ok) {
        const meData = await meRes.json()
        setUser({
          username: meData.username,
          role: meData.role,
          coin: meData.coin,
        })
      }

      navigate('/')
    } catch {
      setError('Username already exists')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="register-container">
      <h1>📝 Create Your Account</h1>
      <p className="register-subtitle">
        Join Shopping Mart and start exploring personalized deals today.
      </p>
      <form className="register-form" onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="register-username" className="form-label">
            Username
          </label>
          <input
            id="register-username"
            type="text"
            className="form-input username"
            placeholder="choose a username"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="register-password" className="form-label">
            Password
          </label>
          <input
            id="register-password"
            type="password"
            className="form-input password"
            placeholder="••••••••"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </div>
        <div className="form-group">
          <label htmlFor="register-confirm-password" className="form-label">
            Confirm Password
          </label>
          <input
            id="register-confirm-password"
            type="password"
            className="form-input confirm-password"
            placeholder="confirm password"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
          />
        </div>
        {error && (
          <div className="error-message">
            {error}
          </div>
        )}
        <button
          type="submit"
          className="btn primary-btn register-button"
          disabled={loading}
        >
          {loading ? 'Registering...' : 'Register'}
        </button>
      </form>
      <p className="register-footer-text">
        Already have an account?{' '}
        <Link to="/login" className="login-link">
          Login here
        </Link>
      </p>
      <Link to="/" className="back-home-link">
        ← Back to Home
      </Link>
    </div>
  )
}

export default Register
```
  
  

```css
client/register.css
.register-container {
  margin: auto;
  max-width: 520px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 22px;
  padding: 2.4rem 2.2rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.18);
}

.register-container h1 {
  text-align: center;
  font-size: 1.8rem;
  margin-bottom: 0.6rem;
}

.register-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.register-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.register-button {
  margin-top: 0.4rem;
  width: 100%;
  letter-spacing: 0.02em;
}

.register-button:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.register-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.login-link {
  color: #4f46e5;
  font-weight: 600;
  text-decoration: none;
}

.login-link:hover {
  text-decoration: underline;
}
```
  
  

```css
client/root.css
*,
*::before,
*::after {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html,
body,
#root {
  height: 100%;
}

body {
  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  background: radial-gradient(circle at top left, #eef2ff 0%, #f5f7fb 40%, #f9fafb 100%);
  color: #1a1a1a;
}

/* Layout */

.site-layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.08);
  font-size: 1.4rem;
  font-weight: 700;
  letter-spacing: 0.03em;
  color: #111827;
  z-index: 1000;
}

.site-header-link {
  color: inherit;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 999px;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 160ms ease;
}

.site-header-link:hover {
  background: rgba(15, 23, 42, 0.05);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.15);
  transform: translateY(-1px);
}

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0f172a;
  color: #e5e7eb;
  font-size: 0.9rem;
  box-shadow: 0 -2px 12px rgba(15, 23, 42, 0.6);
  z-index: 900;
}

.site-main {
  flex: 1;
  padding: 80px 16px 64px;
  max-width: 960px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  align-items: stretch;
  justify-content: center;
}

/* Shared components */

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-size: 0.95rem;
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: background-color 160ms ease, box-shadow 160ms ease, transform 120ms ease, color 160ms ease;
  text-decoration: none;
}

.primary-btn {
  background: linear-gradient(135deg, #4f46e5, #6366f1);
  color: #f9fafb;
  box-shadow: 0 10px 25px rgba(88, 80, 236, 0.4);
}

.primary-btn:hover {
  background: linear-gradient(135deg, #4338ca, #4f46e5);
  box-shadow: 0 14px 30px rgba(79, 70, 229, 0.5);
  transform: translateY(-1px);
}

.secondary-btn {
  background: rgba(15, 23, 42, 0.02);
  color: #111827;
  border: 1px solid rgba(148, 163, 184, 0.6);
}

.secondary-btn:hover {
  background: rgba(15, 23, 42, 0.04);
}

/* Home page */

.home-container {
  margin: auto;
  max-width: 720px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 24px;
  padding: 2.5rem 2.4rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
  text-align: center;
}

.home-container h1 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.home-subtitle {
  font-size: 1rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.home-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.9rem;
  justify-content: center;
}

.home-go-products-link {
  background: linear-gradient(135deg, #16a34a, #22c55e);
  box-shadow: 0 10px 25px rgba(34, 197, 94, 0.3);
}

.home-go-products-link:hover {
  background: linear-gradient(135deg, #15803d, #16a34a);
  box-shadow: 0 14px 30px rgba(34, 197, 94, 0.4);
}

.home-go-product-portal-link,
.home-go-user-portal-link {
  border-radius: 999px;
  padding-inline: 1.5rem;
  font-size: 0.9rem;
  background: rgba(15, 23, 42, 0.03);
  border: 1px dashed rgba(148, 163, 184, 0.9);
}

.home-go-product-portal-link:hover,
.home-go-user-portal-link:hover {
  background: rgba(79, 70, 229, 0.06);
  border-color: rgba(79, 70, 229, 0.9);
}

/* Login page */

.login-container {
  margin: auto;
  max-width: 480px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 20px;
  padding: 2.2rem 2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.12);
}

.login-container h1 {
  text-align: center;
  font-size: 1.7rem;
  margin-bottom: 0.5rem;
}

.login-subtitle {
  text-align: center;
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.8rem;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  margin-top: 0.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.form-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #374151;
}

.form-input {
  padding: 0.65rem 0.8rem;
  border-radius: 0.7rem;
  border: 1px solid rgba(148, 163, 184, 0.8);
  font-size: 0.95rem;
  outline: none;
  background-color: #f9fafb;
  transition: border-color 160ms ease, box-shadow 160ms ease, background-color 160ms ease, transform 120ms ease;
}

.form-input:focus {
  border-color: #4f46e5;
  box-shadow: 0 0 0 1px rgba(79, 70, 229, 0.4);
  background-color: #fff;
  transform: translateY(-1px);
}

/* Specific login inputs */

.username,
.password {
  background: linear-gradient(135deg, #f9fafb, #ffffff);
}

.username::placeholder,
.password::placeholder {
  color: #9ca3af;
}

.login-submit {
  margin-top: 0.4rem;
  width: 100%;
}

.login-btn {
  letter-spacing: 0.02em;
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  box-shadow: none;
}

.login-error-message {
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.6rem 0.75rem;
  border: 1px solid #fecaca;
}

.login-footer-text {
  margin-top: 1rem;
  font-size: 0.9rem;
  color: #6b7280;
  text-align: center;
}

.link-muted {
  color: #4b5563;
  font-weight: 500;
}

.back-home-link {
  display: block;
  margin-top: 0.75rem;
  text-align: center;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
}

.back-home-link:hover {
  text-decoration: underline;
}

/* Not Found page */

.not-found-container {
  margin: auto;
  max-width: 640px;
  text-align: center;
  padding: 2.5rem 2rem;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 22px;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(148, 163, 184, 0.16);
}

.not-found-icon {
  font-size: 3rem;
  margin-bottom: 0.6rem;
}

.not-found-title {
  font-size: 1.6rem;
  margin-bottom: 0.8rem;
  color: #111827;
}

.not-found-message {
  font-size: 0.98rem;
  color: #4b5563;
  margin-bottom: 1.6rem;
  max-width: 520px;
  margin-left: auto;
  margin-right: auto;
}

.not-found-go-to-home {
  min-width: 180px;
}

/* Products page */

.products-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.96);
  border-radius: 24px;
  padding: 2.2rem 2.2rem 2rem;
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(148, 163, 184, 0.18);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.products-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.8);
  padding-bottom: 0.75rem;
}

.products-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #111827;
}

.products-subtitle {
  font-size: 0.95rem;
  color: #6b7280;
}

.products-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.products-meta span {
  font-weight: 600;
  color: #111827;
}

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: 1.2rem;
  margin-top: 0.5rem;
}

.product-card {
  position: relative;
  background: linear-gradient(145deg, #f9fafb, #ffffff);
  border-radius: 18px;
  padding: 0.85rem 0.9rem 1rem;
  box-shadow:
    0 14px 35px rgba(15, 23, 42, 0.16),
    0 0 0 1px rgba(209, 213, 219, 0.9);
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  overflow: hidden;
  transition: transform 140ms ease, box-shadow 140ms ease, border-color 140ms ease;
  border: 1px solid transparent;
  cursor: pointer;
}

.product-card::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(circle at top left, rgba(129, 140, 248, 0.22), transparent 55%);
  opacity: 0;
  transition: opacity 160ms ease;
  pointer-events: none;
}

.product-card:hover {
  transform: translateY(-3px);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.18),
    0 0 0 1px rgba(129, 140, 248, 0.6);
  border-color: rgba(129, 140, 248, 0.9);
}

.product-card:hover::before {
  opacity: 1;
}

.product-image-wrapper {
  width: 100%;
  padding: 0.4rem 0.4rem 0.3rem;
  border-radius: 14px;
  background: radial-gradient(circle at top, #e5e7eb 0%, #f9fafb 42%, #ffffff 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.product-image {
  width: 100%;
  max-height: 160px;
  border-radius: 12px;
  object-fit: cover;
  display: block;
}

.product-name {
  font-size: 0.98rem;
  font-weight: 600;
  color: #111827;
  margin-top: 0.4rem;
  min-height: 2.2em;
}

.product-price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 0.25rem;
}

.product-price {
  font-size: 1rem;
  font-weight: 700;
  color: #16a34a;
}

.product-price::before {
  content: '$';
  margin-right: 1px;
}

.product-quantity {
  font-size: 0.85rem;
  color: #6b7280;
}

.product-quantity span {
  font-weight: 600;
  color: #111827;
}

.products-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.5rem 0.5rem 0.5rem;
}

.products-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.products-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.75rem;
}

.products-back-link {
  align-self: flex-start;
  margin-top: 0.25rem;
  font-size: 0.9rem;
  color: #4f46e5;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.2rem;
}

.products-back-link:hover {
  text-decoration: underline;
}

/* Product detail page */

.product-detail-page {
  margin: auto;
  max-width: 960px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  flex-direction: column;
  gap: 1.6rem;
}

.product-detail-layout {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr);
  gap: 1.5rem;
}

.product-detail-card {
  display: grid;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1.3fr);
  gap: 1.5rem;
  padding: 1.2rem 1.2rem 1.4rem;
  border-radius: 22px;
  background: radial-gradient(circle at top left, #eef2ff 0%, #ffffff 55%);
  box-shadow:
    0 18px 45px rgba(15, 23, 42, 0.22),
    0 0 0 1px rgba(129, 140, 248, 0.3);
  cursor: default;
}

.product-detail-info {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.product-detail-price-row {
  margin-top: 0.35rem;
}

.product_quantity {
  font-size: 0.9rem;
  color: #4b5563;
}

.product_quantity span {
  font-weight: 600;
  color: #111827;
}

.product-description {
  margin-top: 0.4rem;
  font-size: 0.95rem;
  line-height: 1.6;
  color: #4b5563;
}

.product-detail-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  justify-content: flex-start;
}

/* Profile page */

.profile-page {
  margin: auto;
  max-width: 640px;
  width: 100%;
  background: rgba(255, 255, 255, 0.97);
  border-radius: 24px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 20px 50px rgba(15, 23, 42, 0.2),
    0 0 0 1px rgba(148, 163, 184, 0.22);
  display: flex;
  align-items: center;
  justify-content: center;
}

.profile-card {
  text-align: center;
  max-width: 420px;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.profile-avatar {
  width: 72px;
  height: 72px;
  border-radius: 999px;
  margin: 0 auto 0.6rem;
  background: radial-gradient(circle at top left, #4f46e5, #6366f1);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #f9fafb;
  font-size: 2.2rem;
  font-weight: 700;
  box-shadow:
    0 18px 40px rgba(79, 70, 229, 0.6),
    0 0 0 3px rgba(191, 219, 254, 0.8);
}

.profile-username {
  font-size: 1.7rem;
  font-weight: 700;
  color: #111827;
}

.profile-coin {
  font-size: 1rem;
  color: #16a34a;
  font-weight: 600;
  padding: 0.4rem 0.8rem;
  border-radius: 999px;
  background: rgba(22, 163, 74, 0.05);
  display: inline-block;
  margin: 0 auto;
  box-shadow: 0 8px 20px rgba(22, 163, 74, 0.15);
}

.profile-coin span {
  margin-left: 2px;
}

.recharge-button {
  margin: 0.6rem auto 0;
  padding-inline: 1.6rem;
  font-size: 0.95rem;
  background: linear-gradient(135deg, #059669, #10b981);
  color: #ecfdf5;
  box-shadow:
    0 10px 25px rgba(16, 185, 129, 0.35),
    0 0 0 1px rgba(16, 185, 129, 0.5);
  border-radius: 999px;
}

.recharge-button:hover {
  background: linear-gradient(135deg, #047857, #059669);
  box-shadow:
    0 14px 32px rgba(5, 150, 105, 0.45),
    0 0 0 1px rgba(5, 150, 105, 0.6);
  transform: translateY(-1px);
}

.recharge-button:disabled {
  opacity: 0.75;
  cursor: not-allowed;
  box-shadow: none;
  transform: none;
}

.profile-description {
  margin-top: 0.6rem;
  font-size: 0.96rem;
  color: #4b5563;
}

.profile-actions {
  margin-top: 1rem;
  display: flex;
  gap: 0.75rem;
  justify-content: center;
  flex-wrap: wrap;
}

.profile-loading,
.profile-error {
  font-size: 0.96rem;
  text-align: center;
}

.profile-error {
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

/* Admin pages */

.admin-page {
  margin: auto;
  max-width: 1040px;
  width: 100%;
  background: rgba(255, 255, 255, 0.98);
  border-radius: 26px;
  padding: 2.4rem 2.4rem 2rem;
  box-shadow:
    0 22px 55px rgba(15, 23, 42, 0.25),
    0 0 0 1px rgba(148, 163, 184, 0.28);
  display: flex;
  flex-direction: column;
  gap: 1.4rem;
}

.admin-header {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  border-bottom: 1px solid rgba(209, 213, 219, 0.9);
  padding-bottom: 0.75rem;
}

.admin-title {
  font-size: 1.7rem;
  font-weight: 700;
  color: #111827;
}

.admin-subtitle {
  font-size: 0.96rem;
  color: #4b5563;
  margin-top: 0.2rem;
}

.admin-meta {
  font-size: 0.9rem;
  color: #6b7280;
}

.admin-meta span {
  font-weight: 600;
  color: #111827;
}

.admin-table-wrapper {
  width: 100%;
  overflow: hidden;
  border-radius: 18px;
  border: 1px solid rgba(209, 213, 219, 0.9);
  box-shadow:
    inset 0 1px 0 rgba(255, 255, 255, 0.5),
    0 12px 30px rgba(15, 23, 42, 0.12);
  background: radial-gradient(circle at top left, #eff6ff 0%, #ffffff 55%);
}

.admin-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.9rem;
}

.admin-th,
.admin-td {
  padding: 0.75rem 0.85rem;
  text-align: left;
}

.admin-th {
  background: linear-gradient(135deg, #111827, #1f2937);
  color: #e5e7eb;
  font-weight: 600;
  font-size: 0.88rem;
  border-bottom: 1px solid rgba(55, 65, 81, 0.9);
  white-space: nowrap;
}

.admin-tr:nth-child(even) .admin-td {
  background-color: rgba(249, 250, 251, 0.9);
}

.admin-tr:nth-child(odd) .admin-td {
  background-color: rgba(255, 255, 255, 0.96);
}

.admin-tr:hover .admin-td {
  background-color: rgba(239, 246, 255, 0.9);
}

.admin-td {
  border-bottom: 1px solid rgba(229, 231, 235, 0.9);
  color: #111827;
  vertical-align: top;
}

.admin-col-id {
  width: 60px;
}

.admin-col-name,
.admin-col-username {
  font-weight: 600;
}

.admin-col-price,
.admin-col-coin,
.admin-col-quantity,
.admin-col-role {
  white-space: nowrap;
}

.admin-image-url {
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, 'Liberation Mono', 'Courier New', monospace;
  font-size: 0.78rem;
  color: #4b5563;
  word-break: break-all;
}

.admin-col-description {
  max-width: 320px;
}

.admin-price-value {
  font-weight: 600;
  color: #16a34a;
}

.admin-coin-value {
  font-weight: 600;
  color: #0ea5e9;
}

.admin-loading {
  font-size: 0.95rem;
  color: #4b5563;
  padding-top: 0.4rem;
}

.admin-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fef2f2;
  border-radius: 12px;
  padding: 0.75rem 0.9rem;
  border: 1px solid #fecaca;
}

.admin-empty {
  font-size: 0.95rem;
  color: #6b7280;
  text-align: center;
  padding: 1.4rem 0.5rem 0.5rem;
}

.admin-actions {
  margin-top: 0.5rem;
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
}

/* Responsive */

@media (min-width: 768px) {
  .site-main {
    padding: 96px 24px 72px;
  }

  .site-header {
    height: 72px;
    font-size: 1.6rem;
  }

  .site-footer {
    height: 56px;
    font-size: 1rem;
  }

  .home-container h1 {
    font-size: 2.2rem;
  }

  .not-found-title {
    font-size: 1.8rem;
  }

  .products-title {
    font-size: 1.8rem;
  }

  .product-detail-layout {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .product-detail-card {
    grid-template-columns: minmax(0, 1fr);
  }

  .product-detail-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }

  .profile-page {
    padding: 1.8rem 1.6rem 1.6rem;
  }

  .admin-page {
    padding: 1.8rem 1.4rem 1.6rem;
  }

  .admin-table-wrapper {
    border-radius: 16px;
  }

  .admin-th,
  .admin-td {
    padding: 0.65rem 0.6rem;
  }
}
```
  
  

```tsx
client/root.tsx
import React from 'react'
import { Outlet, Link } from 'react-router'
import './root.css'
import './register.css'
import HeaderUserMenu from './components/HeaderUserMenu'

const RootLayout: React.FC = () => {
  return (
    <div className="site-layout">
      <header className="site-header">
        <Link to="/" className="site-header-link">
          🛍️ WebBench Shopping Mart
        </Link>
        <HeaderUserMenu />
      </header>
      <main className="site-main">
        <Outlet />
      </main>
      <footer className="site-footer">
        Copyright: Web Bench
      </footer>
    </div>
  )
}

export default RootLayout
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import RootLayout from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'
import Register from './pages/register'
import Profile from './pages/profile'
import AdminProducts from './pages/admin-products'
import AdminUsers from './pages/admin-users'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <RootLayout />,
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <Home />,
      },
      {
        path: '/login',
        element: <Login />,
      },
      {
        path: '/register',
        element: <Register />,
      },
      {
        path: '/products',
        element: <Products />,
      },
      {
        path: '/products/:product_id',
        element: <ProductDetail />,
      },
      {
        path: '/profile/:username',
        element: <Profile />,
      },
      {
        path: '/admin/products',
        element: <AdminProducts />,
      },
      {
        path: '/admin/users',
        element: <AdminUsers />,
      },
      {
        path: '*',
        element: <NotFound />,
      },
    ],
  },
])
```
  
  

```ts
index.ts
import Fastify, { FastifyInstance } from 'fastify'
import path from 'path'
import fastifyCookie from '@fastify/cookie'
import fastifyAutoload from '@fastify/autoload'
import fastifyStatic from '@fastify/static'

const fastify: FastifyInstance = Fastify({ logger: true })

fastify.register(fastifyCookie)
fastify.register(fastifyAutoload, {
  dir: path.join(__dirname, 'plugins')
})
fastify.register(fastifyStatic, {
  // files in client will be compiled to public
  root: path.join(__dirname, 'public'),
})

fastify.setNotFoundHandler((req, reply) => {
  if(req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }
  // send index.html for all other routes, let react-router in client side to handle the rest
  return reply.sendFile('index.html')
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
import path from 'path'
import fs from 'fs'

const dbPath = process.env.DB_HOST || path.join(__dirname, '..', 'data.sqlite')
const dbDir = path.dirname(dbPath)

if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

const db = new sqlite3.Database(dbPath)

export default db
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

INSERT OR IGNORE INTO users (id, username, password, role, coin) VALUES
  (1, 'admin', '123456', 'admin', 0),
  (2, 'user', '123456', 'user', 1000);
```
  
  

```ts
plugins/auth.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import { SignJWT, jwtVerify } from 'jose'

const SECRET = 'WEBBENCH-SECRET'
const encoder = new TextEncoder()
const secretKey = encoder.encode(SECRET)

const authPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/auth', async (request, reply) => {
    const { username, password } = request.body

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ? AND password = ?',
        [username, password],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row) {
            resolve(
              reply.status(401).send({
                success: false,
                message: 'Invalid username or password',
              })
            )
            return
          }

          try {
            const token = await new SignJWT({
              username: row.username,
              role: row.role,
            })
              .setProtectedHeader({ alg: 'HS256' })
              .setIssuedAt()
              .setExpirationTime('1h')
              .sign(secretKey)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
              sameSite: 'lax',
            })

            resolve(
              reply.send({
                success: true,
              })
            )
          } catch (e) {
            reject(e)
          }
        }
      )
    })
  })

  fastify.post('/api/auth/logout', async (_request, reply) => {
    reply.clearCookie('TOKEN', {
      path: '/',
    })
    return reply.send({ success: true })
  })

  fastify.post<{
    Body: {
      username: string
      password: string
    }
  }>('/api/register', async (request, reply) => {
    const { username, password } = request.body

    if (!username || !password) {
      return reply.status(400).send({
        success: false,
        message: 'Username and password are required',
      })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (row) {
            resolve(
              reply.status(409).send({
                success: false,
                message: 'Username already exists',
              })
            )
            return
          }

          const stmt = db.prepare(
            'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
          )
          stmt.run([username, password, 'user', 1000], async function (insertErr) {
            if (insertErr) {
              reject(insertErr)
              return
            }

            try {
              const token = await new SignJWT({
                username,
                role: 'user',
              })
                .setProtectedHeader({ alg: 'HS256' })
                .setIssuedAt()
                .setExpirationTime('1h')
                .sign(secretKey)

              reply.setCookie('TOKEN', token, {
                httpOnly: true,
                path: '/',
                sameSite: 'lax',
              })

              resolve(
                reply.send({
                  success: true,
                })
              )
            } catch (e) {
              reject(e)
            }
          })
          stmt.finalize()
        }
      )
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)

      const username = payload.username as string
      const role = payload.role as string

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, role, coin FROM users WHERE username = ?',
          [username],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(401).send({
                  success: false,
                  message: 'Unauthorized',
                })
              )
              return
            }

            resolve(
              reply.send({
                username: row.username,
                role: row.role,
                coin: row.coin,
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })

  fastify.get('/api/users/:username', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined
    const params = request.params as { username: string }
    const targetUsername = params.username

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const currentUsername = payload.username as string
      const role = payload.role as string

      if (role !== 'admin' && currentUsername !== targetUsername) {
        reply.status(403).send({
          success: false,
          message: 'Forbidden',
        })
        return
      }

      return new Promise((resolve, reject) => {
        db.get(
          'SELECT username, coin FROM users WHERE username = ?',
          [targetUsername],
          (err, row) => {
            if (err) {
              reject(err)
              return
            }

            if (!row) {
              resolve(
                reply.status(404).send({
                  success: false,
                  message: 'User not found',
                })
              )
              return
            }

            resolve(
              reply.send({
                success: true,
                user: {
                  username: row.username,
                  coin: row.coin,
                },
              })
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })

  fastify.post<{
    Body: {
      amount: number
    }
  }>('/api/users/recharge', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined
    const { amount } = request.body

    if (!token) {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
      return
    }

    if (!amount || amount <= 0) {
      reply.status(400).send({
        success: false,
        message: 'Invalid amount',
      })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secretKey)
      const username = payload.username as string

      return new Promise((resolve, reject) => {
        db.run(
          'UPDATE users SET coin = coin + ? WHERE username = ?',
          [amount, username],
          function (err) {
            if (err) {
              reject(err)
              return
            }

            if (this.changes === 0) {
              resolve(
                reply.status(404).send({
                  success: false,
                  message: 'User not found',
                })
              )
              return
            }

            db.get(
              'SELECT username, coin FROM users WHERE username = ?',
              [username],
              (selectErr, row) => {
                if (selectErr) {
                  reject(selectErr)
                  return
                }

                if (!row) {
                  resolve(
                    reply.status(404).send({
                      success: false,
                      message: 'User not found',
                    })
                  )
                  return
                }

                resolve(
                  reply.send({
                    success: true,
                    user: {
                      username: row.username,
                      coin: row.coin,
                    },
                  })
                )
              }
            )
          }
        )
      })
    } catch {
      reply.status(401).send({
        success: false,
        message: 'Unauthorized',
      })
    }
  })

  fastify.addHook('preHandler', async (request, reply) => {
    if (request.url.startsWith('/api/admin')) {
      const token = request.cookies.TOKEN as string | undefined

      if (!token) {
        reply.status(401).send({
          success: false,
          message: 'Unauthorized',
        })
        return
      }

      try {
        const { payload } = await jwtVerify(token, secretKey)
        const role = payload.role as string

        if (role !== 'admin') {
          reply.status(403).send({
            success: false,
            message: 'Forbidden',
          })
          return
        }
      } catch {
        reply.status(401).send({
          success: false,
          message: 'Unauthorized',
        })
      }
    }
  })

  fastify.get('/api/admin/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all(
        'SELECT id, name, price, image, description, quantity FROM products',
        (err, rows) => {
          if (err) {
            reject(err)
            return
          }

          resolve(
            reply.send({
              success: true,
              products: rows,
            })
          )
        }
      )
    })
  })

  fastify.get('/api/admin/users', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all(
        'SELECT id, username, role, coin FROM users',
        (err, rows) => {
          if (err) {
            reject(err)
            return
          }

          resolve(
            reply.send({
              success: true,
              users: rows,
            })
          )
        }
      )
    })
  })
}

export default fp(authPluginAsync)
```
  
  

```ts
plugins/product.ts
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import fp from 'fastify-plugin'
import db from '../libs/db'
import path from 'path'
import fs from 'fs'

const setupSqlPath = path.join(__dirname, '..', 'libs', 'setup.sql')

const initializeDatabase = () =>
  new Promise<void>((resolve, reject) => {
    fs.readFile(setupSqlPath, 'utf8', (err, sql) => {
      if (err) {
        return reject(err)
      }
      db.exec(sql, (execErr) => {
        if (execErr) {
          return reject(execErr)
        }
        resolve()
      })
    })
  })

const productPluginAsync: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  await initializeDatabase()

  fastify.post<{
    Body: {
      name: string
      price: number
      image: string
      description: string
      quantity: number
    }
  }>('/api/products', async (request, reply) => {
    const { name, price, image, description, quantity } = request.body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run([name, price, image, description, quantity], function (err) {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            data: { id: this.lastID },
          })
        )
      })
      stmt.finalize()
    })
  })

  fastify.get('/api/products', async (_request, reply) => {
    return new Promise((resolve, reject) => {
      db.all('SELECT id, name, price, image, description, quantity FROM products', (err, rows) => {
        if (err) {
          reject(err)
          return
        }
        resolve(
          reply.send({
            success: true,
            products: rows,
          })
        )
      })
    })
  })

  fastify.get('/api/products/:id', async (request, reply) => {
    const { id } = request.params as { id: string }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',
        [id],
        (err, row) => {
          if (err) {
            reject(err)
            return
          }
          if (!row) {
            resolve(
              reply.status(404).send({
                success: false,
                message: 'Product Not Found',
              })
            )
            return
          }
          resolve(
            reply.send({
              success: true,
              product: row,
            })
          )
        }
      )
    })
  })
}

export default fp(productPluginAsync)
```
  
  

```md
readme.md
# Fastify-React Shopping Mall

This is a Fastify-React shopping mall project.

Here is the libs used in this project:

- "@fastify/autoload": "~6.3.0"
- "@fastify/cookie": "~11.0.2"
- "fastify": "~5.3.0"
- "fastify-plugin": "~5.0.1"
- "@fastify/static": "~8.1.1"
- "sqlite3": "^5.1.7"
- "jose": "^5.9.6"
- "react": "^18.3.1"
- "react-dom": "^18.3.1"
- "react-router": "~7.5.0"


Project Structure:

- **index.ts**
  - App entry
- **plugins/**
  - Backend API Plugin, plugins will be auto-loaded in App entry
- **client/**
  - Client Side source code written by React.
- **public/**
  - Compiled Client output, will be auto-loaded by @fastify/static in App entry
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/fastify-react@0.0.1 test
> npx @web-bench/test-util 13
 test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec 
Running 56 tests using 9 workers
  1) [chromium] › test/task-13.spec.js:98:1 › Show Not Found for admin ─────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: getByText('Oops! Looks like you have wandered off the beaten path.')
    Expected: visible
    Timeout: 10000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 10000ms
      - waiting for getByText('Oops! Looks like you have wandered off the beaten path.')
      102 |   await expect(
      103 |     page.getByText('Oops! Looks like you have wandered off the beaten path.')
    > 104 |   ).toBeVisible()
          |     ^
      105 | })
      106 |
        at ./task-13.spec.js:104:5
    Error Context: test-results/task-13-Show-Not-Found-for-admin-chromium/error-context.md
  1 failed
    [chromium] › test/task-13.spec.js:98:1 › Show Not Found for admin ──────────────────────────────
  55 passed (13.2s)


			  
			  
