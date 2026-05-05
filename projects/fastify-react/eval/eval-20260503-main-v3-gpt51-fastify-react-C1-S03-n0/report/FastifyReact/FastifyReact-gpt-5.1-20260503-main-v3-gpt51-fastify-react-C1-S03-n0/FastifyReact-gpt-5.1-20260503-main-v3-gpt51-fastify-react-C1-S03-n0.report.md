
	  
# Evaluation Report for FastifyReact
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 08:03:59
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 5% |
|pass@2 | 5% |
|error@1 | 5% |
|inputTokens|9003|
|outputTokens|3030|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|task-1|✅ |- | 2792 | 266 |
|task-2|❌ |❌ | 6211 | 2764 |

  
## Evaluation Details

### task-1
				
#### 1st Attempt ✅
        
*Description:*
1) Create home page (client/pages/home.tsx) with route '/' showing '🛍️🛍️🛍️ Welcome to Shopping Mart !' in h1 tag
2) Create login page (client/pages/login.tsx) at route '/login' showing '💡 Please Login First' in h1 tag
3) Use React Router (v7.5.0) to render pages (configure in client/routes.tsx)

        

        
    
*Request (2792 inputTokens):*
        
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
        
        
*Response (266 outputTokens):*


```tsx
client/pages/home.tsx
import React from 'react'

const HomePage: React.FC = () => {
  return (
    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
  )
}

export default HomePage
```
  
  

```tsx
client/pages/login.tsx
import React from 'react'

const LoginPage: React.FC = () => {
  return (
    <h1>💡 Please Login First</h1>
  )
}

export default LoginPage
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter, Outlet } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'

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
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '*',
        element: <div>404 Error</div>,
      },
    ],
  },
])
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ❌
        
*Description:*
1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'
2) Add class 'site-header' to header and 'site-footer' to footer
3) Create client/root.tsx to implement this feature
4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space
5) Create client/root.css file to beautify CSS
6) Hint: RootLayout can be configured by React Router v7.5.0 in client/routes.tsx

        

        
    
*Request (2945 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n",
    "client/pages/home.tsx": "import React from 'react'\n\nconst HomePage: React.FC = () => {\n  return (\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  )\n}\n\nexport default HomePage",
    "client/pages/login.tsx": "import React from 'react'\n\nconst LoginPage: React.FC = () => {\n  return (\n    <h1>💡 Please Login First</h1>\n  )\n}\n\nexport default LoginPage",
    "client/routes.tsx": "import { createBrowserRouter, Outlet } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Outlet />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n"
  },
  "type": "normal",
  "task": "1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create client/root.tsx to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create client/root.css file to beautify CSS\n6) Hint: RootLayout can be configured by React Router v7.5.0 in client/routes.tsx\n"
}
```
        
        
*Response (1677 outputTokens):*


```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
  
  

```tsx
client/pages/home.tsx
import React from 'react'

const HomePage: React.FC = () => {
  return (
    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
  )
}

export default HomePage
```
  
  

```tsx
client/pages/login.tsx
import React from 'react'

const LoginPage: React.FC = () => {
  return (
    <h1>💡 Please Login First</h1>
  )
}

export default LoginPage
```
  
  

```tsx
client/routes.tsx
import { createBrowserRouter, Outlet } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: (
      <RootLayout>
        <Outlet />
      </RootLayout>
    ),
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '*',
        element: <div>404 Error</div>,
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
  
  

```


```
  
  




*ErrorMessage:*     
✗ Build failed in 17ms
error during build:
Could not resolve "./root.css" from "eval/eval-20260503-main-v3-gpt51-fastify-react-C1-S03-n0/gpt-5.1/task-2-1/client/index.tsx"
file: ./client/index.tsx
    at getRollupError (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/parseAst.js:401:41)
    at error (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/parseAst.js:397:42)
    at ModuleLoader.handleInvalidResolvedId (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:21423:24)
    at file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:21383:26




#### 2nd Attempt ❌
        
*Description:*
1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'
2) Add class 'site-header' to header and 'site-footer' to footer
3) Create client/root.tsx to implement this feature
4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space
5) Create client/root.css file to beautify CSS
6) Hint: RootLayout can be configured by React Router v7.5.0 in client/routes.tsx

        

        
    
*Request (3266 inputTokens):*
        
```json
{
  "files": {
    "client/index.tsx": "import React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)",
    "client/pages/home.tsx": "import React from 'react'\n\nconst HomePage: React.FC = () => {\n  return (\n    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n  )\n}\n\nexport default HomePage",
    "client/pages/login.tsx": "import React from 'react'\n\nconst LoginPage: React.FC = () => {\n  return (\n    <h1>💡 Please Login First</h1>\n  )\n}\n\nexport default LoginPage",
    "client/routes.tsx": "import { createBrowserRouter, Outlet } from 'react-router'\nimport HomePage from './pages/home'\nimport LoginPage from './pages/login'\nimport RootLayout from './root'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: (\n      <RootLayout>\n        <Outlet />\n      </RootLayout>\n    ),\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <HomePage />,\n      },\n      {\n        path: '/login',\n        element: <LoginPage />,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])",
    "index.ts": "import Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()",
    "readme.md": "# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry"
  },
  "type": "normal",
  "task": "1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create client/root.tsx to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create client/root.css file to beautify CSS\n6) Hint: RootLayout can be configured by React Router v7.5.0 in client/routes.tsx\n",
  "error": "✗ Build failed in 17ms\nerror during build:\nCould not resolve \"./root.css\" from \"eval/eval-20260503-main-v3-gpt51-fastify-react-C1-S03-n0/gpt-5.1/task-2-1/client/index.tsx\"\nfile: ./client/index.tsx\n    at getRollupError (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/parseAst.js:401:41)\n    at error (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/parseAst.js:397:42)\n    at ModuleLoader.handleInvalidResolvedId (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:21423:24)\n    at file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:21383:26\n"
}
```
        
        
*Response (1087 outputTokens):*


```tsx
eval/eval-20260503-main-v3-gpt51-fastify-react-C1-S03-n0/gpt-5.1/task-2-1/client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
  
  

```tsx
eval/eval-20260503-main-v3-gpt51-fastify-react-C1-S03-n0/gpt-5.1/task-2-1/client/pages/home.tsx
import React from 'react'

const HomePage: React.FC = () => {
  return (
    <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
  )
}

export default HomePage
```
  
  

```tsx
eval/eval-20260503-main-v3-gpt51-fastify-react-C1-S03-n0/gpt-5.1/task-2-1/client/pages/login.tsx
import React from 'react'

const LoginPage: React.FC = () => {
  return (
    <h1>💡 Please Login First</h1>
  )
}

export default LoginPage
```
  
  

```tsx
eval/eval-20260503-main-v3-gpt51-fastify-react-C1-S03-n0/gpt-5.1/task-2-1/client/routes.tsx
import { createBrowserRouter, Outlet } from 'react-router'
import HomePage from './pages/home'
import LoginPage from './pages/login'
import RootLayout from './root'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: (
      <RootLayout>
        <Outlet />
      </RootLayout>
    ),
    hasErrorBoundary: true,
    children: [
      {
        index: true,
        element: <HomePage />,
      },
      {
        path: '/login',
        element: <LoginPage />,
      },
      {
        path: '*',
        element: <div>404 Error</div>,
      },
    ],
  },
])
```
  
  

```ts
eval/eval-20260503-main-v3-gpt51-fastify-react-C1-S03-n0/gpt-5.1/task-2-1/index.ts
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
eval/eval-20260503-main-v3-gpt51-fastify-react-C1-S03-n0/gpt-5.1/task-2-1/readme.md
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
✗ Build failed in 18ms
error during build:
Could not resolve "./root.css" from "eval/eval-20260503-main-v3-gpt51-fastify-react-C1-S03-n0/gpt-5.1/task-2-2/client/index.tsx"
file: ./client/index.tsx
    at getRollupError (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/parseAst.js:401:41)
    at error (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/parseAst.js:397:42)
    at ModuleLoader.handleInvalidResolvedId (file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:21423:24)
    at file://./common/temp/node_modules/.pnpm/rollup@4.44.0/node_modules/rollup/dist/es/shared/node-entry.js:21383:26



			  
			  
